codeunit 50010 portal
{

    trigger OnRun()
    begin

        //fnDeleteTestID('29501445');
        //fnLogin('DIR0001', '1234');
        //MESSAGE(FnMeetConfStatus('MEETING_043', 'DIR0001'));
        //MESSAGE(FORMAT(fnCountBoardMeetings('SFB')))
        //GetItemImage('DIR0010');
        MESSAGE(FORMAT(fnMeetingsToday()));
        //generateDirectorPayslip('DIR0001', 080119D)
        //MESSAGE(FnGenerateP9('DIR0001', 010118D, 121219D));
        //MESSAGE(generateMeetingResolutions('MEET_0011'));
    end;

    var
        objCustomer: Record Customer;
        objCopyright: Record "Copyright Registration Table";
        objNoSeriesLine: Record "No. Series Line";
        objNoSeries: Record "No. Series";
        objPortalUser: Record portalusers;
        obj: BigText;
        objInstream: InStream;
        objOutstream: OutStream;
        objText: Text;
        objValidation: Record emailvalidations;
        objServiceItems: Record "Service Item";
        Authentication: Record "Authentication Device Applicat";
        objVendor: Record Vendor;
        objCommittee: Record "Board Committees";
        objCommMembers: Record "Committee Board Members";
        objVoters: Record "Agenda Item Voters";
        objVoteItems: Record "Agenda vote items";
        objContact: Record Contact;
        objLanguage: Record Language;
        Leg: BigText;
        LegInstr: InStream;
        LegOutStr: OutStream;
        LegText: Text;
        fileManager: Codeunit "File Management";
        tempBlob: Record "Missing Table 99008535";
        successful: Boolean;
        salesHeader: Record "Sales Header";
        salesLines: Record "Sales Line";
        SMTPMailSet: Record "Email Account" temporary;
        smtpmailsetScenario: Codeunit "Email Scenario";
        Notification1: Codeunit "Email Message";
        notification1Email: Codeunit Email;
        FILESPATH: Label '\\41.89.63.253\Downloads\';
        IMAGEPATH: Label '\\41.89.63.253\images\';
        objVendors: Record Vendor;
        objBoardMeetings: Record "Board Meetings1";
        objBoardMeetingsAttendance: Record "Board Meeting Attendance";
        objBoardComments: Record "Board Meeting Comments";
        objCommiteeMeeting: Record "Board Meetings";
        objBlogPost: Record Board_Blog;
        objBlogReply: Record Blog_Replies;

    procedure Testconnection()
    begin
    end;

    procedure fnLogin(customerNumber: Text[30]; password: Text) status: Text
    var
        iExists: Boolean;
    begin
        //status := 'danger*Customer does not exist';
        objPortalUser.RESET;
        objPortalUser.SETRANGE(objPortalUser."customer No", customerNumber);
        IF objPortalUser.FIND('-') THEN BEGIN
        //the user exists on portal user tables
         IF objPortalUser.Password = password THEN BEGIN
          status := 'success*Login';
            //for Debug testing
            MESSAGE(status);
            //for Debug testing
            END ELSE BEGIN
               status := 'danger*Wrong password!';
              //for Debug testing
              MESSAGE(status);
              //for Debug testing
            END
          END
            ELSE BEGIN
               status := 'danger*Username does not exist!';
              //for Debug testing
              MESSAGE(status);
              //for Debug testing
          END;
          EXIT(status);
    end;

    procedure generateDirectorPayslip(director: Code[10]; payperiod: Date) status: Text
    begin
         IF objVendor.GET(director) THEN BEGIN
            objVendor.RESET;
            objVendor.SETRANGE("No.",director );
            IF objVendor.FINDFIRST THEN BEGIN
            objVendor.SETRANGE("Pay Period Filter", payperiod);
              IF FILE.EXISTS(FILESPATH+FORMAT(director)+'.pdf') THEN
                FILE.ERASE(FILESPATH+FORMAT(director)+'.pdf');
                REPORT.SAVEASPDF(89033,FILESPATH+director+'.pdf' ,objVendor);
                status:='success*Downloads\'+director+'.pdf';
            END
          END ELSE BEGIN
         status:='danger*The director number does not exist';
        END;
        MESSAGE(FORMAT(status));
    end;

    procedure forgotPass(registrationNo: Code[10]) status: Text
    var
        email: Text;
    begin
        objContact.RESET;
        objContact.SETRANGE(objContact."Company No.", registrationNo);
        IF objContact.FIND('-') THEN BEGIN
          email:= objContact."E-Mail";
          IF email = '' THEN BEGIN
            status:= 'danger*The customer does not have a valid email address';
            END ELSE BEGIN
              status:='success*Reseting your password*'+email;
              END;
          END ELSE BEGIN
            status:= 'danger*Customer with the specified id/registration number does not exist';
            END;
            EXIT(status);
    end;

    procedure changePassword(customerNo: Code[10]; currentPassword: Text; newPassword: Text; confirmNewPassword: Text) status: Text
    begin
        status:='danger*user not found';
        objPortalUser.RESET;
        objPortalUser.SETRANGE(objPortalUser."customer No", customerNo);
        IF objPortalUser.FIND('-') THEN BEGIN
          IF objPortalUser.Password = currentPassword THEN BEGIN
            IF newPassword = confirmNewPassword THEN BEGIN
              objPortalUser.Password:= newPassword;
             IF objPortalUser.MODIFY THEN  BEGIN
               status:='success*Your password was successfully changed';
               END ELSE BEGIN
                 status:='danger*Your password could not be reset';
                 END;
              END ELSE BEGIN
                status:='danger*New password and confirm new password do not match';
                END;
            END ELSE BEGIN
              status:='danger*Wrong current password';
              END;
          END ELSE BEGIN
            status:='danger*The specified customer does not exist';
            END;
    end;

    procedure fnIForgotMyPassword(CustomerNo: Code[50]; ResetPasswordIs: Text[50]) status: Text
    begin
        status:='danger*Account not found!';
        objPortalUser.RESET;
        objPortalUser.SETRANGE(objPortalUser."customer No", CustomerNo);
        IF objPortalUser.FIND('-') THEN
          BEGIN
            objPortalUser.Password:= ResetPasswordIs;
            IF objPortalUser.MODIFY THEN
              BEGIN
              status:='success*Your password was successfully changed, Kindly check your Email for the new password!';
              END
            ELSE BEGIN
              status:='danger*Your password could not be reset';
            END;
          END
          ELSE BEGIN
            //When the user exists in customer table but not a portal user
              objCustomer.RESET;
              objCustomer.SETRANGE(objCustomer."ID. No.", CustomerNo);
              IF objCustomer.FIND('-') THEN
                BEGIN
                      objPortalUser."customer No" := CustomerNo;
                      objPortalUser.validated:= TRUE;
                      objPortalUser.changedPassword :=0;
                      IF objPortalUser.INSERT(TRUE) THEN
                        BEGIN
                        status:= 'success* You account password has been set. Please click <a href="Login.aspx"> here</a> to login';
                        END
                      ELSE BEGIN
                      status:='danger*Unknown Error Occured while resetting password, contact Admin!';
                      END
                 END
                 ELSE BEGIN
                    status:='danger*Unknown Error Occured, kindly conduct System Admin!';
                 END
          END;
    end;

    procedure GetItemImage(custNo: Code[50]) photo: Text
    begin
        photo:='avatar.png';
        objVendors.RESET;
        objVendors.SETRANGE(objVendors."No.", custNo);
        IF objVendors.FINDSET THEN BEGIN
          objVendors.Image.EXPORTFILE(IMAGEPATH+custNo+'.png');
          IF FILE.EXISTS(IMAGEPATH+custNo+'.png') THEN
            photo:=custNo+'.png';
          MESSAGE('photo saved to '+IMAGEPATH);
          END;
    end;

    procedure fnRegisterBoard(idNumber: Code[30]) status: Text
    begin
         objVendor.RESET;
            objVendor.SETRANGE(objVendor.Id, idNumber);
            IF objVendor.FIND('-') THEN BEGIN
              //user is a director but not in portal users table
              //check user has email
              IF objVendor."E-Mail" = '' THEN BEGIN
                 status := 'danger*Your account does not have a valid email address. Please contact the head office to have your details captured in the system';
              END
              ELSE BEGIN
                //create account in portal users
                objPortalUser.INIT;
                objPortalUser."customer No" := idNumber;
                objPortalUser.validated:= FALSE;
                 objPortalUser.changedPassword :=0;
                 objPortalUser.usertype:=1;
                IF objPortalUser.INSERT THEN BEGIN
                  //send mail with activation link
                   status := 'success*Board';
                   //for Debug testing
                    MESSAGE(status);
                    //for Debug testing

                 END
                 ELSE BEGIN
                 status := 'danger*Your account could not be created. Please try again later';

                //for Debug testing
                MESSAGE(status);
                //for Debug testing
                END
             END
        END;
    end;

    procedure fnMeetingsToday() countMeetings: Integer
    begin
        objBoardMeetings.RESET;
        objBoardMeetings.SETRANGE("Start date", TODAY);
        IF objBoardMeetings.FIND('-') THEN
          BEGIN
            countMeetings:=objBoardMeetings.COUNT;
           // MESSAGE(FORMAT(countMeetings));
            END
        ELSE BEGIN
          countMeetings:=0;
        //MESSAGE(FORMAT(countMeetings));
        END;
        EXIT(countMeetings);
    end;

    procedure FnInsertComment(meetingCode: Code[30]; directorNo: Code[30]; commentText: Text) isInserted: Text
    begin
        objBoardComments.INIT;
        objBoardComments."Meeting Code":=meetingCode;
        objBoardComments."Member No":=directorNo;
        objBoardComments.Comment:=commentText;
        objBoardComments."Date Created":= TODAY;
        objBoardComments."Time Created":=TIME;

        IF objBoardComments.INSERT=TRUE THEN
        BEGIN
        isInserted:='success*Your Comment saved successfully!';
        END
        ELSE BEGIN
        isInserted:='danger*Error occured, comment could not be saved!';
        END
    end;

    procedure generateMeetingResolutions(meetingCode: Code[20]) status: Text
    begin
        objBoardMeetings.RESET;
        objBoardMeetings.SETRANGE(No, meetingCode);
        IF objBoardMeetings.FINDFIRST THEN BEGIN
          IF FILE.EXISTS(FILESPATH+'\Resolutions\'+FORMAT(meetingCode)+'.pdf') THEN
            FILE.ERASE(FILESPATH+'\Resolutions\'+FORMAT(meetingCode)+'.pdf');
            REPORT.SAVEASPDF(56004,FILESPATH+'\Resolutions\'+meetingCode+'.pdf');
            status:='success*Downloads\Resolutions\'+meetingCode+'.pdf';
        END
        ELSE BEGIN
        status:='danger*The meeting does not exist';
        END;
        MESSAGE(FORMAT(status));
    end;

    procedure FnGenerateP9(dirNumber: Code[20]; startDate: Date; endDate: Date) status: Text
    begin
         objVendor.RESET;
         objVendor.SETRANGE(objVendor."No.", dirNumber);
         IF objVendor.FINDSET THEN BEGIN
            objVendor.SETFILTER("Date Filter", FORMAT(FORMAT(startDate)  +'..'+ FORMAT(endDate)));

             IF FILE.EXISTS(FILESPATH+'\P9\'+dirNumber+'.pdf') THEN BEGIN
               FILE.ERASE(FILESPATH+'\P9\'+dirNumber+'.pdf');
               REPORT.SAVEASPDF(69021, FILESPATH+'\P9\'+dirNumber+'.pdf',objVendor);
               status:='success*Downloads\P9\'+dirNumber+'.pdf';
             END
             ELSE BEGIN
                status:='danger*Error generating P9 Report!';
             END
         END
         ELSE  BEGIN
           status:='danger*Director number not found!';
        END;
    end;

    procedure generateCommitteeResolutions(meetingCode: Code[20]) status: Text
    begin
        objCommiteeMeeting.RESET;
        objCommiteeMeeting.SETRANGE(No, meetingCode);
        IF objCommiteeMeeting.FINDFIRST THEN BEGIN
          IF FILE.EXISTS(FILESPATH+'\Resolutions\'+FORMAT(meetingCode)+'.pdf') THEN
            FILE.ERASE(FILESPATH+'\Resolutions\'+FORMAT(meetingCode)+'.pdf');
            REPORT.SAVEASPDF(56004,FILESPATH+'\Resolutions\'+meetingCode+'.pdf');
            status:='success*Downloads\Resolutions\'+meetingCode+'.pdf';
        END
        ELSE BEGIN
        status:='danger*The meeting does not exist';
        END;
        MESSAGE(FORMAT(status));
    end;

    procedure FnInsertBlog(blogTitle: Text[250]; blogBody: Text[250]; dirNo: Code[20]; dirName: Text) insertStatus: Text
    begin
        objBlogPost.RESET;
        objBlogPost.SETRANGE("Blog Title", blogTitle);
        IF objBlogPost.FIND('+') THEN BEGIN
          insertStatus:= 'danger*The forum Title already exists, kindly reply on it!';
          END
           ELSE BEGIN
            objBlogPost.INIT;
             objBlogPost."Blog Title":=blogTitle;
             objBlogPost."Blog Body":=blogBody;
             objBlogPost."Created ByDirNo":=dirNo;
             objBlogPost."Created ByDirName":=dirName;
             objBlogPost."Date Created":=TODAY;
             objBlogPost."Time Created":=TIME;

            IF objBlogPost.INSERT = TRUE THEN
            BEGIN
             insertStatus:='success*Forum created successfully, kindly follow up on replies';
            END ELSE
            BEGIN
             insertStatus:='danger*Error occured, forum could not be created!';
            END
          END
    end;

    procedure FnInsertBlogReply(blogReply: Text[250]; dirNo: Code[20]; dirName: Text; blogId: Integer) insertStatus: Text
    begin
        objBlogReply.INIT;
        objBlogReply.BlogIdCode:=blogId;
        objBlogReply."Blog Reply":=blogReply;
        objBlogReply."Replier DirNo":=dirNo;
        objBlogReply."Replier Name":=dirName;
        objBlogReply."Date Replied":=TODAY;
        objBlogReply."Time Replied":=TIME;

        IF objBlogReply.INSERT = TRUE THEN
        BEGIN
        insertStatus:='success*Your reply successfully send';
        END ELSE
        BEGIN
        insertStatus:='danger*Error occured, reply could not be created!';
        END
    end;

    procedure FnResetPassword(dirNo: Code[30]; newPassword: Text) passChangestatus: Text
    begin
        objPortalUser.RESET;
        objPortalUser.SETRANGE("customer No", dirNo);

        IF objPortalUser.FINDSET THEN BEGIN
          objPortalUser.Password:=newPassword;
          IF objPortalUser.MODIFY(TRUE) THEN
            BEGIN
              passChangestatus:='success*Your password was reset and sent to your email, kindly check your email!';
              END
            ELSE BEGIN
               passChangestatus:='danger*Error changing Password!';
            END
        END
        ELSE BEGIN
          passChangestatus:='danger*That director number does not exist';
        END
    end;

    procedure FnConfirmMeeting(meetingNo: Code[30]; dirNo: Code[30]; confirmStatus: Option) statusConfirmed: Text
    begin
        objBoardMeetingsAttendance.RESET;
        objBoardMeetingsAttendance.SETRANGE("Meeting Code", meetingNo);
        objBoardMeetingsAttendance.SETRANGE("Member No", dirNo);

        IF objBoardMeetingsAttendance.FINDSET THEN
          BEGIN
            objBoardMeetingsAttendance."Attendance Confirmation":=confirmStatus;
            IF objBoardMeetingsAttendance.MODIFY THEN
              BEGIN
                statusConfirmed:= 'success*Successfully reacted to the meeting confirmation!';
                END
              ELSE BEGIN
                statusConfirmed:= 'danger*Unknown error occured, could not save your confirmation!';
                END
          END
        ELSE BEGIN
          statusConfirmed:= 'danger*Meeting not found!';
        END
    end;

    procedure FnMeetConfStatus(meetCode: Code[30]; dirCode: Code[30]) confirmationStatus: Text
    begin
        objBoardMeetingsAttendance.RESET;
        objBoardMeetingsAttendance.SETRANGE("Meeting Code", meetCode);
        objBoardMeetingsAttendance.SETRANGE("Member No", dirCode);

        IF objBoardMeetingsAttendance.FINDSET THEN
          BEGIN
          confirmationStatus:= FORMAT(objBoardMeetingsAttendance."Attendance Confirmation");
          END
        ELSE BEGIN
          confirmationStatus:= 'Not found!';
        END
    end;

    procedure fnCountBoardMeetings(meetingCode: Code[30]) meetCount: Integer
    begin
        objBoardMeetings.RESET;
        objBoardMeetings.SETRANGE("Meeting group Code", meetingCode);
        objBoardMeetings.SETRANGE(Status,objBoardMeetings.Status::Completed);

        IF objBoardMeetings.FINDSET THEN
          BEGIN
            meetCount:= objBoardMeetings.COUNT;
            END
        ELSE BEGIN
          meetCount:=0;
          END
    end;

    procedure fnCountCommitteeMeetings(meetingCode: Code[30]) meetCount: Integer
    begin
        objCommiteeMeeting.RESET;
        objCommiteeMeeting.SETRANGE("Meeting group Code", meetingCode);
        objCommiteeMeeting.SETRANGE(Status,objCommiteeMeeting.Status::Completed);

        IF objCommiteeMeeting.FINDSET THEN
          BEGIN
            meetCount:= objCommiteeMeeting.COUNT;
            END
        ELSE BEGIN
          meetCount:=0;
        END
    end;

    procedure fInsertBoardAgendaComment(applicationNo: Code[50]; agendanNo: Code[30]; Comment: Text[50]) status: Text[100]
    var
        agendaLines: Record "Agenda Lines";
    begin
        agendaLines.RESET;
        agendaLines.SETRANGE("Board Meeting No",applicationNo);
        agendaLines.SETRANGE("Agenda No",agendanNo);
        IF agendaLines.FINDFIRST THEN BEGIN
          agendaLines.Comments:=Comment;
          IF agendaLines.MODIFY(TRUE) THEN BEGIN
            status:='success*Your Comment saved successfully!';
            END ELSE
            status:='danger*danger*Error occured, comment could not be saved!';
           END
    end;
}

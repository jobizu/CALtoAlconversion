codeunit 50100 eprocurement
{

    trigger OnRun()
    begin
        //MESSAGE(FORMAT(fnInsertRFIresponseHeader('VEND002', 'IFP00006')))
        //MESSAGE(FORMAT(fnSubmisionResponseStatus('PRQ00012')))
        //MESSAGE(FORMAT(fnCompleteSupplierReg('VEND002') ))
        //MESSAGE(FORMAT(fnGetEvalCritScores('BST00001', 2)))
        //MESSAGE(FORMAT(FnGenerateVendorstatement('VEND0922', 010119D, 101019D)));
        //MESSAGE(FORMAT(fnGetOwnerPercentage('VEND002')));
        //MESSAGE(fnInsertSpecialGrp('VEND002', 'Youth','KKK89' ,121220D, 121220D, 'Adulut'));
        MESSAGE(FnReqforRegistration('M&M ENERGY SOLUTIONS LTD','0721682406', 'info@mmenergy.co.ke','P052241038M', 'MARTIN MUNDIA'))
        // MESSAGE(fnNewSubmitTenderResponse('VEND039','NACOSTI:19/20TND_001'));
        //MESSAGE(fnDeleteBidAuditedBalsheet('2019' , 'VEND039', 'P-QUO019'))
         //MESSAGE(fngetBidResponseNumber('ITT00043','VEND017'));
    end;

    var
        Contact: Record Contact;
        QuotationsEvaluation: Record "Quotations Evaluation";
        objFiscalYear: Record "Financial Year Code";
        Bidders: Record Bidders;
        objPortalUsers: Record portalusers;
        objProcReqs: Record "Procurement Request";
        objBlogPost: Record Blog_Vendors;
        objBlogReply: Record BlogVendors_Replies;
        FILESPATH: Label '\\41.89.63.253\Downloads30\';
        objVendor: Record Vendor;
        objPRLines: Record "Procurement Request Lines";
        objSuppSelection: Record "Supplier Selection1";
        objDocAttachedTbl: Record "Document Attachment";
        objVendorBank: Record "Vendor Bank Account";
        objDirectors: Record "Vendor Business Owner";
        objLitigHistory: Record "Vendor Litigation History";
        objEmailsendCodeunit: Codeunit "Procurement Processing";
        objNoSeriesManagement: Codeunit "No. Series";
        objProcsetup: Record "Procurement Setup";
        objVendorSpecGentry: Record "Vendor Special Group Entry";
        objPastXp: Record "Vendor Past Experience";
        objBidResponseBalanceSheet: Record "Bid Audited Balance Sheet";
        objBalanceSheet: Record "Vendor Audited Balance Sheet";
        objPastExperience: Record "Bid Past Experience";
        objIncomeStatement: Record "Vendor Audited Income Statemen";
        objPurhcaseLinesDetails: Record "Purchase Line";
        objBidResponseIncomeStatement: Record "Bid Audited Income Statement";
        objFiledUploads: Record "Vendor Filed Reg Document";
        objBidResponseEquipments: Record "Bid Equipment Specification";
        objProfstaff: Record "Vendor Professional Staff";
        objStaffQualif: Record "Vendor Staff Qualification";
        objStaffXP: Record "Vendor Staff Experience";
        objRFIResponse: Record "RFI Response";
        objIFPResponseLine: Record "IFP Response Line";
        ProcurementSetup: Record "Procurement Setup";
        NoMgt: Codeunit "No. Series";
        objRFIrespFiledDocument: Record "RFI Response Filed Document";
        objBidScoreCriteria: Record "Bid Score Criteria Group";
        Purch: Record "Purchase Header";
        Vendor: Record Vendor;
        BidOwner: Record "Bid Business Owner";
        VendBusinessOwner: Record "Vendor Business Owner";
        BidPreferences: Record "Bid Preference & Reservation";
        VendSpecialGroup: Record "Vendor Special Group Entry";
        BidLitigation: Record "Bid Litigation History";
        VendLitigation: Record "Vendor Litigation History";
        BidPastExperience: Record "Bid Past Experience";
        VendPastExperience: Record "Vendor Past Experience";
        BidAuditedBal: Record "Bid Audited Balance Sheet";
        VendAuditedBal: Record "Vendor Audited Balance Sheet";
        BidIncomeStat: Record "Bid Audited Income Statement";
        VendIncomeStat: Record "Vendor Audited Income Statemen";
        BidVendBankAccount: Record "Bid Vendor Bank Account";
        VendBankAccount: Record "Vendor Bank Account";
        BidKeyStaff: Record "Bid Key Staff";
        VendKeyStaff: Record "Vendor Professional Staff";
        BidKeyStaffQual: Record "Bid Key Staff Qualification";
        VendKeyStaffQual: Record "Vendor Staff Qualification";
        BidStaffExperience: Record "Bid Key Staff Experience";
        VendStaffExperience: Record "Vendor Staff Experience";
        IFS: Record "Standard Purchase Code";
        IFSLines: Record "Standard Purchase Line";
        PurchLines: Record "Purchase Line";
        objTenderSecurity: Record "Bid_Contract Security Register";
        objVendorSpecialGroup: Record "Vendor Special Group Entry";
        RecordIDNumber: RecordID;
        EprocurementStatistics: Record "Eprocurement Statistics";
        FileDirectory: Text[50];
        FileName: Text[500];

    procedure FnRegisterVendor(vendorName: Code[100]; supplierCategory: Code[20]; country: Code[10]; postAddress: Text; postCode: Code[20]; phoneNumber: Code[20]; emailAddress: Text; kraPin: Code[20]; taxCompliance: Code[100]; password: Text; confirmPassword: Text) status: Text
    begin
        status:='danger*Your account could not be created. Please try again later';
        IF NOT (password = confirmPassword) THEN BEGIN
          status:='danger*Password does not match confirm password. Please enter again';
          END ELSE IF STRLEN(password)<4 THEN BEGIN
              status:='danger*Password is too short. Minimum four(4) characters. Please enter again!';
            END
            ELSE BEGIN
              Contact.RESET;
              Contact.SETRANGE("E-Mail", emailAddress);
              IF Contact.FINDSET THEN BEGIN
                  status:='danger*Another vendor with the given email address exists!';
                END ELSE BEGIN
                  Contact.INIT;
                  Contact.Name := vendorName;
                  Contact."Country/Region Code" :=country;
                  Contact.Address:= postAddress;
                  Contact."Post Code":= postCode;
                  Contact.VALIDATE("Post Code");
                  Contact."Phone No.":= phoneNumber;
                  Contact."E-Mail":= emailAddress;
                  Contact."KRA PIN":= kraPin;
                  Contact."Tax Compliance Certificate No":= taxCompliance;
                  Contact."Entity Type":=Contact."Entity Type"::Organization;
                  Contact.password:= password;
                  IF Contact.INSERT(TRUE) THEN BEGIN
                    //success insert into contact
                    objPortalUsers.RESET;
                    objPortalUsers.SETRANGE("customer No", Contact."No.");
                    IF objPortalUsers.FINDSET THEN
                      BEGIN
                         status:='danger*The username already exist!';
                        END ELSE BEGIN
                          objPortalUsers.INIT;
                          objPortalUsers."customer No":=Contact."No.";
                          objPortalUsers.Password:= Contact.password;
                          objPortalUsers.Email:=Contact."E-Mail";
                          objPortalUsers.IDNoorRegNo:=Contact."ID Number";
                          IF objPortalUsers.INSERT(TRUE) THEN
                            //success insert into portal users
                            BEGIN
                              status:='success*Your vendor account was successfully created. Please log in to complete your profile!';
                            END
                              ELSE BEGIN
                                 status:='danger*Error!, unknown error occured while saving, contact main office';
                              END
                         END
                      END
                  ELSE BEGIN
                    status:='danger*Error!, unknown error occured, contact main office';
                  END
            END;
        END;
        EXIT(status);
    end;

    procedure resetPass(emailAddress: Text) status: Text
    var
        emailvalidations: Record emailvalidations;
        password: Integer;
        error: Boolean;
        emailvalidations2: Record emailvalidations;
        message: Text;
    begin
        status:='Reset Password Unsuccessful*We could not reset your password. Please try again later*error';
        error:=FALSE;
        Contact.RESET;
        Contact.SETRANGE("E-Mail", emailAddress);
        IF Contact.FINDSET THEN BEGIN
          emailvalidations.RESET;
          emailvalidations.SETRANGE(user, Contact."No.");
          emailvalidations.SETRANGE(used, FALSE);
          IF emailvalidations.FINDSET THEN BEGIN
            emailvalidations.used:= TRUE;
            emailvalidations.MODIFY(TRUE);
            COMMIT;
            END;
            WHILE NOT error DO BEGIN
              password:= RANDOM(9999999);
              IF password>999999 THEN
                error := TRUE;
            END;
            IF error THEN BEGIN
            emailvalidations2.INIT;
            emailvalidations2.user:= Contact."No.";
            emailvalidations2.generatedAt:= CURRENTDATETIME;
            emailvalidations2."key":= FORMAT(password);
            emailvalidations2.Email:= Contact."E-Mail";
            emailvalidations2.used:=FALSE;
            IF emailvalidations2.INSERT(TRUE) THEN BEGIN
              message:= 'Dear <strong>'+Contact.Name+'</strong>, <br/> We have received your password reset request. <br/> <a href="http://localhost:56572/Activate?userCode='+emailvalidations2.user+'&&key='+emailvalidations2."key";
              message+='"> Please click here to complete your request.</a> <br/> <br/> This link will expire in 30 minutes';
              sendEmail(Contact."E-Mail", 'Password Reset Request', message);
              status:='Reset Password Successful*Your request to reset your password was successful. Please follow the instructions sent to your email*success';
              END ELSE BEGIN
                status:='Reset Password Unsuccessful*We could not reset your password. Please try again later*error';
                END;

            END;
          END ELSE BEGIN
            status:='Reset Password Unsuccessful*A user with the given email address does not exist. Please try again later*error';
            END;
        EXIT(status);
    end;

    procedure FnApplyPreQualification(contactNo: Code[20]; supplierCategory: Code[50]) status: Text
    var
        PrequalifiedSuppliers1: Record "Prequalified Suppliers1";
    begin
        Contact.RESET;
        Contact.SETRANGE("No.", contactNo);
        IF Contact.FINDSET THEN BEGIN
          PrequalifiedSuppliers1.RESET;
          PrequalifiedSuppliers1.SETRANGE("Contact No", contactNo);
          PrequalifiedSuppliers1.SETRANGE(Category, supplierCategory);
          IF PrequalifiedSuppliers1.FINDSET THEN BEGIN
            status:='danger*Your have already applied for prequalification in this category!';
            END ELSE BEGIN
                PrequalifiedSuppliers1.INIT;
                PrequalifiedSuppliers1."Contact No":= contactNo;
                PrequalifiedSuppliers1.VALIDATE("Contact No");
                PrequalifiedSuppliers1.Category:= supplierCategory;
                PrequalifiedSuppliers1.VALIDATE(Category);

                IF PrequalifiedSuppliers1.INSERT(TRUE) THEN BEGIN
                   status:='success*Your registration for prequalification has been received!';
                END ELSE BEGIN
                    status:='danger*Your application for PreQualification was unsuccessful. Please try again later!';
                END;
             END;
          END ELSE BEGIN
            status:='danger*Account Error, Kindly contact Nacosti Office for Assistance!';
        END;
        EXIT(status);
    end;

    procedure FnApplyPreQualificationsDetails(contactNo: Code[20]; supplierCategory: Code[50]) status: Text
    var
        PrequalifiedSuppliers1: Record "Prequalified Suppliers1";
    begin
        Contact.RESET;
        Contact.SETRANGE("No.", contactNo);
        IF Contact.FINDSET THEN BEGIN
          PrequalifiedSuppliers1.RESET;
          PrequalifiedSuppliers1.SETRANGE("Contact No", contactNo);
          PrequalifiedSuppliers1.SETRANGE(Category, supplierCategory);
          IF PrequalifiedSuppliers1.FINDSET THEN BEGIN
            status:='danger*Your have already applied for prequalification in this category!';
            END ELSE BEGIN
                PrequalifiedSuppliers1.INIT;
                PrequalifiedSuppliers1."Contact No":= contactNo;
                PrequalifiedSuppliers1.VALIDATE("Contact No");
                PrequalifiedSuppliers1.Category:= supplierCategory;
                PrequalifiedSuppliers1.VALIDATE(Category);

                IF PrequalifiedSuppliers1.INSERT(TRUE) THEN BEGIN
                   status:='success*Your registration for prequalification has been received!';
                END ELSE BEGIN
                    status:='danger*Your application for PreQualification was unsuccessful. Please try again later!';
                END;
             END;
          END ELSE BEGIN
            status:='danger*Account Error, Kindly contact Nacosti Office for Assistance!';
        END;
        EXIT(status);
    end;

    procedure getCurrentYear(): Code[50]
    var
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
    begin
        IF PurchasesPayablesSetup.GET() THEN
              EXIT(PurchasesPayablesSetup."Current Year");
    end;

    procedure fnApplyRFQ(contactNo: Code[50]; quantity: Decimal; amount: Decimal; rfqNo: Code[50]; email: Text; vendorNo: Code[50]) status: Text
    var
        TenderBids: Record "Tender Bids";
    begin
        TenderBids.RESET;
        TenderBids.SETRANGE("Bidder Email",email);
        TenderBids.SETRANGE("Requisition No",rfqNo);
        IF TenderBids.FINDSET THEN BEGIN
        status:='danger*You have already applied in the chosen RFQ!';
          END ELSE BEGIN
            TenderBids.INIT;
            TenderBids.contactNo:= contactNo;
            TenderBids.VALIDATE(contactNo);
            TenderBids."Requisition No":= rfqNo;
            TenderBids.VALIDATE("Requisition No");
            TenderBids.Quantity:=quantity;
            TenderBids."Unit Price":=amount;
            TenderBids.VALIDATE("Unit Price");
            TenderBids."Vendor No":=vendorNo;
            IF TenderBids.INSERT(TRUE) THEN BEGIN
              status:='success*Your submission for RFQ has been received!';
              END ELSE BEGIN
                status:='danger*Snaap! Unknown error occured, contact NACOSTI Office!';
                END;
            END;
        EXIT(status);
    end;

    procedure applyRFQOLD(contactNo: Code[50]; password: Text; quantity: Decimal; amount: Decimal; rfqNo: Code[50]) status: Text
    begin
        status:='RFQ Application Unsuccessful*Your application for RFQ was not successful*error';
        Contact.RESET;
        Contact.SETRANGE("No.", contactNo);
        Contact.SETRANGE(password, password);
        IF NOT Contact.FINDSET THEN BEGIN
          status:='RFQ Application Unsuccessful*An account with the given credentials does not exist*error';
          END ELSE BEGIN
        QuotationsEvaluation.RESET;
        QuotationsEvaluation.SETRANGE("Contact No", contactNo);
        QuotationsEvaluation.SETRANGE("Ref No.", rfqNo);
        IF QuotationsEvaluation.FINDSET THEN BEGIN
        status:='Duplicate RFQ*You have already applied in the chosen RFQ*error';
          END ELSE BEGIN
            QuotationsEvaluation.INIT;
            QuotationsEvaluation."Contact No":= contactNo;
            QuotationsEvaluation.VALIDATE("Contact No");
            QuotationsEvaluation."Ref No.":= rfqNo;
            QuotationsEvaluation.VALIDATE("Ref No.");
            QuotationsEvaluation."Minimum Order Amount":= amount;
            QuotationsEvaluation."Minimum Order Quantity":= quantity;
            IF QuotationsEvaluation.INSERT(TRUE) THEN BEGIN
              status:='RFQ Application Received*Your application for RFQ has been received*success';
              END ELSE BEGIN
                status:='RFQ Application Unsuccessful*Your application for RFQ was not successful*error';
                END;
            END;
            END;
        EXIT(status);
    end;

    procedure sendEmail(recipient: Text; title: Text; message: Text): Boolean
    var
        objMail: Codeunit "Email Message";
        objmailEmail: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        SMTPMailSetup: Record "Email Account" temporary;
        smtpmailsetupScenario: Codeunit "Email Scenario";
    begin
        smtpmailsetupScenario.GetDefaultEmailAccount(SMTPMailSetup);
        objMail.Create(recipient, title, message, TRUE);
           if not objmailEmail.Send(objMail, Enum::"Email Scenario"::Default) then
               Error(GetLastErrorText());
    end;

    procedure FnAddVendorSpecialGroupDetails(vendorNo: Code[100]; agpocertno: Code[10]; registeredspecialgroup: Code[10]; productservicecategory: Text; certeffectivedate: Date; certexpirydate: Date) status: Text
    begin

          objVendorSpecialGroup.RESET;
          objVendorSpecialGroup.SETRANGE("Certifcate No",agpocertno);
          IF objVendorSpecialGroup.FINDSET THEN BEGIN
            objVendorSpecialGroup."Certifcate No":=agpocertno;
            objVendorSpecialGroup."Vendor Category":=registeredspecialgroup;
            objVendorSpecialGroup."Vendor No":=vendorNo;
            objVendorSpecialGroup."Registered Special Group":=registeredspecialgroup;
            objVendorSpecialGroup."Products/Service Category":=productservicecategory;
            objVendorSpecialGroup."Certificate Expiry Date":=certexpirydate;
            objVendorSpecialGroup."Effective Date":=certeffectivedate;
           IF objVendorSpecialGroup.MODIFY(TRUE) THEN BEGIN
              status:='success*The Certificate Details was successfully updated';
             END ELSE BEGIN
            status:='danger*The Certificate Details was not successfully inserted';
               END;
               END ELSE BEGIN
            objVendorSpecialGroup.INIT;
           objVendorSpecialGroup."Vendor Category":=registeredspecialgroup;
           objVendorSpecialGroup."Certifcate No":=agpocertno;
            objVendorSpecialGroup."Vendor No":=vendorNo;
            objVendorSpecialGroup."Registered Special Group":=registeredspecialgroup;
            objVendorSpecialGroup."Products/Service Category":=productservicecategory;
            objVendorSpecialGroup."Certificate Expiry Date":=certexpirydate;
            objVendorSpecialGroup."Effective Date":=certeffectivedate;
             IF objVendorSpecialGroup.INSERT(TRUE) THEN BEGIN
                status:='success*The Certificate Details was successfully Inseted';
               END ELSE BEGIN
              status:='danger*The Certificate Details was not successfully inserted';
             END;
         EXIT(status);
        END;
    end;

    procedure activateAccount(userCode: Code[100]; "key": Text; password: Text; confirmpassword: Text) status: Text
    var
        emailvalidations: Record emailvalidations;
        error: Boolean;
        duration: Decimal;
    begin
         status:='Reseting password Unsuccessful*Your request to reset your password failed. Please try again*error';
         error:= FALSE;
         IF STRLEN(password)<4 THEN BEGIN
           error:=TRUE;
            status:='Reseting password Unsuccessful*Your chosen password is too short. It should be at least 4 characters*error';
           END;
           IF NOT (password= confirmpassword) THEN BEGIN
           error:=TRUE;
              status:='Reseting password Unsuccessful*Password does not match confirm password*error';
             END;


        IF NOT error THEN BEGIN
         emailvalidations.RESET;
         emailvalidations.SETRANGE(user, userCode);
         emailvalidations.SETRANGE("key", "key");
         //emailvalidations.SETRANGE(used, FALSE);
         IF emailvalidations.FINDSET THEN BEGIN
           IF emailvalidations.used THEN BEGIN
              status:='Reseting password Unsuccessful*The given passkey has already been used. Please try resetting the password again*error';
             END ELSE BEGIN
               duration := CURRENTDATETIME-emailvalidations.generatedAt;
               duration := (duration/60000);
               IF(duration>30) THEN BEGIN
                 status:='Reseting password Unsuccessful*The given passkey has expired. Please try resetting the password again*error';
               END ELSE BEGIN
                 Contact.RESET;
                 Contact.SETRANGE("No.", userCode);
                 IF Contact.FINDSET THEN BEGIN
                   Contact.password:= password;
                   IF Contact.MODIFY(TRUE) THEN BEGIN
                     emailvalidations.used:= TRUE;
                     emailvalidations.MODIFY(TRUE);
                     status:='Reseting Password Successful*Your password was successfully updated. Please proceed to log in*success';

                     END ELSE BEGIN
                       status:='Reseting password Unsuccessful*Your password could not be updated. Please try again*error';
                       END;
                   END ELSE BEGIN
                     status:='Reseting password Unsuccessful*An account with the given credentials does not exist*error';
                     END;
              END;
               END;
           END ELSE BEGIN
              status:='Reseting password Unsuccessful*A request with the given pass key does not exist. Please try resetting the password again*error';
             END;
             END;
        EXIT(status);
    end;

    procedure FnAddDirectors(contactNo: Code[100]; directorFullname: Text) status: Text
    begin
         Contact.RESET;
         Contact.SETRANGE("No.", contactNo);
         IF Contact.FINDSET THEN BEGIN
           Contact."Director 1 Name":= directorFullname;
           IF Contact.MODIFY(TRUE) THEN BEGIN
              status:='success*The director successfully updated';
             END ELSE BEGIN
                 status:='danger*Unknown error occured, could not update!';
               END;
           END ELSE BEGIN
              status:='danger*User not available';
             END;
        EXIT(status);
    end;

    procedure FnApplyforTender(tenderNo: Code[50]; vendorNo: Code[50]; Email: Text[100]) status: Text
    begin
          Bidders.RESET;
          Bidders.SETRANGE("Ref No.", tenderNo);
          Bidders.SETRANGE("E-mail", Email);
        IF Bidders.FINDSET THEN BEGIN
          status:= 'danger*You have already applied for this tender!'
          END ELSE BEGIN
             Bidders.INIT;
             Bidders."Vendor No":= vendorNo;
             Bidders.VALIDATE("Vendor No");
             Bidders."E-mail":=Email;
             Bidders."Ref No.":=tenderNo;
            IF Bidders.INSERT(TRUE) THEN
              BEGIN
                 status:= 'success*Your bid placed successfully!'
              END ELSE BEGIN
                  status:= 'danger*Snaap! Unknown error occured, contact NACOSTI Office'
              END
          END;
        EXIT(status);
    end;

    procedure fnCountOpenTenders() myCount: Integer
    begin
        objProcReqs.RESET;
        objProcReqs.SETRANGE("Process Type", objProcReqs."Process Type"::Tender);
        objProcReqs.SETRANGE(Status, objProcReqs.Status::Open);
        IF objProcReqs.FINDSET THEN BEGIN
          myCount:=objProcReqs.COUNT;
          END ELSE BEGIN
            myCount:=0;
        END
    end;

    procedure fnCountAppliedTenders(vendorNo: Code[30]) myCount: Integer
    begin
        Bidders.RESET;
        Bidders.SETRANGE("Vendor No", vendorNo);
        IF Bidders.FINDSET THEN BEGIN
          myCount:=Bidders.COUNT;
          END ELSE BEGIN
            myCount:=0;
        END
    end;

    procedure fnCountTendersAwarded(vendorNo: Code[30]) myCount: Integer
    begin
        Bidders.RESET;
        Bidders.SETRANGE("Vendor No", vendorNo);
        Bidders.SETRANGE(Successful, TRUE);
        IF Bidders.FINDSET THEN BEGIN
          myCount:=Bidders.COUNT;
          END ELSE BEGIN
            myCount:=0;
            END
    end;

    procedure FnApplyforOpenTender(tenderNo: Code[50]; amount: Decimal; contactNo: Code[50]; Email: Text[100]) status: Text
    begin
        //  Bidders.RESET;
        //  Bidders.SETRANGE("Ref No.", tenderNo);
        //  Bidders.SETRANGE("E-mail", Email);
        //
        // IF Bidders.FINDSET THEN BEGIN
        //  status:= 'danger*You have already applied for this tender!'
        //  END ELSE BEGIN
        //     Bidders.INIT;
        //     Bidders."Vendor No":= contactNo;
        //     Bidders.VALIDATE("Contact No");
        //     Bidders."E-mail":=Email;
        //     Bidders."Ref No.":=tenderNo;
        //     Bidders."Tender Amount":= amount;
        //
        //    IF Bidders.INSERT(TRUE) THEN
        //      BEGIN
        //         status:= 'success*Your bid placed successfully!'
        //      END ELSE BEGIN
        //          status:= 'danger*Snaap! Unknown error occured, contact NACOSTI Office'
        //      END
        //  END;
        // EXIT(status);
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
             objBlogPost."Created ByVendorNo":=dirNo;
             objBlogPost."Created ByVendorName":=dirName;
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
        objBlogReply."Replier VendorNo":=dirNo;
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

    procedure FnChangePassword(emailaddress: Text; currentPassword: Text; newPassword: Text; confirmNewPassword: Text) status: Text
    var
        DynasoftPortalUser: Record "Dynasoft Portal User";
    begin

        DynasoftPortalUser.RESET;
        DynasoftPortalUser.SETRANGE("Authentication Email",emailaddress);
        IF DynasoftPortalUser.FINDSET THEN BEGIN
          IF DynasoftPortalUser."Password Value" = currentPassword THEN BEGIN
            IF newPassword = confirmNewPassword THEN BEGIN
              DynasoftPortalUser."Password Value":= newPassword;
              DynasoftPortalUser."Change Password":=TRUE;
              DynasoftPortalUser."Last Modified Date":=TODAY;
             IF DynasoftPortalUser.MODIFY(TRUE) THEN  BEGIN
               status:='success*Your password was successfully changed';
               END ELSE BEGIN
                 status:='danger*Your password could not be reset';
                 END;
              END ELSE BEGIN
                status:='passwordmismatch*New password and Confirmed new password do not match';
                END;
            END ELSE BEGIN
              status:='worngcurrentpassword*Wrong current password.Kindly Ensure that the Current Password is Correct';
              END;
          END ELSE BEGIN
            status:='novendorfound*The specified Email Address does not exist';
            END;
    end;

    procedure FnEditProfile(email: Text; fullname: Text; kraPin: Code[20]; taxtPin: Code[20]; phoneNo: Code[20]) status: Text
    begin
        Contact.RESET;
        Contact.SETRANGE("E-Mail", email);
        IF Contact.FINDSET THEN BEGIN
          Contact.Name:=fullname;
          Contact."KRA PIN":=kraPin;
          Contact."Tax Compliance Certificate No":=taxtPin;
          Contact."Phone No.":=phoneNo;
          IF Contact.MODIFY THEN BEGIN
             status:='success*Profile modified successfully!'
           END
           ELSE BEGIN
              status:='danger*Profile modification failed!'
          END
          END ELSE BEGIN
        status:='danger*user nor found';
        END
    end;

    procedure FnResetPassword(emailaddress: Text) passChangestatus: Text
    var
        DynasoftPortalUser: Record "Dynasoft Portal User";
        RandomDigit: Text;
        Body: Text;
    begin
        DynasoftPortalUser.RESET;
        DynasoftPortalUser.SETRANGE("Authentication Email",emailaddress);
        IF DynasoftPortalUser.FINDSET THEN BEGIN
        RandomDigit := CREATEGUID;
        RandomDigit := DELCHR(RandomDigit,'=','{}-01');
        RandomDigit := COPYSTR(RandomDigit,1,8);
        DynasoftPortalUser."Password Value":=RandomDigit;
        DynasoftPortalUser."Last Modified Date":=TODAY;
        DynasoftPortalUser."Change Password":=FALSE;
        IF DynasoftPortalUser.MODIFY(TRUE) THEN BEGIN
              //Portal Statistics
             EprocurementStatistics.RESET;
              EprocurementStatistics.SETRANGE("Vendor Email",DynasoftPortalUser."Authentication Email");
              EprocurementStatistics.SETRANGE("Procurement Process",EprocurementStatistics."Procurement Process"::"Password Reset");
              IF EprocurementStatistics.FINDSET THEN BEGIN
                EprocurementStatistics.Step := 'Password Reset';
                EprocurementStatistics."Last Modified Date" := CURRENTDATETIME;
                EprocurementStatistics.MODIFY(TRUE);
              END ELSE BEGIN
                EprocurementStatistics.INIT;
                EprocurementStatistics."Vendor No" := DynasoftPortalUser."Record ID";
                EprocurementStatistics.VALIDATE("Vendor No");
                EprocurementStatistics."Procurement Process" := EprocurementStatistics."Procurement Process"::"Password Reset";
                EprocurementStatistics.Step := 'Password Reset';
                EprocurementStatistics."Last Modified Date" := CURRENTDATETIME;
                EprocurementStatistics.INSERT(TRUE);
              END;
          passChangestatus:='success*Password Reset Successfully';
         ResetSendEmail(emailaddress);
          END ELSE BEGIN
          passChangestatus:='danger*The Password was Not Modified';
          END;
          END ELSE BEGIN
          passChangestatus:='emailnotfound*Email Address is Missing';
          END;
    end;

    procedure FnGenerateVendorstatement(vendorNo: Code[20]; startDate: Date; endDate: Date) status: Text
    begin
         objVendor.RESET;
         objVendor.SETRANGE(objVendor."No.", vendorNo);
         IF objVendor.FINDSET THEN BEGIN
           // objVendor.SETFILTER(objVendor."Date Filter", FORMAT(FORMAT(startDate)  +'..'+ FORMAT(endDate)));

             IF FILE.EXISTS(FILESPATH+'\Statements\'+FORMAT(vendorNo)+'.pdf') THEN BEGIN
               FILE.ERASE(FILESPATH+'\Statements\'+FORMAT(vendorNo)+'.pdf');
               REPORT.SAVEASPDF(304, FILESPATH+'\Statements\'+FORMAT(vendorNo)+'.pdf');
               status:='success*Downloads30\Statements\'+FORMAT(vendorNo)+'.pdf';
             END
             ELSE BEGIN
                status:='danger*Error generating vendor Report!';
               ERROR(status);
             END
         END
         ELSE  BEGIN
           status:='danger*Vendor number not found!';
        END;
    end;

    procedure FnGenerateRfQDocument(vendorNo: Code[20]; rfQNo: Code[50]) status: Text
    begin
         objVendor.RESET;
         objVendor.SETRANGE(objVendor."No.", vendorNo);
         IF objVendor.FINDSET THEN BEGIN
           // objVendor.SETFILTER(objVendor."Date Filter", FORMAT(FORMAT(startDate)  +'..'+ FORMAT(endDate)));

             IF FILE.EXISTS(FILESPATH+'\RFQs\'+FORMAT(vendorNo)+'.pdf') THEN BEGIN
               FILE.ERASE(FILESPATH+'\RFQs\'+FORMAT(vendorNo)+'.pdf');
               REPORT.SAVEASPDF(70002, FILESPATH+'\RFQs\'+FORMAT(vendorNo)+'.pdf');
               status:='success*Downloads30\RFQs\'+FORMAT(vendorNo)+'.pdf';
             END
             ELSE BEGIN
                status:='danger*Error generating vendor Report!';
               ERROR(status);
             END
         END
         ELSE  BEGIN
           status:='danger*Vendor number not found!';
        END;
    end;

    procedure fnAddPurchaseReqLine(reqNo: Code[30]; itemNo: Code[30]; quantity: Decimal; unitPrice: Decimal; vendorNo: Code[30]; lineNo: Integer; type: Option) insertStatus: Text
    begin
        objPRLines.RESET;
        objPRLines.SETRANGE("Vendor No", vendorNo);
        objPRLines.SETRANGE(No, itemNo);
        IF objPRLines.FINDSET THEN BEGIN
          insertStatus:='danger*You have already applied for that Item';
        END
        ELSE BEGIN
          objPRLines.INIT;
          objPRLines."Requisition No":=reqNo;
        //  IF objPRLines.FINDLAST THEN
        //    objPRLines."Line No":=objPRLines."Line No"+1000;
          objPRLines.VALIDATE("Requisition No");
          objPRLines.No:=itemNo;
          objPRLines.VALIDATE(No);
          objPRLines.Quantity:=quantity;
          objPRLines."Unit Price":=unitPrice;
          objPRLines.VALIDATE("Unit Price");
          objPRLines."Vendor No":=vendorNo;
          objPRLines."Order Date":=TODAY;
          objPRLines.Type:=type;

        IF objPRLines.INSERT(TRUE) THEN BEGIN
          insertStatus:='success*Your Application successfully submitted!';
        END ELSE BEGIN
          insertStatus:='danger*Error occured while submitting your request!';
          END
        END
    end;

    procedure FnReqforRegistration(registeredBusinessName: Code[100]; phoneNumber: Code[100]; emailAddress: Text; taxRegkraPin: Code[100]; contactName: Code[100]) status: Text
    begin
           Contact.RESET;
              Contact.SETRANGE("E-Mail", emailAddress);
              IF Contact.FINDSET THEN BEGIN
                  //status:='danger*Another vendor with the given email address exists!';
                status:='danger*You have an active vendor registration that is awaiting processing. Kindly contact NACOSTI at scm@nacosti.go.ke for further guidelines.';
                END ELSE BEGIN
                  objProcsetup.GET;
                  Contact.INIT;
                  Contact."No.":=objNoSeriesManagement.GetNextNo(objProcsetup."Request For Registration Nos", TODAY);
                  Contact."Company No.":=Contact."No.";
                  Contact.VALIDATE("No.");
                  //MESSAGE(Contact."No.");
                  Contact."Portal Request":=TRUE;
                  Contact.Name := registeredBusinessName;
                  Contact."Name 2":= contactName;
                  Contact."Phone No.":= phoneNumber;
                  Contact."E-Mail":= emailAddress;
                  Contact."VAT Registration No.":= taxRegkraPin;
                  Contact.Type:=Contact.Type::Company;
                  IF Contact.INSERT() THEN BEGIN
                    //Portal Statistics
                    EprocurementStatistics.RESET;
                    EprocurementStatistics.SETRANGE("Vendor Email",emailAddress);
                    EprocurementStatistics.SETRANGE("Procurement Process",EprocurementStatistics."Procurement Process"::"Portal Registration");
                    IF EprocurementStatistics.FINDSET THEN BEGIN
                      EprocurementStatistics.Step := 'Account Creation';
                      EprocurementStatistics."Last Modified Date" := CURRENTDATETIME;
                      EprocurementStatistics.MODIFY(TRUE);
                    END ELSE BEGIN
                      EprocurementStatistics.INIT;
                      EprocurementStatistics."Vendor Name" := registeredBusinessName;
                      EprocurementStatistics."Vendor Email" := emailAddress;
                      EprocurementStatistics."Procurement Process" := EprocurementStatistics."Procurement Process"::"Portal Registration";
                      EprocurementStatistics.Step := 'Account Creation';
                      EprocurementStatistics."Last Modified Date" := CURRENTDATETIME;
                      EprocurementStatistics.INSERT(TRUE);
                    END;
                    //success insert into contact
                    status:='success*Your Account Creation Request have been successfully submitted.Kindly Check your Email Account for More Details!';
                    //send  email notif to procurement department //get code here
                    objEmailsendCodeunit.FnSendEmaiNotificationOnSupplierRegRequest(Contact);
                  END ELSE BEGIN
                     status:='danger*Error!,unknown error occured while saving, contact main office';
                  END
            END;

        EXIT(status);
    end;

    procedure fnBLOBRfQDocument(Vendorname: Code[50]; RFQNo: Code[50]; var BigText: BigText)
    var
        Filename: Text[100];
        Convert: DotNet "System.Convert";
        Path: DotNet "System.IO.Path";
        _File: DotNet "System.IO.File";
        FileAccess: DotNet "System.IO.FileAccess";
        FileMode: DotNet "System.IO.FileMode";
        MemoryStream: DotNet "System.IO.MemoryStream";
        FileStream: DotNet "System.IO.FileStream";
        Outputstream: OutStream;
    begin
           objSuppSelection.RESET;
           objSuppSelection.SETRANGE("Supplier Name",Vendorname);

           Filename:= Path.GetTempPath()+Path.GetRandomFileName();

           IF objSuppSelection.FINDSET()
             THEN BEGIN
             objProcReqs.SETFILTER(No,RFQNo);

             REPORT.SAVEASPDF(70002,Filename, objSuppSelection);
             FileMode:=4;
             FileAccess:=1;

             FileStream:=_File.Open(Filename,FileMode,FileAccess);

             MemoryStream:=MemoryStream.MemoryStream();

             MemoryStream.SetLength(FileStream.Length);
             FileStream.Read(MemoryStream.GetBuffer(),0,FileStream.Length);

             BigText.ADDTEXT((Convert.ToBase64String(MemoryStream.GetBuffer())));

             MemoryStream.Close();
             MemoryStream.Dispose();
             FileStream.Close();
             FileStream.Dispose();
             _File.Delete(Filename);

         END
        ELSE BEGIN
         ERROR('Error generating report');
        END;
    end;

    procedure fnDownloadRfQPTDoc()
    begin
    end;

    procedure fnSupplierRegistration(businessType: Text; vendorType: Option; ownershipType: Option; industryGroup: Text; postacode: Code[20]; countryofOrigin: Code[20]; companysize: Code[20]; nominalCap: Decimal; dealerType: Option; dateofIncorporation: Date; dateofOps: Date; languageCode: Code[20]; vision: Text; mision: Text; poAddress: Code[20]; locationAddress: Code[50]; postaCity: Text; webUrl: Text; telephoneNo: Code[20]; buildingNo: Code[20]; floorNo: Code[10]; plotNo: Code[10]; streetorRoad: Text; faxNo: Code[20]; maxbizvalue: Decimal; mobileNo: Code[20]; natureofBiz: Code[250]; vendorNo: Code[20]; certofIncopNo: Code[20]; SupplierCategory: Code[50]) insertstatus: Text
    begin
        objVendor.RESET;
        objVendor.SETRANGE("No.", vendorNo);
        IF objVendor.FINDSET THEN BEGIN

        objVendor.SETRANGE("Registrn Submitted onPortal", TRUE);
        IF objVendor.FINDSET THEN BEGIN
          insertstatus:='danger*You have already submitted your application, consider editing it!';
        END
        ELSE BEGIN
          objVendor."Business Type":=businessType;
          objVendor."Supplier Type":=vendorType;
          objVendor."Dealer Type":=dealerType;
          objVendor."Registration/Incorporation No.":=certofIncopNo;
          objVendor."Ownership Type":=ownershipType;
          objVendor."Reg/Incorporation Date":=dateofIncorporation;
          objVendor."Operations Start Date":=dateofOps;
          objVendor."Language Code":=languageCode;
          objVendor."Industry Group":=industryGroup;
          objVendor."Vision Statement":=vision;
          objVendor."Mission Statement":=mision;
          objVendor.Address:=poAddress;
          objVendor."Address 2":=locationAddress;
          objVendor."Post Code":=postacode;
          objVendor."Supplier Category":=SupplierCategory;
          objVendor.City:=postaCity;
          objVendor."Country/Region Code":=countryofOrigin;
          objVendor."Website Url":=webUrl;
          objVendor.Tel:=telephoneNo;
          objVendor."Building/House No":=buildingNo;
          objVendor.Floor:=floorNo;
          objVendor."Plot No":=plotNo;
          objVendor.Street:=streetorRoad;
          objVendor."Fax No.":=faxNo;
          objVendor."Company Size":=companysize;
          objVendor."Nominal Capital LCY":=nominalCap;
          objVendor."Max Value of Business":=maxbizvalue;
          objVendor."Phone No.":=mobileNo;
          objVendor."Nature of Business":=natureofBiz;
        IF objVendor.MODIFY(TRUE) THEN BEGIN
            insertstatus:='success*Your information submitted successfully!';
          END ELSE BEGIN
            insertstatus:='danger*System Unknown Error Occured!';
          END

        END
        END
        ELSE BEGIN
        insertstatus:='danger*Vendor does not exist!';
        END
    end;

    procedure fnSupplierCommunicationDetailsRegistration(vendor: Text; tpostcode: Text; tCountryofOrigin: Code[100]; tPoBox: Code[100]; tPhysicalLocation: Text; tPostaCity: Code[100]; tstreetorRoad: Code[100]) insertstatus: Text
    begin
        objVendor.RESET;
        objVendor.SETRANGE("No.", vendor);
        IF objVendor.FINDSET THEN BEGIN
        objVendor.SETRANGE("Registrn Submitted onPortal", TRUE);
        IF objVendor.FINDSET THEN BEGIN
          insertstatus:='danger*You have already submitted your application, consider editing it!';
        END
        ELSE BEGIN
          objVendor."Post Code":=tpostcode;
          objVendor.VALIDATE("Post Code");
          objVendor."Country/Region Code":=tCountryofOrigin;
          objVendor."Location Code":=tPhysicalLocation;
          objVendor.City:=tPostaCity;
          objVendor.Street:=tstreetorRoad;
          objVendor.Address:=tPoBox;
          objVendor."Address 2":=tPhysicalLocation;
        IF objVendor.MODIFY(TRUE) THEN BEGIN
            insertstatus:='success*Your information submitted successfully!';
          END ELSE BEGIN
            insertstatus:='danger*System Unknown Error Occured!';
          END
        END
        END
        ELSE BEGIN
        insertstatus:='danger*Vendor does not exist!';
        END
    end;

    procedure fnSupplierBusinessProfileRegistration(vendor: Text; tNominalCap: Decimal; tDealerType: Integer; tMaxBizValue: Decimal; tNatureofBz: Text; tIndustryGroup: Code[100]; tOtherGroups: Code[100]) insertstatus: Text
    begin
        objVendor.RESET;
        objVendor.SETRANGE("No.", vendor);
        IF objVendor.FINDSET THEN BEGIN
        objVendor.SETRANGE("Registrn Submitted onPortal", TRUE);
        IF objVendor.FINDSET THEN BEGIN
          insertstatus:='danger*You have already submitted your application, consider editing it!';
        END
        ELSE BEGIN
          objVendor."Nominal Capital LCY":=tNominalCap;
          objVendor."Max Value of Business":=tMaxBizValue;
          objVendor."Nature of Business":=tNatureofBz;
          objVendor."Industry Group":=tIndustryGroup;
        IF objVendor.MODIFY(TRUE) THEN BEGIN
            insertstatus:='success*Your information submitted successfully!';
          END ELSE BEGIN
            insertstatus:='danger*System Unknown Error Occured!';
          END
        END
        END
        ELSE BEGIN
        insertstatus:='danger*Vendor does not exist!';
        END
    end;

    procedure fnSupplierGeneralDetailsRegistration(ownershipType: Option; vendortype: Option; businesstype: Text; certificatenumber: Code[60]; dateofIncorporation: Date; dateofoperation: Date; languageCode: Code[90]; vendorNo: Code[90]; CountyCode: Code[50]; PrequalificationCategory: Code[250]; tpostcode: Text; tCountryofOrigin: Code[100]; tPoBox: Code[100]; tPhysicalLocation: Text; tPostaCity: Code[100]; tstreetorRoad: Code[100]) insertstatus: Text
    begin
        objVendor.RESET;
        objVendor.SETRANGE("No.", vendorNo);
        IF objVendor.FINDSET THEN BEGIN
          objVendor."Ownership Type":=ownershipType;
          objVendor."Vendor Type":=vendortype;;
          objVendor."Business Type":=businesstype;
          objVendor."Registration/Incorporation No.":=certificatenumber;
          objVendor."Reg/Incorporation Date":=dateofIncorporation;
          objVendor."Operations Start Date":=dateofoperation;
          objVendor."Language Code":=languageCode;
          objVendor.County:=CountyCode;
          objVendor."Post Code":=tpostcode;
          objVendor.VALIDATE("Post Code");
          objVendor."Country/Region Code":=tCountryofOrigin;
          objVendor."Location Code":=tPhysicalLocation;
          objVendor.City:=tPostaCity;
          objVendor.Street:=tstreetorRoad;
          objVendor.Address:=tPoBox;
          objVendor."Address 2":=tPhysicalLocation;
        IF objVendor.MODIFY() THEN BEGIN
            insertstatus:='success*Your information submitted successfully!';
          END ELSE BEGIN
            insertstatus:='danger*System Unknown Error Occured!';
          END
        END ELSE BEGIN
        insertstatus:='danger*Your Supplier Account Could not be found';
         END;
    end;

    [NonDebuggable]
    procedure fnInsertBank(vendorNo: Code[20]; bankCode: Code[20]; bankName: Code[100]; currencyCode: Code[20]; bankAccountNo: Code[20]) bankinserted: Text
    begin
        objVendorBank.RESET;
        objVendorBank.SETRANGE("Vendor No.",vendorNo);
        objVendorBank.SETRANGE(Code, bankCode);
        IF objVendorBank.FINDSET THEN BEGIN
          objVendorBank.Code:=bankCode;
          objVendorBank.Name:=bankName;
          objVendorBank."Bank Account No.":=bankAccountNo;

          IF objVendorBank.MODIFY() THEN BEGIN
            bankinserted:='success*You bank account details edited successfully!'
            END ELSE BEGIN
              bankinserted:='danger*Unknown Error editing!'
            END
        END
        ELSE BEGIN
          objVendorBank.INIT;
          objVendorBank."Vendor No.":=vendorNo;
          objVendorBank.Code:=bankCode;
          objVendorBank.Name:=bankName;
          objVendorBank."Bank Account No.":=bankAccountNo;
          IF objVendorBank.INSERT() THEN BEGIN
            bankinserted:='success*You bank Account details saved successfully!'
            END ELSE BEGIN
              bankinserted:='danger*Unknown Error occured!'
            END
        END
    end;

    [NonDebuggable]
    procedure fnInsertBankDetails(vendorNo: Code[30]; bankCode: Code[30]; bankName: Code[100]; currencyCode: Code[30]; bankAccountNo: Code[30]; bankbranchno: Code[30]; phonenumber: Text; country: Code[30]; postcode: Code[50]) bankinserted: Text
    begin
        objVendorBank.RESET;
        objVendorBank.SETRANGE("Vendor No.",vendorNo);
        objVendorBank.SETRANGE(Code, bankCode);
        IF objVendorBank.FINDSET THEN BEGIN
          objVendorBank.Code:=bankCode;
          objVendorBank.Name:=bankName;
          objVendorBank."Bank Account No.":=bankAccountNo;
           objVendorBank."Currency Code":=currencyCode;
           objVendorBank."Phone No.":=phonenumber;
           objVendorBank."Bank Branch No.":=bankbranchno;
           objVendorBank."Post Code":=postcode;
          IF objVendorBank.MODIFY(TRUE) THEN BEGIN
            bankinserted:='success*You bank account details edited successfully!'
            END ELSE BEGIN
              bankinserted:='danger*Unknown Error editing!'
            END
        END
        ELSE BEGIN
          objVendorBank.INIT;
          objVendorBank."Vendor No.":=vendorNo;
          objVendorBank.Code:=bankCode;
          objVendorBank.Name:=bankName;
          objVendorBank."Bank Account No.":=bankAccountNo;
          objVendorBank."Currency Code":=currencyCode;
          objVendorBank."Phone No.":=phonenumber;
          objVendorBank."Bank Branch No.":=bankbranchno;
          objVendorBank."Post Code":=postcode;
          IF objVendorBank.INSERT(TRUE) THEN BEGIN
            bankinserted:='success*You bank Account details saved successfully!'
            END ELSE BEGIN
              bankinserted:='danger*Unknown Error occured!'
            END
        END
    end;

    [NonDebuggable]
    procedure fnDeleteBank(vendorNo: Code[20]; bankCode: Code[20]) status: Text
    var
        VendorBankAccount: Record "Vendor Bank Account";
    begin
        VendorBankAccount.RESET;
        VendorBankAccount.SETRANGE("Vendor No.",vendorNo);
        VendorBankAccount.SETRANGE(Code, bankCode);
        IF objVendorBank.FINDSET THEN BEGIN
            IF objVendorBank.DELETE(TRUE) THEN BEGIN
              status:='success*You bank Account details have been successfully deleted!'
              END ELSE BEGIN
              status:='danger*You bank Account details could not be deleted!'
              END
          END;
    end;

    procedure fnInsertDirector(vendorNo: Code[20]; phoneNo: Code[20]; ownershippercentage: Decimal; country: Code[20]; email: Text; address: Code[20]; directorFullname: Text[100]; idNumber: Code[30]; citizenType: Option) dirinserted: Text
    begin
        objDirectors.RESET;
        objDirectors.SETRANGE("Vendor No.", vendorNo);
        objDirectors.SETRANGE("Nationality ID", idNumber);

        IF objDirectors.FINDSET THEN BEGIN
          //modify
            objDirectors.Name:=directorFullname;
            objDirectors."Phone No.":=phoneNo;
            objDirectors."E-Mail":=email;
            objDirectors."Entity Ownership %":=ownershippercentage;
            objDirectors."Country/Region Code":=country;
            objDirectors.Address:=address;
            objDirectors."Citizenship Type":=citizenType;
            IF objDirectors.MODIFY THEN BEGIN
              dirinserted:='success*Director edited successfully!';
              END
            ELSE BEGIN
            dirinserted:='danger*Unknown error while editing!';
            END
          END ELSE BEGIN
            //insert
            objDirectors.INIT;
            objDirectors."Vendor No.":=vendorNo;
            objDirectors.Name:=directorFullname;
            objDirectors."Phone No.":=phoneNo;
            objDirectors."E-Mail":=email;
            objDirectors."Nationality ID":=idNumber;
            objDirectors."Entity Ownership %":=ownershippercentage;
            objDirectors."Country/Region Code":=country;
            objDirectors.Address:=address;
            objDirectors."Citizenship Type":=citizenType;
            IF objDirectors.INSERT THEN BEGIN
              dirinserted:='success*Director added successfully!';
              END
            ELSE BEGIN
            dirinserted:='danger*Unknown error while adding!';
            END
        END
    end;

    procedure fnInsertDirectorDetails(vendorNo: Code[20]; directorname: Code[20]; idnumber: Code[20]; citizenship: Integer; ownershippercent: Decimal; phonenumber: Text[100]; address: Code[30]; email: Text) dirinserted: Text
    begin
        objDirectors.RESET;
        objDirectors.SETRANGE("Vendor No.", vendorNo);
        objDirectors.SETRANGE("Nationality ID", idnumber);
        IF objDirectors.FINDSET THEN BEGIN
          //modify
            objDirectors.Name:=directorname;
            objDirectors."Phone No.":=phonenumber;
            objDirectors."E-Mail":=email;
            objDirectors."Entity Ownership %":=ownershippercent;
            //objDirectors."Country/Region Code":=country;
            objDirectors.Address:=address;
            objDirectors."Citizenship Type":=citizenship;
            IF objDirectors.MODIFY(TRUE) THEN BEGIN
              dirinserted:='success*Director edited successfully!';
              END
            ELSE BEGIN
            dirinserted:='danger*Unknown error while editing!';
            END
          END ELSE BEGIN
            //insert
            objDirectors.INIT;
            objDirectors."Vendor No.":=vendorNo;
            objDirectors.Name:=directorname;
            objDirectors."Phone No.":=phonenumber;
            objDirectors."E-Mail":=email;
            objDirectors."Nationality ID":=idnumber;
            objDirectors."Entity Ownership %":=ownershippercent;
            //objDirectors."Country/Region Code":=country;
            objDirectors.Address:=address;
            objDirectors."Citizenship Type":=citizenship;
            IF objDirectors.INSERT(TRUE) THEN BEGIN
              dirinserted:='success*Director added successfully!';
              END
            ELSE BEGIN
            dirinserted:='danger*Unknown error while adding!';
            END
        END
    end;

    [NonDebuggable]
    procedure fnDeleteShareholder(vendorNo: Code[20]; shareholdercode: Integer) status: Text
    var
        VendorBusinessOwner: Record "Vendor Business Owner";
    begin

        VendorBusinessOwner.RESET;
        VendorBusinessOwner.SETRANGE("Vendor No.",vendorNo);
        VendorBusinessOwner.SETRANGE("Entry No.", shareholdercode);
        IF VendorBusinessOwner.FINDSET THEN BEGIN
            IF VendorBusinessOwner.DELETE(TRUE) THEN BEGIN
              status:='success*You Shareholder details have been successfully deleted!'
              END ELSE BEGIN
              status:='danger*You Shareholder details could not be deleted!.Kindly Try Again Later'
              END
          END;
    end;

    procedure fnInsertBidResponseSecurityDetails(vendorNo: Code[50]; bidnumber: Code[50]; ifsnumber: Code[50]; formofbidesecurity: Code[50]; issuertype: Integer; securitytype: Integer; gaurantorname: Code[50]; issueroffices: Text; description: Text; securityamount: Decimal; bidsecurityeffectivedate: Date; bidsecurityexpirydate: Date) dirinserted: Text
    begin
        objTenderSecurity.INIT;
        objTenderSecurity."Vendor No.":=vendorNo;
        objTenderSecurity."No.":=bidnumber;
        objTenderSecurity."IFS No":=ifsnumber;
         objTenderSecurity."Form of Security":=ifsnumber;
        objTenderSecurity."Security Amount (LCY)":=securityamount;
        objTenderSecurity."Issuer Institution Type":=issuertype;
        objTenderSecurity."Issuer Registered Offices":=issueroffices;
        objTenderSecurity."Issuer/Guarantor Name":=gaurantorname;
        objTenderSecurity."Bid Security Effective Date":=bidsecurityeffectivedate;
         objTenderSecurity."Bid Security Validity Expiry":=bidsecurityexpirydate;
         objTenderSecurity.Description:=description;
        IF objTenderSecurity.INSERT THEN BEGIN
          dirinserted:='success*Director added successfully!';
          END
        ELSE BEGIN
        dirinserted:='danger*Unknown error while adding!';
        END;
    end;

    procedure fnInsertLitigationH(vendorNo: Code[15]; disputeDescription: Text; categoryofDispute: Option; year: Code[10]; theotherDisputeparty: Text; disputeAmount: Decimal; awardType: Option) insertstatus: Text
    begin
        objLitigHistory.INIT;
        objLitigHistory."Vendor No.":=vendorNo;
        objLitigHistory."Dispute Matter":=disputeDescription;
        objLitigHistory."Category of Matter":=categoryofDispute;
        objLitigHistory.Year:=year;
        objLitigHistory."Other Dispute Party":=theotherDisputeparty;
        objLitigHistory."Dispute Amount LCY":=disputeAmount;
        objLitigHistory."Award Type":=awardType;
        IF objLitigHistory.INSERT THEN BEGIN
          insertstatus:='success*Your litigation history entry saved successfully!';
         END
         ELSE BEGIN
          insertstatus:='danger*Unknown Error occured while saving!';
        END
    end;

    procedure fnInsertLitigationHistoryDetails(vendorNo: Code[15]; disputeDescription: Text; categoryofDispute: Option; year: Code[10]; theotherDisputeparty: Text; disputeAmount: Decimal; awardType: Option) insertstatus: Text
    begin
        objLitigHistory.INIT;
        objLitigHistory."Vendor No.":=vendorNo;
        objLitigHistory."Dispute Matter":=disputeDescription;
        objLitigHistory."Category of Matter":=categoryofDispute;
        objLitigHistory.Year:=year;
        objLitigHistory."Other Dispute Party":=theotherDisputeparty;
        objLitigHistory."Dispute Amount LCY":=disputeAmount;
        objLitigHistory."Award Type":=awardType;
        IF objLitigHistory.INSERT THEN BEGIN
          insertstatus:='success*Your litigation history entry saved successfully!';
         END
         ELSE BEGIN
          insertstatus:='danger*Unknown Error occured while saving!';
        END
    end;

    [NonDebuggable]
    procedure fnDeleteLitigationHistoryDetails(vendorNo: Code[20]; litigationCode: Integer) status: Text
    var
        VendorLitigationHistory: Record "Vendor Litigation History";
    begin
        VendorLitigationHistory.RESET;
        VendorLitigationHistory.SETRANGE("Vendor No.",vendorNo);
        VendorLitigationHistory.SETRANGE("Entry No.", litigationCode);
        IF VendorLitigationHistory.FINDSET THEN BEGIN
            IF VendorLitigationHistory.DELETE(TRUE) THEN BEGIN
              status:='success*Your Litigation History details have been successfully deleted!'
              END ELSE BEGIN
              status:='danger*Your Litigation History details could not be deleted!'
              END
          END;
    end;

    procedure fnInsertSpecialGrp(vendoNo: Code[10]; specialGrpcatg: Code[20]; certficateNo: Code[20]; certeffectiveDate: Date; certXpiryDate: Date; prodservCategory: Text) inserstatus: Text
    begin
        objVendorSpecGentry.RESET;
        objVendorSpecGentry.SETRANGE("Vendor No", vendoNo);
        objVendorSpecGentry.SETRANGE("Certifcate No", certficateNo);
        IF objVendorSpecGentry.FINDSET THEN BEGIN
          inserstatus:='danger*You have already submitted this Certificate';
        END ELSE BEGIN
            objVendorSpecGentry.INIT;
            objVendorSpecGentry."Vendor No":=vendoNo;
             objVendorSpecGentry."Certifcate No":=certficateNo;
            objVendorSpecGentry."Vendor Category":=specialGrpcatg;
            objVendorSpecGentry."Products/Service Category":=certficateNo;
            objVendorSpecGentry."Effective Date":=certeffectiveDate;
            objVendorSpecGentry."Certificate Expiry Date":=certXpiryDate;
            objVendorSpecGentry."Products/Service Category":=prodservCategory;
            IF objVendorSpecGentry.INSERT THEN BEGIN
              inserstatus:='success*Your Special Group entry saved successfully!';
            END ELSE BEGIN
              inserstatus:='danger*Unknown error occured, could not save!';
            END
        END
    end;

    procedure fnInsertPurchaseLinesDetails(vendorNo: Code[10]; bidresponseNumber: Code[50]; itemlinenumber: Integer; itemnumber: Code[10]; costexlvat: Decimal; costinclvat: Decimal) insertstatus: Text
    begin
        objPurhcaseLinesDetails.SETRANGE("Buy-from Vendor No.",vendorNo);
        objPurhcaseLinesDetails.SETRANGE("Document No.",bidresponseNumber);
        objPurhcaseLinesDetails.SETRANGE("Line No.",itemlinenumber);
        IF objPurhcaseLinesDetails.FINDSET THEN BEGIN
        objPurhcaseLinesDetails."Amount Including VAT":=costinclvat;
        objPurhcaseLinesDetails."Direct Unit Cost Inc. VAT":=costinclvat;
        objPurhcaseLinesDetails."Direct Unit Cost":=costexlvat;
        objPurhcaseLinesDetails.Amount:=costexlvat;
        IF objPurhcaseLinesDetails.MODIFY(TRUE) THEN BEGIN
          insertstatus:='success*Your past experience entry saved successfully!';
        END ELSE BEGIN
          insertstatus:='danger*Unknown error occured!';
        END;
        END;
    end;

    procedure fnInsertPastXep(vendorNo: Code[10]; clientName: Code[50]; address: Code[30]; assignmentProject: Text; projectScope: Text; projectStartDate: Date; projectEndDate: Date; projectValue: Decimal) insertstatus: Text
    begin
        objPastXp.INIT;
        objPastXp."Vendor No.":=vendorNo;
        objPastXp."Client Name":=clientName;
        objPastXp.Address:=address;
        objPastXp."Assignment Name":=assignmentProject;
        objPastXp."Project Scope Summary":=projectScope;
        objPastXp."Assignment Start Date":=projectStartDate;
        objPastXp."Assignment End Date":=projectEndDate;
        objPastXp."Assignment Value LCY":=projectValue;

        IF objPastXp.INSERT THEN BEGIN
          insertstatus:='success*Your past experience entry saved successfully!';
        END ELSE BEGIN
          insertstatus:='danger*Unknown error occured!';
        END
    end;

    procedure fnInsertPastExperienceDetails(vendorNo: Code[10]; clientName: Code[50]; address: Code[30]; assignmentProject: Text; projectScope: Text; projectStartDate: Date; projectEndDate: Date; projectValue: Decimal) insertstatus: Text
    begin
        objPastXp.INIT;
        objPastXp."Vendor No.":=vendorNo;
        objPastXp."Client Name":=clientName;
        objPastXp.Address:=address;
        objPastXp."Assignment Name":=assignmentProject;
        objPastXp."Project Scope Summary":=projectScope;
        objPastXp."Assignment Start Date":=projectStartDate;
        objPastXp."Assignment End Date":=projectEndDate;
        objPastXp."Assignment Value LCY":=projectValue;
        IF objPastXp.INSERT THEN BEGIN
          insertstatus:='success*Your past experience entry saved successfully!';
        END ELSE BEGIN
          insertstatus:='danger*Unknown error occured!';
        END
    end;

    [NonDebuggable]
    procedure fnDeletePastExperienceDetails(vendorNo: Code[20]; experienceCode: Integer) status: Text
    var
        VendorPastExperience: Record "Vendor Past Experience";
    begin
        VendorPastExperience.RESET;
        VendorPastExperience.SETRANGE("Vendor No.",vendorNo);
        VendorPastExperience.SETRANGE("Entry No.", experienceCode);
        IF VendorPastExperience.FINDSET THEN BEGIN
            IF VendorPastExperience.DELETE(TRUE) THEN BEGIN
              status:='success*Your Past Experience details have been successfully deleted!'
              END ELSE BEGIN
              status:='danger*Your Past Experience details could not be deleted!'
              END
          END;
    end;

    [NonDebuggable]
    procedure fnDeleteStaffExperience(vendorNo: Code[20]; staffCode: Code[50]) status: Text
    var
        VendorProfessionalStaff: Record "Vendor Professional Staff";
    begin

        VendorProfessionalStaff.RESET;
        VendorProfessionalStaff.SETRANGE("Vendor No.",vendorNo);
        VendorProfessionalStaff.SETRANGE("Staff Number", staffCode);
        IF VendorProfessionalStaff.FINDSET THEN BEGIN
            IF VendorProfessionalStaff.DELETE(TRUE) THEN BEGIN
              status:='success*Your Past Experience details have been successfully deleted!'
              END ELSE BEGIN
              status:='danger*Your Past Experience details could not be deleted!'
              END
          END;
    end;

    procedure fnInsertBalanceSheet(yearCode: Code[10]; totalCurrentAssets: Decimal; totalFixedAssets: Decimal; totalCurrentLiability: Decimal; totalLongtermliabilty: Decimal; totalOwnersequity: Decimal; vendorNo: Code[20]) inserstatus: Text
    begin
        objBalanceSheet.RESET;
        objBalanceSheet.SETRANGE("Vendor No.", vendorNo);
        objBalanceSheet.SETRANGE("Audit Year Code Reference", yearCode);
        IF objBalanceSheet.FINDSET THEN BEGIN
            objBalanceSheet.RESET;
            objBalanceSheet."Vendor No.":=vendorNo;
            objBalanceSheet."Audit Year Code Reference":=yearCode;
            objBalanceSheet."Current Assets (LCY)":=totalCurrentAssets;
            objBalanceSheet."Fixed Assets (LCY)":=totalFixedAssets;
            objBalanceSheet."Current Liabilities (LCY)":=totalCurrentLiability;
            objBalanceSheet."Long-term Liabilities (LCY)":=totalLongtermliabilty;
            objBalanceSheet."Owners Equity (LCY)":=totalOwnersequity;
            IF objBalanceSheet.MODIFY(TRUE) THEN BEGIN
             inserstatus:='success*You have submitted this entry successfully!';
            END;
            END ELSE BEGIN
            objBalanceSheet.INIT;
            objBalanceSheet."Vendor No.":=vendorNo;
            objBalanceSheet."Audit Year Code Reference":=yearCode;
            objBalanceSheet."Current Assets (LCY)":=totalCurrentAssets;
            objBalanceSheet."Fixed Assets (LCY)":=totalFixedAssets;
            objBalanceSheet."Current Liabilities (LCY)":=totalCurrentLiability;
            objBalanceSheet."Long-term Liabilities (LCY)":=totalLongtermliabilty;
            objBalanceSheet."Owners Equity (LCY)":=totalOwnersequity;
            IF objBalanceSheet.INSERT(TRUE) THEN BEGIN
                inserstatus:='success*You have submitted this entry successfully!';
              END ELSE BEGIN
                  inserstatus:='danger*Unknown Error Occured!';
             END
        END
    end;

    procedure fnBidResponseInsertBalanceSheet(bidresponseNumber: Code[50]; yearCode: Code[10]; totalCurrentAssets: Decimal; totalFixedAssets: Decimal; totalCurrentLiability: Decimal; totalLongtermliabilty: Decimal; totalOwnersequity: Decimal; vendorNo: Code[20]) inserstatus: Text
    begin
        objBidResponseBalanceSheet.RESET;
        objBidResponseBalanceSheet.SETRANGE("Vendor No.", vendorNo);
        objBidResponseBalanceSheet.SETRANGE("Audit Year Code Reference", yearCode);
        objBidResponseBalanceSheet.SETRANGE("No.",bidresponseNumber);
        IF objBidResponseBalanceSheet.FINDSET THEN BEGIN
            objBidResponseBalanceSheet.RESET;
            objBidResponseBalanceSheet."No.":=bidresponseNumber;
            objBidResponseBalanceSheet."Vendor No.":=vendorNo;
            objBidResponseBalanceSheet."Audit Year Code Reference":=yearCode;
            objBidResponseBalanceSheet."Current Assets (LCY)":=totalCurrentAssets;
            objBidResponseBalanceSheet."Fixed Assets (LCY)":=totalFixedAssets;
            objBidResponseBalanceSheet."Current Liabilities (LCY)":=totalCurrentLiability;
            objBidResponseBalanceSheet."Long-term Liabilities (LCY)":=totalLongtermliabilty;
            objBidResponseBalanceSheet."Owners Equity (LCY)":=totalOwnersequity;
            IF objBidResponseBalanceSheet.MODIFY(TRUE) THEN BEGIN
                inserstatus:='success*You have submitted this entry successfully!';
          END;
          END ELSE BEGIN
            objBidResponseBalanceSheet.INIT;
            objBidResponseBalanceSheet."No.":=bidresponseNumber;
            objBidResponseBalanceSheet."Vendor No.":=vendorNo;
            objBidResponseBalanceSheet."Audit Year Code Reference":=yearCode;
            objBidResponseBalanceSheet."Current Assets (LCY)":=totalCurrentAssets;
            objBidResponseBalanceSheet."Fixed Assets (LCY)":=totalFixedAssets;
            objBidResponseBalanceSheet."Current Liabilities (LCY)":=totalCurrentLiability;
            objBidResponseBalanceSheet."Long-term Liabilities (LCY)":=totalLongtermliabilty;
            objBidResponseBalanceSheet."Owners Equity (LCY)":=totalOwnersequity;
            IF objBidResponseBalanceSheet.INSERT THEN BEGIN
                inserstatus:='success*You have submitted this entry successfully!';
              END ELSE BEGIN
                  inserstatus:='danger*Unknown Error Occured!';
             END
        END
    end;

    [NonDebuggable]
    procedure fnDeleteBalanceSheetDetails(vendorNo: Code[20]; yearcode: Code[20]) status: Text
    var
        VendorBalanceSheet: Record "Vendor Audited Balance Sheet";
    begin

        VendorBalanceSheet.RESET;
        VendorBalanceSheet.SETRANGE("Vendor No.",vendorNo);
        VendorBalanceSheet.SETRANGE("Audit Year Code Reference", yearcode);
        IF VendorBalanceSheet.FINDSET THEN BEGIN
            IF VendorBalanceSheet.DELETE(TRUE) THEN BEGIN
              status:='success*Your Balance Sheet details have been successfully deleted!'
              END ELSE BEGIN
              status:='danger*Your Balance Sheet details could not be deleted!'
              END
          END;
    end;

    procedure fnEditBidResponseInsertBalanceSheet(bidresponseNumber: Code[50]; yearCode: Code[10]; totalCurrentAssets: Decimal; totalFixedAssets: Decimal; totalCurrentLiability: Decimal; totalLongtermliabilty: Decimal; totalOwnersequity: Decimal; vendorNo: Code[20]) inserstatus: Text
    begin
        objBidResponseBalanceSheet.RESET;
        objBidResponseBalanceSheet.SETRANGE("Vendor No.", vendorNo);
        objBidResponseBalanceSheet.SETRANGE("Audit Year Code Reference", yearCode);
        objBidResponseBalanceSheet.SETRANGE("No.",bidresponseNumber);
        IF objBidResponseBalanceSheet.FINDSET THEN BEGIN
            objBidResponseBalanceSheet.RESET;
            objBidResponseBalanceSheet."No.":=bidresponseNumber;
            objBidResponseBalanceSheet."Vendor No.":=vendorNo;
            objBidResponseBalanceSheet."Audit Year Code Reference":=yearCode;
            objBidResponseBalanceSheet."Current Assets (LCY)":=totalCurrentAssets;
            objBidResponseBalanceSheet."Fixed Assets (LCY)":=totalFixedAssets;
            objBidResponseBalanceSheet."Current Liabilities (LCY)":=totalCurrentLiability;
            objBidResponseBalanceSheet."Long-term Liabilities (LCY)":=totalLongtermliabilty;
            objBidResponseBalanceSheet."Owners Equity (LCY)":=totalOwnersequity;
            IF objBidResponseBalanceSheet.MODIFY(TRUE) THEN BEGIN
                inserstatus:='success*You have submitted this entry successfully!';
              END ELSE BEGIN
                  inserstatus:='danger*Unknown Error Occured!';
             END
        END
    end;

    procedure fnInsertIncomestatement(yearCode: Code[10]; totalRevenue: Decimal; totaCostofsoldgoods: Decimal; totaOperatingexpenses: Decimal; othernoneOperevenue: Decimal; interestExpense: Decimal; vendorNo: Code[20]) inserstatus: Text
    begin
        objIncomeStatement.RESET;
        objIncomeStatement.SETRANGE("Vendor No.", vendorNo);
        objIncomeStatement.SETRANGE("Audit Year Code Reference", yearCode);
        IF objIncomeStatement.FINDSET THEN BEGIN
            objIncomeStatement.RESET;
            objIncomeStatement."Vendor No.":=vendorNo;
            objIncomeStatement."Audit Year Code Reference":=yearCode;
            objIncomeStatement."Total Revenue (LCY)":=totalRevenue;
            objIncomeStatement."Total COGS (LCY)":=totaCostofsoldgoods;
            objIncomeStatement."Total Operating Expenses (LCY)":=totaOperatingexpenses;
            objIncomeStatement."Other Non-operating Re/Exp LCY":=othernoneOperevenue;
            objIncomeStatement."Interest Expense (LCY)":=interestExpense;
            IF objIncomeStatement.MODIFY(TRUE) THEN BEGIN
            inserstatus:='success*You have submitted this entry successfully!';
          END;
          END ELSE BEGIN
            objIncomeStatement.INIT;
            objIncomeStatement."Vendor No.":=vendorNo;
            objIncomeStatement."Audit Year Code Reference":=yearCode;
            objIncomeStatement."Total Revenue (LCY)":=totalRevenue;
            objIncomeStatement."Total COGS (LCY)":=totaCostofsoldgoods;
            objIncomeStatement."Total Operating Expenses (LCY)":=totaOperatingexpenses;
            objIncomeStatement."Other Non-operating Re/Exp LCY":=othernoneOperevenue;
            objIncomeStatement."Interest Expense (LCY)":=interestExpense;
            IF objIncomeStatement.INSERT(TRUE) THEN BEGIN
            inserstatus:='success*You have submitted this entry successfully!';
              END ELSE BEGIN
           inserstatus:='danger*Unknown Error Occured!';
             END
        END
    end;

    [NonDebuggable]
    procedure fnDeleteIncomeStatementDetails(vendorNo: Code[20]; yearcode: Code[20]) status: Text
    var
        VendorIncomeStatement: Record "Vendor Audited Income Statemen";
    begin

        VendorIncomeStatement.RESET;
        VendorIncomeStatement.SETRANGE("Vendor No.",vendorNo);
        VendorIncomeStatement.SETRANGE("Audit Year Code Reference", yearcode);
        IF VendorIncomeStatement.FINDSET THEN BEGIN
            IF VendorIncomeStatement.DELETE(TRUE) THEN BEGIN
              status:='success*Your Income Statement details have been successfully deleted!'
              END ELSE BEGIN
              status:='danger*Your Income Statement details could not be deleted!'
              END
          END;
    end;

    procedure fnEditInsertIncomestatementDetails(bidresponsenumber: Code[20]; yearCode: Code[10]; totalRevenue: Decimal; totaCostofsoldgoods: Decimal; totaOperatingexpenses: Decimal; othernoneOperevenue: Decimal; interestExpense: Decimal; vendorNo: Code[20]) inserstatus: Text
    begin
        objBidResponseIncomeStatement.RESET;
        objBidResponseIncomeStatement.SETRANGE("Vendor No.", vendorNo);
        objBidResponseIncomeStatement.SETRANGE("Audit Year Code Reference", yearCode);
        objBidResponseIncomeStatement.SETRANGE("No.",bidresponsenumber);
        IF objBidResponseIncomeStatement.FINDSET THEN BEGIN
            objBidResponseIncomeStatement."Vendor No.":=vendorNo;
            objBidResponseIncomeStatement."Audit Year Code Reference":=yearCode;
            objBidResponseIncomeStatement."Total Revenue (LCY)":=totalRevenue;
            objBidResponseIncomeStatement."Total COGS (LCY)":=totaCostofsoldgoods;
            objBidResponseIncomeStatement."Total Operating Expenses (LCY)":=totaOperatingexpenses;
            objBidResponseIncomeStatement."Other Non-operating Re/Exp LCY":=othernoneOperevenue;
            IF objBidResponseIncomeStatement.MODIFY(TRUE) THEN BEGIN
                inserstatus:='success*You have submitted this entry successfully!';
              END ELSE BEGIN
                  inserstatus:='danger*Unknown Error Occured!';
             END;
             END;
    end;

    procedure fnBidResponseInsertIncomestatement(bidresponseNumber: Code[30]; yearCode: Code[10]; totalRevenue: Decimal; totaCostofsoldgoods: Decimal; totaOperatingexpenses: Decimal; othernoneOperevenue: Decimal; interestExpense: Decimal; vendorNo: Code[20]) inserstatus: Text
    begin

        objBidResponseIncomeStatement.RESET;
        objBidResponseIncomeStatement.SETRANGE("Vendor No.", vendorNo);
        objBidResponseIncomeStatement.SETRANGE("Audit Year Code Reference", yearCode);
        objBidResponseIncomeStatement.SETRANGE("No.",bidresponseNumber);
        IF objBidResponseIncomeStatement.FINDSET THEN BEGIN
         objBidResponseIncomeStatement.RESET;
            objBidResponseIncomeStatement."No.":=bidresponseNumber;
            objBidResponseIncomeStatement."Vendor No.":=vendorNo;
            objBidResponseIncomeStatement."Audit Year Code Reference":=yearCode;
            objBidResponseIncomeStatement."Total Revenue (LCY)":=totalRevenue;
            objBidResponseIncomeStatement."Total COGS (LCY)":=totaCostofsoldgoods;
            objBidResponseIncomeStatement."Total Operating Expenses (LCY)":=totaOperatingexpenses;
            objBidResponseIncomeStatement."Other Non-operating Re/Exp LCY":=othernoneOperevenue;
            objBidResponseIncomeStatement."Interest Expense (LCY)":=interestExpense;
            IF objBidResponseIncomeStatement.MODIFY(TRUE) THEN BEGIN
             inserstatus:='success*You have submitted this entry successfully!';
              END;
          END ELSE BEGIN
            objBidResponseIncomeStatement.INIT;
            objBidResponseIncomeStatement."No.":=bidresponseNumber;
            objBidResponseIncomeStatement."Vendor No.":=vendorNo;
            objBidResponseIncomeStatement."Audit Year Code Reference":=yearCode;
            objBidResponseIncomeStatement."Total Revenue (LCY)":=totalRevenue;
            objBidResponseIncomeStatement."Total COGS (LCY)":=totaCostofsoldgoods;
            objBidResponseIncomeStatement."Total Operating Expenses (LCY)":=totaOperatingexpenses;
            objBidResponseIncomeStatement."Other Non-operating Re/Exp LCY":=othernoneOperevenue;
            objBidResponseIncomeStatement."Interest Expense (LCY)":=interestExpense;
            IF objBidResponseIncomeStatement.INSERT(TRUE) THEN BEGIN
                inserstatus:='success*You have submitted this entry successfully!';
              END ELSE BEGIN
              inserstatus:='danger*Unknown Error Occured!';
             END
        END
    end;

    [NonDebuggable]
    procedure fnDeleteBidResponsIncomeStatamentDetails(vendorNo: Code[20]; yearcode: Code[20]; responsenumber: Code[40]) status: Text
    var
        VendoIncomeStatement: Record "Bid Audited Income Statement";
    begin

        VendoIncomeStatement.RESET;
        VendoIncomeStatement.SETRANGE("Vendor No.",vendorNo);
        VendoIncomeStatement.SETRANGE("No.",responsenumber);
        VendoIncomeStatement.SETRANGE("Audit Year Code Reference", yearcode);
        IF VendoIncomeStatement.FINDSET THEN BEGIN
            IF VendoIncomeStatement.DELETE(TRUE) THEN BEGIN
              status:='success*Your Balance Sheet details have been successfully deleted!'
              END ELSE BEGIN
              status:='danger*Your Balance Sheet details could not be deleted!'
              END
          END;
    end;

    [NonDebuggable]
    procedure fnDeleteBidResponsBalanceSheetDetails(vendorNo: Code[20]; yearcode: Code[20]; responsenumber: Code[40]) status: Text
    var
        VendorBalanceSheet: Record "Bid Audited Balance Sheet";
    begin

        VendorBalanceSheet.RESET;
        VendorBalanceSheet.SETRANGE("Vendor No.",vendorNo);
        VendorBalanceSheet.SETRANGE("No.",responsenumber);
        VendorBalanceSheet.SETRANGE("Audit Year Code Reference", yearcode);
        IF VendorBalanceSheet.FINDSET THEN BEGIN
            IF VendorBalanceSheet.DELETE(TRUE) THEN BEGIN
              status:='success*Your Balance Sheet details have been successfully deleted!'
              END ELSE BEGIN
              status:='danger*Your Balance Sheet details could not be deleted!'
              END
          END;
    end;

    [NonDebuggable]
    procedure fnDeleteBidResponsPastExperienceDetails(vendorNo: Code[20]; responsenumber: Code[40]) status: Text
    var
        VendorPastExperience: Record "Bid Past Experience";
    begin

        VendorPastExperience.RESET;
        VendorPastExperience.SETRANGE("Vendor No.",vendorNo);
        VendorPastExperience.SETRANGE("No.",responsenumber);
        IF VendorPastExperience.FINDSET THEN BEGIN
            IF VendorPastExperience.DELETE(TRUE) THEN BEGIN
              status:='success*Your Past Experience details have been successfully deleted!'
              END ELSE BEGIN
              status:='danger*Your Past Experience details could not be deleted!'
              END
          END;
    end;

    [NonDebuggable]
    procedure fnDeleteBidResponTenderSecurity(vendorNo: Code[20]; responsenumber: Code[40]; securityid: Integer) status: Text
    var
        TenderBidSecurity: Record "Bid_Contract Security Register";
    begin

        TenderBidSecurity.RESET;
        TenderBidSecurity.SETRANGE("Vendor No.",vendorNo);
        TenderBidSecurity.SETRANGE("No.",responsenumber);
        TenderBidSecurity.SETRANGE("Security ID",securityid);
        IF TenderBidSecurity.FINDSET THEN BEGIN
            IF TenderBidSecurity.DELETE(TRUE) THEN BEGIN
              status:='success*Your Tender Security details have been successfully deleted!'
              END ELSE BEGIN
              status:='danger*Your Tender Security details could not be deleted!'
              END
          END;
    end;

    procedure fnInsertFiledetails(vendorNo: Code[30]; procDoctype: Code[250]; docdescription: Text; certNo: Code[100]; issuedDate: Date; expiryDate: Date; fileName: Text) insertstatus: Text
    begin
        objFiledUploads.INIT;
        objFiledUploads."Vendor No":=vendorNo;
        objFiledUploads."Procurement Document Type ID":=procDoctype;
        objFiledUploads.Description:=docdescription;
        objFiledUploads."Certificate No.":=certNo;
        objFiledUploads."Date Filed":=TODAY;
        objFiledUploads."Issue Date":=issuedDate;
        objFiledUploads."Expiry Date":=expiryDate;
        objFiledUploads."File Name":=fileName;
        objFiledUploads."Procurement Process":=objFiledUploads."Procurement Process"::Registration;
        IF objFiledUploads.INSERT(TRUE) THEN BEGIN
          insertstatus:='success*Document saved successfully!';
          END
        ELSE BEGIN
           insertstatus:='danger*Error occured!';
        END
    end;

    procedure fnBidResponsePastExperience(bidresponseNumber: Code[30]; clientname: Code[70]; clientaddresss: Text; phonenumber: Text; county: Text; email: Text; projectscope: Text; projectname: Text; contractref: Code[80]; assignmentvalue: Decimal; assignmentstatus: Integer; vendorNo: Code[20]) inserstatus: Text
    begin

        objPastExperience.INIT;
        objPastExperience."No.":=bidresponseNumber;
        objPastExperience."Vendor No.":=vendorNo;
        objPastExperience."Client Name":=clientname;
        objPastExperience.Address:=clientaddresss;
        objPastExperience."Phone No.":=phonenumber;
        objPastExperience.County:=county;
        objPastExperience."E-Mail":=email;
        objPastExperience."Project Scope Summary":=projectscope;
        objPastExperience."Assignment/Project Name":=projectname;
        objPastExperience."Contract Ref No":=contractref;
        objPastExperience."Assignment Value LCY":=assignmentvalue;
         objPastExperience."Assignment Status":=assignmentstatus;
        IF objPastExperience.INSERT THEN BEGIN
            inserstatus:='success*You have submitted this entry successfully!';
          END ELSE BEGIN
              inserstatus:='danger*Unknown Error Occured!';
         END;
    end;

    procedure fnInsertStaffEntry(vendorNo: Code[12]; staffName: Text; profession: Text; designation: Text; phoneNumber: Code[15]; nationality: Code[30]; dateofBirth: Date; email: Text; joiningDate: Date; yearsWithFirm: Decimal; staffNumber: Code[20]) inserstatus: Text
    begin
        objProfstaff.SETRANGE("Vendor No.", vendorNo);
        objProfstaff.SETRANGE("Staff Number", staffNumber);
        IF objProfstaff.FINDSET THEN BEGIN
          objProfstaff.RESET;
          objProfstaff."Vendor No.":=vendorNo;
          objProfstaff."Staff Name":=staffName;
          objProfstaff."Staff Number":=staffNumber;
          objProfstaff.Proffesion:=profession;
          objProfstaff."Current Designation":=designation;
          objProfstaff."Phone No.":=phoneNumber;
          objProfstaff."Country/Region Code":=nationality;
          objProfstaff."Date of Birth":=dateofBirth;
          objProfstaff."E-Mail":=email;
          objProfstaff."Joining Date":=joiningDate;
          objProfstaff."Years With the Firm":=yearsWithFirm;
          IF objProfstaff.MODIFY(TRUE) THEN BEGIN
            inserstatus:='success*Staff entry saved successfully!';
           END;
        END ELSE BEGIN
          objProfstaff.INIT;
          objProfstaff."Vendor No.":=vendorNo;
          objProfstaff."Staff Name":=staffName;
          objProfstaff."Staff Number":=staffNumber;
          objProfstaff.Proffesion:=profession;
          objProfstaff."Current Designation":=designation;
          objProfstaff."Phone No.":=phoneNumber;
          objProfstaff."Country/Region Code":=nationality;
          objProfstaff."Date of Birth":=dateofBirth;
          objProfstaff."E-Mail":=email;
          objProfstaff."Joining Date":=joiningDate;
          objProfstaff."Years With the Firm":=yearsWithFirm;
          IF objProfstaff.INSERT THEN BEGIN
            inserstatus:='success*Staff entry saved successfully!';
           END
          ELSE BEGIN
            inserstatus:='danger*Unknown error occured!'
          END
        END
    end;

    procedure fnInsertStaffQlfEntry(vendorNo: Code[12]; staffNIDorNumber: Code[20]; qualifCategory: Option; qualifcName: Text; institution: Text; startYear: Code[10]; endYear: Code[10]; outstandingAchievement: Text) inserstatus: Text
    begin
        objStaffQualif.INIT;
        objStaffQualif."Vendor No":=vendorNo;
        objStaffQualif."Staff Id":=staffNIDorNumber;
        objStaffQualif."Qualification Category":=qualifCategory;
        objStaffQualif."Qualification Name":=qualifcName;
        objStaffQualif.Institution:=institution;
        objStaffQualif."Start Year":=startYear;
        objStaffQualif."End Year":=endYear;
        objStaffQualif."Outstanding Achievements":=outstandingAchievement;
        IF objStaffQualif.INSERT THEN BEGIN
          inserstatus:='success*Staff qualification saved successfully!';
          END
        ELSE BEGIN
          inserstatus:='danger*Unknown error occured!'
        END
    end;

    procedure fnInsertStaffXPrEntry(vendorNo: Code[12]; staffNIDorNumber: Code[20]; xPrCategory: Option; xPrSummarry: Text; assignmentDescription: Text; startYear: Code[10]; endYear: Code[10]; yrsofXpr: Decimal) inserstatus: Text
    begin
        objStaffXP.INIT;
        objStaffXP."Vendor No":=vendorNo;
        objStaffXP."Staff ID":=staffNIDorNumber;
        objStaffXP."Experience Category":=xPrCategory;
        objStaffXP."Experience Summary":=xPrSummarry;
        objStaffXP."Assignment Description":=assignmentDescription;
        objStaffXP."Start Year":=startYear;
        objStaffXP."End Year":=endYear;
        objStaffXP."Years of Experience":=yrsofXpr;
        IF objStaffXP.INSERT THEN BEGIN
          inserstatus:='success*Staff Experience saved successfully!';
          END
        ELSE BEGIN
          inserstatus:='danger*Unknown error occured!'
        END
    end;

    procedure fnCompleteSupplierReg(vendorNo: Code[20]) insertstatus: Text
    begin
        objVendor.RESET;
        objVendor.SETRANGE("No.", vendorNo);
        IF objVendor.FINDSET THEN BEGIN
          objVendor."Registrn Submitted onPortal":=TRUE;
          IF objVendor.MODIFY() THEN BEGIN
              insertstatus:='success*You have successfully submitted your registration, kindly wait for Kerra to review and communicate to you!';
          END
          ELSE BEGIN
              insertstatus:='danger*Unknown error Occured!';
          END
        END
        ELSE BEGIN

        END
    end;

    procedure fnGetOwnerPercentage(vendorNo: Code[10]) percentage: Text
    var
        accruedpercentage: Decimal;
    begin
        objDirectors.RESET;
        objDirectors.SETRANGE("Vendor No.", vendorNo);
        objDirectors.CALCSUMS("Entity Ownership %");

        accruedpercentage:= objDirectors."Entity Ownership %";
        IF accruedpercentage > 100 THEN BEGIN
          percentage:='danger*Ownership percentage cannot go beyond 100% by '+''+FORMAT(-1*(100-accruedpercentage)) +'%';
          END
        ELSE BEGIN
          percentage:='success*Remaining ownership percentage is '+''+FORMAT((100-accruedpercentage));
        END
    end;

    procedure fnInsertRFIresponseHeader(vendorNo: Code[20]; rfiDocumentNo: Code[12]) insertstatus: Text
    var
        rfiApplNo: Code[12];
    begin
        objRFIResponse.RESET;
        objRFIResponse.SETRANGE("Vendor No.", vendorNo);
        objRFIResponse.SETRANGE("RFI Document No.", rfiDocumentNo);
        objRFIResponse.SETRANGE("Document Type", objRFIResponse."Document Type"::"IFP Response");
         IF objRFIResponse.FINDSET THEN BEGIN
          //edit entry
         insertstatus:= 'danger*'+fnGetLastDocumentNo(vendorNo, rfiDocumentNo);
        END
        ELSE BEGIN
          //fresh insert
          objRFIResponse.INIT;
          objRFIResponse."Document Type":= objRFIResponse."Document Type"::"IFP Response";

          ProcurementSetup.GET;
          IF objRFIResponse."Document Type"=objRFIResponse."Document Type"::"IFP Response" THEN BEGIN
          ProcurementSetup.TESTFIELD("IFP Response Nos");
          if objRFIResponse."Document No." = '' then begin
              objRFIResponse."No. Series" := ProcurementSetup."IFP Response Nos";
              if NoMgt.AreRelated(ProcurementSetup."IFP Response Nos", objRFIResponse."No. Series") then
                  objRFIResponse."No. Series" := objRFIResponse."No. Series";
              objRFIResponse."Document No." := NoMgt.GetNextNo(objRFIResponse."No. Series", 0D);
          end else
              NoMgt.TestManual(ProcurementSetup."IFP Response Nos");
          END;

          objRFIResponse."RFI Document No.":=rfiDocumentNo;
          objRFIResponse."Document Date":=TODAY;
          objRFIResponse."Vendor No.":=vendorNo;
          objRFIResponse."Document Status":=objRFIResponse."Document Status"::Draft;
          objRFIResponse.VALIDATE("Vendor No.");
          IF objRFIResponse.INSERT() THEN
              insertstatus:='success*'+fnGetLastDocumentNo(vendorNo, rfiDocumentNo)
           ELSE
              insertstatus:='danger*Unknown error occured!';
        END
    end;

    procedure fnGetLastDocumentNo(vendorNo: Code[20]; rfiDocumentNo: Code[12]) insertstatus: Text
    var
        rfiApplNo: Code[12];
        EprocurementStatistics: Record "Eprocurement Statistics";
    begin
        objRFIResponse.RESET;
        objRFIResponse.SETRANGE("Vendor No.", vendorNo);
        objRFIResponse.SETRANGE("RFI Document No.", rfiDocumentNo);
        objRFIResponse.SETRANGE("Document Type", objRFIResponse."Document Type"::"IFP Response");
         IF objRFIResponse.FINDLAST THEN BEGIN
           rfiApplNo:= objRFIResponse."Document No.";
           insertstatus:=rfiApplNo;
        END
        ELSE BEGIN
          insertstatus:='danger*not found!';
        END
    end;

    procedure fnInsertRFIResponseLines(documentNo: Code[30]; procurementCategory: Code[30]; rfiDocumentNo: Code[30]; vendorNo: Code[30]) insertstatus: Text
    var
        EprocurementStatistics: Record "Eprocurement Statistics";
    begin
        objIFPResponseLine.RESET;
        objIFPResponseLine.SETRANGE("Procurement Category", procurementCategory);
        objIFPResponseLine.SETRANGE("Document Type",objIFPResponseLine."Document Type"::"IFP Response");
        objIFPResponseLine.SETRANGE("RFI Document No.", rfiDocumentNo);
        //objIFPResponseLine."Document No.":=documentNo;
        objIFPResponseLine.SETRANGE("Document No.",documentNo);
        objIFPResponseLine.SETRANGE("Vendor No.", vendorNo);
        IF objIFPResponseLine.FINDSET THEN BEGIN
          objIFPResponseLine."Document No.":=documentNo;
          objIFPResponseLine."Vendor No.":=vendorNo;
          objIFPResponseLine."RFI Document No.":=rfiDocumentNo;
          IF objIFPResponseLine.MODIFY(TRUE) THEN BEGIN
              EprocurementStatistics.RESET;
              EprocurementStatistics.SETRANGE("Vendor No",vendorNo);
              EprocurementStatistics.SETRANGE("Document No",rfiDocumentNo);
              EprocurementStatistics.SETRANGE("Procurement Process",EprocurementStatistics."Procurement Process"::Prequalification);
              IF EprocurementStatistics.FINDSET THEN BEGIN
                EprocurementStatistics.Step := 'Categories Section';
                EprocurementStatistics."Last Modified Date" := CURRENTDATETIME;
                EprocurementStatistics.MODIFY(TRUE);
              END ELSE BEGIN
                EprocurementStatistics.INIT;
                EprocurementStatistics."Vendor No" := vendorNo;
                EprocurementStatistics.VALIDATE("Vendor No");
                EprocurementStatistics."Document No" := rfiDocumentNo;
                EprocurementStatistics."Procurement Process" := EprocurementStatistics."Procurement Process"::Prequalification;
                EprocurementStatistics.Step := 'Categories Section';
                EprocurementStatistics."Last Modified Date" := CURRENTDATETIME;
                EprocurementStatistics.INSERT(TRUE);
              END;
          insertstatus:='success*Item successfully modified!';
        END;
        END ELSE BEGIN
          objIFPResponseLine.INIT;
          objIFPResponseLine."Document Type":=objIFPResponseLine."Document Type"::"IFP Response";
          objIFPResponseLine."Document No.":=documentNo;
          objIFPResponseLine."RFI Document No.":=rfiDocumentNo;
          objIFPResponseLine."Procurement Category":=procurementCategory;
          objIFPResponseLine.VALIDATE("Procurement Category");
          objIFPResponseLine."Vendor No.":=vendorNo;
          IF objIFPResponseLine.INSERT(TRUE) THEN BEGIN
              EprocurementStatistics.RESET;
              EprocurementStatistics.SETRANGE("Vendor No",vendorNo);
              EprocurementStatistics.SETRANGE("Document No",rfiDocumentNo);
              EprocurementStatistics.SETRANGE("Procurement Process",EprocurementStatistics."Procurement Process"::Prequalification);
              IF EprocurementStatistics.FINDSET THEN BEGIN
                EprocurementStatistics.Step := 'Categories Section';
                EprocurementStatistics."Last Modified Date" := CURRENTDATETIME;
                EprocurementStatistics.MODIFY(TRUE);
              END ELSE BEGIN
                EprocurementStatistics.INIT;
                EprocurementStatistics."Vendor No" := vendorNo;
                EprocurementStatistics.VALIDATE("Vendor No");
                EprocurementStatistics."Document No" := rfiDocumentNo;
                EprocurementStatistics."Procurement Process" := EprocurementStatistics."Procurement Process"::Prequalification;
                EprocurementStatistics.Step := 'Categories Section';
                EprocurementStatistics."Last Modified Date" := CURRENTDATETIME;
                EprocurementStatistics.INSERT(TRUE);
              END;
            insertstatus:='success*Item successfully inserted!'
          END ELSE BEGIN
            insertstatus:='danger*Unknown error while saving!';
          END;
        END;
    end;

    procedure fnInsertRFIResponseLinesDetails(documentNo: Code[30]; procurementCategory: Code[30]; rfiDocumentNo: Code[30]; vendorNo: Code[30]) insertstatus: Text
    begin
        objIFPResponseLine.RESET;
        objIFPResponseLine.SETRANGE("Procurement Category", procurementCategory);
        objIFPResponseLine.SETRANGE("RFI Document No.", rfiDocumentNo);
        objIFPResponseLine.SETRANGE("Vendor No.", vendorNo);

        IF objIFPResponseLine.FINDSET THEN BEGIN
          //just modify
          objIFPResponseLine."Document Type":=objIFPResponseLine."Document Type"::"IFP Response";
          objIFPResponseLine."Document No.":=documentNo;
          IF objIFPResponseLine.MODIFY THEN
          insertstatus:='success*Item successfully modified!'
          ELSE
          insertstatus:='danger*Unknown error while modifying!';
        END ELSE BEGIN
          objIFPResponseLine.INIT;
          objIFPResponseLine."Document Type":=objIFPResponseLine."Document Type"::"IFP Response";
          objIFPResponseLine."Document No.":=documentNo;
          objIFPResponseLine."RFI Document No.":=rfiDocumentNo;
          objIFPResponseLine."Procurement Category":=procurementCategory;
          objIFPResponseLine.VALIDATE("Procurement Category");
          objIFPResponseLine."Vendor No.":=vendorNo;

          IF objIFPResponseLine.INSERT THEN
            insertstatus:='success*Item successfully inserted!'
          ELSE
            insertstatus:='danger*Unknown error while saving!';

        END
    end;

    procedure fnSubmitResponseFinal(vendorNo: Code[20]; rfiDocumentNo: Code[12]; repFullname: Text; repDesignation: Text; rfiApplNo: Code[10]) insertstatus: Text
    begin
        objRFIResponse.RESET;
        objRFIResponse.SETRANGE("Vendor No.", vendorNo);
        objRFIResponse.SETRANGE("RFI Document No.", rfiDocumentNo);
        objRFIResponse.SETRANGE("Document No.", rfiApplNo);
        objRFIResponse.SETRANGE("Document Type", objRFIResponse."Document Type"::"IFP Response");
         IF objRFIResponse.FINDSET THEN BEGIN
            //modify entry
             objRFIResponse."Vendor Representative Name":=repFullname;
             objRFIResponse."Vendor Repr Designation":=repDesignation;
             objRFIResponse."Document Status":=objRFIResponse."Document Status"::Submitted;
            IF objRFIResponse.MODIFY() THEN
                insertstatus:='success*You have successfully submitted your response'
             ELSE
              insertstatus:='danger*Unknown error occured!';
        END
        ELSE BEGIN
          insertstatus:='danger*error occured,call the office!';
        END
    end;

    procedure fnPrequalificationResponseDetails(vendorNo: Code[20]; rfiDocumentNo: Code[12]; repFullname: Text; repDesignation: Text; rfiAppliNo: Code[50]) insertstatus: Text
    var
        EprocurementStatistics: Record "Eprocurement Statistics";
    begin
        objRFIResponse.RESET;
        objRFIResponse.SETRANGE("Vendor No.", vendorNo);
        objRFIResponse.SETRANGE("RFI Document No.", rfiDocumentNo);
        objRFIResponse.SETRANGE("Document No.", rfiAppliNo);
        objRFIResponse.SETRANGE("Document Type", objRFIResponse."Document Type"::"IFP Response");
         IF objRFIResponse.FINDSET THEN BEGIN
             objRFIResponse."Vendor Representative Name":=repFullname;
             objRFIResponse."Vendor Repr Designation":=repDesignation;
             objRFIResponse."Document Status":=objRFIResponse."Document Status"::Submitted;
            IF objRFIResponse.MODIFY() THEN BEGIN
              EprocurementStatistics.RESET;
              EprocurementStatistics.SETRANGE("Vendor No",vendorNo);
              EprocurementStatistics.SETRANGE("Document No",rfiDocumentNo);
              EprocurementStatistics.SETRANGE("Procurement Process",EprocurementStatistics."Procurement Process"::Prequalification);
              IF EprocurementStatistics.FINDSET THEN BEGIN
                EprocurementStatistics.Step := 'General Details Section';
                EprocurementStatistics."Last Modified Date" := CURRENTDATETIME;
                EprocurementStatistics.MODIFY(TRUE);
              END ELSE BEGIN
                EprocurementStatistics.INIT;
                EprocurementStatistics."Vendor No" := vendorNo;
                EprocurementStatistics.VALIDATE("Vendor No");
                EprocurementStatistics."Document No" := rfiDocumentNo;
                EprocurementStatistics."Procurement Process" := EprocurementStatistics."Procurement Process"::Prequalification;
                EprocurementStatistics.Step := 'General Details Section';
                EprocurementStatistics."Last Modified Date" := CURRENTDATETIME;
                EprocurementStatistics.INSERT(TRUE);
              END;
                insertstatus:='success*You have successfully submitted your response';
            END ELSE BEGIN
              insertstatus:='danger*Unknown error occured!';
            END
        END ELSE BEGIN
          insertstatus:='danger*error occured,call the office!';
        END
    end;

    procedure fnInsertFiledetails_Rfi(vendorNo: Code[30]; procDoctype: Code[250]; docdescription: Text; certNo: Code[100]; issuedDate: Date; expiryDate: Date; fileName: Text; documentNo: Code[20]) insertstatus: Text
    begin
        objRFIrespFiledDocument.INIT;
        objRFIrespFiledDocument."Document Type":=objRFIrespFiledDocument."Document Type"::"IFP Response";
        objRFIrespFiledDocument."Vendor No":=vendorNo;
        objRFIrespFiledDocument."Document No":=documentNo;
        objRFIrespFiledDocument."Procurement Document Type ID":=procDoctype;
        objRFIrespFiledDocument."Document Description":=docdescription;
        objRFIrespFiledDocument."Certificate No.":=certNo;
        objRFIrespFiledDocument."Date Filed":=TODAY;
        objRFIrespFiledDocument."Issue Date":=issuedDate;
        objRFIrespFiledDocument."Expiry Date":=expiryDate;
        objRFIrespFiledDocument."File Name":=fileName;
        objRFIrespFiledDocument."Procurement Process":=objRFIrespFiledDocument."Procurement Process"::Prequalification;
        IF objRFIrespFiledDocument.INSERT THEN BEGIN
          insertstatus:='success*Document saved successfully!';
          END
        ELSE BEGIN
           insertstatus:='danger*Error occured!';
        END
    end;

    procedure fnInsertFiledetailsTender(vendorNo: Code[30]; procDoctype: Code[250]; docdescription: Text; certNo: Code[100]; issuedDate: Date; expiryDate: Date; fileName: Text; documentNo: Code[20]; documentlink: Code[250]) insertstatus: Text
    var
        BidFiledDocument: Record "Bid Filed Document";
    begin
        BidFiledDocument.INIT;
        BidFiledDocument."Document Type":=BidFiledDocument."Document Type"::Quote;
        BidFiledDocument."Vendor No":=vendorNo;
        BidFiledDocument."No.":=documentNo;
        BidFiledDocument."Procurement Document Type ID":=procDoctype;
        BidFiledDocument.Description:=docdescription;
        BidFiledDocument."Certificate No.":=certNo;
        BidFiledDocument."Date Filed":=TODAY;
        BidFiledDocument."Issue Date":=issuedDate;
        BidFiledDocument."Expiry Date":=expiryDate;
        BidFiledDocument."File Name":=fileName;
        BidFiledDocument."Procurement Process":=BidFiledDocument."Procurement Process"::"ITT Response";
        BidFiledDocument.DocumentLink:=documentlink;
        IF BidFiledDocument.INSERT THEN BEGIN
              EprocurementStatistics.RESET;
              EprocurementStatistics.SETRANGE("Vendor No",vendorNo);
              EprocurementStatistics.SETRANGE("Document No",documentNo);
              EprocurementStatistics.SETRANGE("Procurement Process",EprocurementStatistics."Procurement Process"::"ITT Response");
              IF EprocurementStatistics.FINDSET THEN BEGIN
                EprocurementStatistics.Step := 'Documents Section';
                EprocurementStatistics."Last Modified Date" := CURRENTDATETIME;
                EprocurementStatistics.MODIFY(TRUE);
              END ELSE BEGIN
                EprocurementStatistics.INIT;
                EprocurementStatistics."Vendor No" := vendorNo;
                EprocurementStatistics.VALIDATE("Vendor No");
                EprocurementStatistics."Document No" := documentNo;
                EprocurementStatistics."Procurement Process" := EprocurementStatistics."Procurement Process"::"ITT Response";
                EprocurementStatistics.Step := 'Documents Section';
                EprocurementStatistics."Last Modified Date" := CURRENTDATETIME;
                EprocurementStatistics.INSERT(TRUE);
              END;
          insertstatus:='success*Document saved successfully!';
          END
        ELSE BEGIN
           insertstatus:='danger*Error occured!';
        END
    end;

    procedure fnInsertFiledetailsTenderFinancial(vendorNo: Code[30]; docdescription: Text; fileName: Text; documentNo: Code[20]; documentlink: Text[250]) insertstatus: Text
    var
        BidFiledDocument: Record "Bid Filed Document";
    begin
        BidFiledDocument.INIT;
        BidFiledDocument."Document Type":=BidFiledDocument."Document Type"::Quote;
        BidFiledDocument."Vendor No":=vendorNo;
        BidFiledDocument."No.":=documentNo;
        BidFiledDocument.Description:=docdescription;
        BidFiledDocument."Date Filed":=TODAY;
        BidFiledDocument."File Name":=fileName;
        BidFiledDocument."Procurement Process":=BidFiledDocument."Procurement Process"::"ITT Response";
        BidFiledDocument.DocumentLink:=documentlink;
        IF BidFiledDocument.INSERT THEN BEGIN
              EprocurementStatistics.RESET;
              EprocurementStatistics.SETRANGE("Vendor No",vendorNo);
              EprocurementStatistics.SETRANGE("Document No",documentNo);
              EprocurementStatistics.SETRANGE("Procurement Process",EprocurementStatistics."Procurement Process"::"ITT Response");
              IF EprocurementStatistics.FINDSET THEN BEGIN
                EprocurementStatistics.Step := '4';
                EprocurementStatistics."Last Modified Date" := CURRENTDATETIME;
                EprocurementStatistics.MODIFY(TRUE);
              END ELSE BEGIN
                EprocurementStatistics.INIT;
                EprocurementStatistics."Vendor No" := vendorNo;
                EprocurementStatistics.VALIDATE("Vendor No");
                EprocurementStatistics."Document No" := documentNo;
                EprocurementStatistics."Procurement Process" := EprocurementStatistics."Procurement Process"::"ITT Response";
                EprocurementStatistics.Step := '4';
                EprocurementStatistics."Last Modified Date" := CURRENTDATETIME;
                EprocurementStatistics.INSERT(TRUE);
              END;
          insertstatus:='success*Document saved successfully!';
          END
        ELSE BEGIN
           insertstatus:='danger*Error occured!';
        END
    end;

    procedure fnSubmisionResponseStatus(rfiDocumentNo: Code[12]) insertstatus: Text
    var
        respStatus: Text;
    begin
        objRFIResponse.RESET;
        objRFIResponse.SETRANGE("Document No.", rfiDocumentNo);
         IF objRFIResponse.FINDSET THEN
            insertstatus:=FORMAT(objRFIResponse."Document Status")
        ELSE
            insertstatus:='danger*notfound!';

    end;

    procedure fnGetEvalCritScores(templateID: Code[20]; evaluationType: Option) totals: Decimal
    begin
        objBidScoreCriteria.RESET;
        objBidScoreCriteria.SETRANGE("Template ID", templateID);
        objBidScoreCriteria.SETRANGE("Evaluation Type", evaluationType);

        IF objBidScoreCriteria.FINDSET THEN BEGIN
          REPEAT
            objBidScoreCriteria.CALCSUMS("Total Weight %");
            totals:= objBidScoreCriteria."Total Weight %";
          UNTIL objBidScoreCriteria.NEXT=0;
        END ELSE BEGIN
          totals:=0;
        END
    end;

    procedure fnrfiResponsetLinks(rfnumber: Code[50]; filename: Text; sharepointlink: Text) status: Text
    var
        RFIResponse: Record "RFI Response";
        RecordLink: Record "Record Link";
        RecordIDNumber: RecordID;
    begin
        // Create Document Link to Sharepoint **********Obadiah Korir****************
        RecordLink.RESET;
        IF RecordLink."Link ID"=0 THEN BEGIN
        RecordLink.URL1:=sharepointlink;
        RecordLink.Description:=filename;
        RecordLink.Type:=RecordLink.Type::Link;
        RecordLink.Company:=COMPANYNAME;
        RecordLink."User ID":=USERID;
        RecordLink.Created:=CREATEDATETIME(TODAY,TIME);
        RFIResponse.RESET;
        RFIResponse."Document No.":=rfnumber;
        IF RFIResponse.FIND('=') THEN
        RecordIDNumber:=RFIResponse.RECORDID;
        RecordLink."Record ID":=RecordIDNumber;
        RecordLink.INSERT(TRUE);
        END
    end;

    procedure fnSupplierRegistrationLinks(vendorNumber: Code[50]; filename: Text; sharepointlink: Text) status: Text
    var
        SupplierRegistration: Record Vendor;
        RecordLink: Record "Record Link";
        RecordIDNumber: RecordID;
    begin
        // Create Document Link to Sharepoint **********Obadiah Korir****************
        RecordLink.RESET;
        IF RecordLink."Link ID"=0 THEN BEGIN
        RecordLink.URL1:=sharepointlink;
        RecordLink.Description:=filename;
        RecordLink.Type:=RecordLink.Type::Link;
        RecordLink.Company:=COMPANYNAME;
        RecordLink."User ID":=USERID;
        RecordLink.Created:=CREATEDATETIME(TODAY,TIME);
        SupplierRegistration.RESET;
        SupplierRegistration."No.":=vendorNumber;
        IF SupplierRegistration.FIND('=') THEN
        RecordIDNumber:=SupplierRegistration.RECORDID;
        RecordLink."Record ID":=RecordIDNumber;
        RecordLink.INSERT(TRUE);
        END
    end;

    procedure fnSubmitTenderResponse(vendornumber: Code[50]; invitationnumber: Code[50]) status: Text
    var
        Purch: Record "Purchase Header";
        Vendor: Record Vendor;
        BidOwner: Record "Bid Business Owner";
        VendBusinessOwner: Record "Vendor Business Owner";
        BidPreferences: Record "Bid Preference & Reservation";
        VendSpecialGroup: Record "Vendor Special Group Entry";
        BidLitigation: Record "Bid Litigation History";
        VendLitigation: Record "Vendor Litigation History";
        BidPastExperience: Record "Bid Past Experience";
        VendPastExperience: Record "Vendor Past Experience";
        BidAuditedBal: Record "Bid Audited Balance Sheet";
        VendAuditedBal: Record "Vendor Audited Balance Sheet";
        BidIncomeStat: Record "Bid Audited Income Statement";
        VendIncomeStat: Record "Vendor Audited Income Statemen";
        BidVendBankAccount: Record "Bid Vendor Bank Account";
        VendBankAccount: Record "Vendor Bank Account";
        BidKeyStaff: Record "Bid Key Staff";
        VendKeyStaff: Record "Vendor Professional Staff";
        BidKeyStaffQual: Record "Bid Key Staff Qualification";
        VendKeyStaffQual: Record "Vendor Staff Qualification";
        BidStaffExperience: Record "Bid Key Staff Experience";
        VendStaffExperience: Record "Vendor Staff Experience";
        IFS: Record "Standard Purchase Code";
        IFSLines: Record "Standard Purchase Line";
        PurchLines: Record "Purchase Line";
        EntryNo: Integer;
        BidEquipmentCompliance: Record "Bid Equipment Specification";
        IFSRequiredEquipment: Record "IFS Required Equipment";
    begin
         Purch.RESET;
         Purch.SETRANGE("Invitation For Supply No",invitationnumber);
         Purch.SETRANGE("Vendor No.",vendornumber);
         Purch.SETRANGE("Document Type",Purch."Document Type"::Quote);
         Purch.SETRANGE("Document Status",Purch."Document Status"::Draft);
        IF NOT Purch.FINDSET THEN BEGIN
        IFS.RESET;
        IFS.SETRANGE(Code,invitationnumber);
        IF IFS.FINDSET THEN BEGIN
         Purch.INIT;
         Purch."Document Type":=Purch."Document Type"::Quote;
         Purch."Invitation For Supply No":=invitationnumber;
         Purch."Pay-to Vendor No.":=vendornumber;
         Purch."Vendor No.":=vendornumber;
         Purch."Buy-from Vendor No.":=vendornumber;
         Purch."Invitation Notice Type":=IFS."Invitation Notice Type";
         Purch."Bid Envelope Type":=IFS."Bid Envelop Type";
         Purch."Tender Description":=IFS."Tender Summary";
         Purch."Responsibility Center":=IFS."Responsibility Center";
         Purch.VALIDATE(Purch."Location Code",IFS."Location Code");
         Purch."Language Code":=IFS."Language Code";
         Purch."Purchaser Code":=IFS."Purchaser Code";
         Purch."Currency Code":=IFS."Currency Code";
         Purch.INSERT(TRUE);
         END;
        IFSLines.RESET;
        IFSLines.SETRANGE("Standard Purchase Code",invitationnumber);
        IF IFSLines.FINDSET THEN BEGIN
         Purch.RESET;
         Purch.SETRANGE("Invitation For Supply No",invitationnumber);
         Purch.SETRANGE("Vendor No.",vendornumber);
         IF Purch.FINDSET THEN BEGIN
            REPEAT
              PurchLines.INIT;
              PurchLines.VALIDATE("Document Type",PurchLines."Document Type"::Quote);
              PurchLines.VALIDATE("Document No.",Purch."No.");
              PurchLines.VALIDATE("Line No.",IFSLines."Line No.");
              //PurchLines.VALIDATE("Buy-from Vendor No.",vendornumber);
              PurchLines.VALIDATE("No.",IFSLines."No.");
              PurchLines.VALIDATE(Type,IFSLines.Type);
              PurchLines.VALIDATE("Item Category",IFSLines."Item Category");
              PurchLines.VALIDATE(Description,IFSLines.Description);
              PurchLines.VALIDATE(Quantity,IFSLines.Quantity);
              PurchLines.VALIDATE("Unit of Measure Code",IFSLines."Unit of Measure Code");
              PurchLines.VALIDATE("Shortcut Dimension 1 Code",IFSLines."Shortcut Dimension 1 Code");
              PurchLines.VALIDATE("Shortcut Dimension 2 Code",IFSLines."Shortcut Dimension 2 Code");
              PurchLines.VALIDATE("Variant Code",IFSLines."Variant Code");
              PurchLines.VALIDATE("Dimension Set ID",IFSLines."Dimension Set ID");
              //MESSAGE('%1',PurchLines."No.");
             // PurchLines.INSERT(TRUE);
                IF PurchLines.INSERT(TRUE) THEN BEGIN
                 // PurchLines.VALIDATE("No.",IFSLines."No.");
                  PurchLines.Quantity:=IFSLines.Quantity;
                  PurchLines.MODIFY;
                  MESSAGE('%1',PurchLines."No.");
               END;
          UNTIL IFSLines.NEXT=0;
          END;
        END;
        Vendor.RESET;
        Vendor.SETRANGE("No.",vendornumber);
        IF Vendor.FINDSET THEN BEGIN
          Purch.RESET;
          //Purch.VALIDATE("Buy-from Vendor No.");
          //Purch.VALIDATE("Pay-to Name");
          //Purch.VALIDATE("Vendor No.");
          //Purch.VALIDATE("Pay-to Vendor No.");
          Purch."Building/House No":=Vendor."Building/House No";
          Purch."Plot No":=Vendor."Plot No";
          Purch.Street:=Vendor.Street;
          Purch."Nature of Business":=Vendor."Nature of Business";
          Purch."Current Trade Licence No":=Vendor."Current Trade Licence No";
          Purch."Trade Licence Expiry Date":=Vendor."Trade Licence Expiry Date";
          Purch."Max Value of Business":=Vendor."Max Value of Business";
          Purch."Preferred Bank Account Code":=Vendor."Preferred Bank Account Code";
          Purch."Business Type":=Vendor."Business Type";
          Purch."Nominal Capital LCY":=Vendor."Nominal Capital LCY";
          Purch."Issued Capital LCY":=Vendor."Issued Capital LCY";
          Purch.MODIFY(TRUE)
          END;
        //a)Owners/Directors
        Purch.RESET;
        Purch.SETRANGE("Invitation For Supply No",invitationnumber);
        Purch.SETRANGE("Vendor No.",vendornumber);
        IF Purch.FINDSET THEN BEGIN
          Purch.VALIDATE("Invitation For Supply No");
          Purch.VALIDATE("Vendor No.");
           BidOwner.RESET;
           BidOwner.SETRANGE(No,Purch."No.");
           IF NOT BidOwner.FINDSET THEN BEGIN
             VendBusinessOwner.RESET;
             VendBusinessOwner.SETRANGE("Vendor No.",Purch."Vendor No.");
             VendBusinessOwner.SETRANGE(Blocked,FALSE);
             IF VendBusinessOwner.FINDSET THEN BEGIN
               REPEAT
                 BidOwner.INIT;
                 BidOwner."Document Type":=Purch."Document Type";
                 BidOwner.No:=Purch."No.";
                 BidOwner."Vendor No.":=Purch."Vendor No.";
                 BidOwner."Entry No.":=VendBusinessOwner."Entry No.";
                 BidOwner.Name:=VendBusinessOwner.Name;
                 BidOwner.Address:=VendBusinessOwner.Address;
                 BidOwner."Post Code":=VendBusinessOwner."Post Code";
                 BidOwner."Address 2":=VendBusinessOwner."Address 2";
                 BidOwner.City:=VendBusinessOwner.City;
                 BidOwner."Phone No.":=VendBusinessOwner."Phone No.";
                 BidOwner."Nationality ID":=VendBusinessOwner."Nationality ID";
                 BidOwner."Citizenship Type":=VendBusinessOwner."Citizenship Type";
                 BidOwner."ID/Passport No.":=VendBusinessOwner."ID/Passport No.";
                 BidOwner."Entity Ownership %":=VendBusinessOwner."Entity Ownership %";
                 BidOwner."Share Types":=VendBusinessOwner."Share Types";
                 BidOwner."No. of Shares":=VendBusinessOwner."No. of Shares";
                 BidOwner."Nominal Value/Share":=VendBusinessOwner."Nominal Value/Share";
                 BidOwner."Total Nominal Value":=VendBusinessOwner."Total Nominal Value";
                 BidOwner."Ownership Effective Date":=VendBusinessOwner."Ownership Effective Date";
                 BidOwner.Blocked:=VendBusinessOwner.Blocked;
                 BidOwner.INSERT(TRUE);
                 UNTIL VendBusinessOwner.NEXT=0;
               END;
              END;
             END;
        //b)Preference and Reservations
        Purch.RESET;
        Purch.SETRANGE("Invitation For Supply No",invitationnumber);
        Purch.SETRANGE("Buy-from Vendor No.",vendornumber);
        IF Purch.FINDSET THEN BEGIN
            BidPreferences.RESET;
            BidPreferences.SETRANGE("Document No.",Purch."No.");
           IF NOT BidPreferences.FINDSET THEN BEGIN
             VendSpecialGroup.RESET;
             VendSpecialGroup.SETRANGE("Vendor No",Purch."Vendor No.");
             VendSpecialGroup.SETRANGE(Blocked,FALSE);
             IF VendSpecialGroup.FINDSET THEN BEGIN
               REPEAT
                 BidPreferences.INIT;
                 BidPreferences."Document Type":=Purch."Document Type";
                 BidPreferences."Document No.":=Purch."No.";
                 BidPreferences."Vendor No.":=Purch."Vendor No.";
                 BidPreferences."AGPO Certificate No":=VendSpecialGroup."Certifcate No";
                 BidPreferences."Registered Special Group":=VendSpecialGroup."Registered Special Group";
                 BidPreferences."Products/Service Category":=VendSpecialGroup."Products/Service Category";
                 BidPreferences."Certificate Effective Date":=VendSpecialGroup."Effective Date";
                 BidPreferences."Certificate Expiry Date":=VendSpecialGroup."Certificate Expiry Date";
                 BidPreferences."Certifying Agency":=VendSpecialGroup."Certifying Agency";
                 BidPreferences.INSERT(TRUE);
                 EntryNo+=1;
                 UNTIL VendSpecialGroup.NEXT=0;
            END;
          END;
        END;
        //c)Litigation History
        Purch.RESET;
        Purch.SETRANGE("Invitation For Supply No",invitationnumber);
        Purch.SETRANGE("Vendor No.",vendornumber);
        IF Purch.FINDSET THEN BEGIN
           BidLitigation.RESET;
           BidLitigation.SETRANGE("No.",Purch."No.");
           IF NOT BidLitigation.FINDSET THEN BEGIN
             VendLitigation.RESET;
             VendLitigation.SETRANGE("Vendor No.",Purch."Vendor No.");
             IF VendLitigation.FINDSET THEN BEGIN
               REPEAT
                 BidLitigation.INIT;
                 BidLitigation."Document Type":=Purch."Document Type";
                 BidLitigation."No.":=Purch."No.";
                 BidLitigation."Vendor No.":=Purch."Vendor No.";
                 BidLitigation."Entry No.":=VendLitigation."Entry No.";
                 BidLitigation."Dispute Matter":=VendLitigation."Dispute Matter";
                 BidLitigation."Other Dispute Party":=VendLitigation."Other Dispute Party";
                 BidLitigation."Dispute Amount LCY":=VendLitigation."Dispute Amount LCY";
                 BidLitigation."Category of Matter":=VendLitigation."Category of Matter";
                 BidLitigation.Year:=VendLitigation.Year;
                 BidLitigation."Award Type":=VendLitigation."Award Type";
                 BidLitigation.INSERT(TRUE);
                 UNTIL VendLitigation.NEXT=0;
                 END;
              END;
              END;
        //d)Past Experience
        /*
        Purch.RESET;
        Purch.SETRANGE("Invitation For Supply No",invitationnumber);
        Purch.SETRANGE("Vendor No.",vendornumber);
        IF Purch.FINDSET THEN BEGIN
            BidPastExperience.RESET;
            BidPastExperience.SETRANGE("No.",Purch."No.");
             IF NOT BidPastExperience.FINDSET THEN BEGIN
               VendPastExperience.RESET;
               VendPastExperience.SETRANGE("Vendor No.",Purch."Vendor No.");
               IF VendPastExperience.FINDSET THEN BEGIN
                 REPEAT
                   BidPastExperience.INIT;
                   BidPastExperience."Document Type":=Purch."Document Type";
                   BidPastExperience."No.":=Purch."No.";
                   BidPastExperience."Vendor No.":=Purch."Vendor No.";
                  //BidPastExperience."Entry No.":=VendPastExperience."Entry No.";
                   BidPastExperience."Client Name":=VendPastExperience."Client Name";
                   BidPastExperience.Address:=VendPastExperience.Address;
                   BidPastExperience."Address 2":=VendPastExperience."Address 2";
                   BidPastExperience."Country/Region Code":=VendPastExperience."Country/Region Code";
                   BidPastExperience."E-Mail":=VendPastExperience."E-Mail";
                   BidPastExperience."Primary Contact Person":=VendPastExperience."Primary Contact Person";
                   BidPastExperience."Primary Contact Designation":=VendPastExperience."Primary Contact Designation";
                   BidPastExperience."Primary Contact Tel":=VendPastExperience."Primary Contact Tel";
                   BidPastExperience."Primary Contact Email":=VendPastExperience."Primary Contact Email";
                   BidPastExperience."Assignment/Project Name":=VendPastExperience."Assignment Name";
                   BidPastExperience."Project Scope Summary":=VendPastExperience."Project Scope Summary";
                   BidPastExperience."Delivery Location":=VendPastExperience."Delivery Location";
                   BidPastExperience."Contract Ref No":=VendPastExperience."Contract Ref No";
                   BidPastExperience."Assignment Start Date":=VendPastExperience."Assignment Start Date";
                   BidPastExperience."Assignment End Date":=VendPastExperience."Assignment End Date";
                   BidPastExperience."Assignment Value LCY":=VendPastExperience."Assignment Value LCY";
                   BidPastExperience."Assignment Status":=VendPastExperience."Assignment Status";
                   BidPastExperience.INSERT(TRUE);
                   UNTIL VendPastExperience.NEXT=0;
                 END;
              END;
            END;
            */
        //e)Audited Balance Sheet-
           Purch.RESET;
           Purch.SETRANGE("Invitation For Supply No",invitationnumber);
           Purch.SETRANGE("Vendor No.",vendornumber);
           IF Purch.FINDSET THEN BEGIN
            BidAuditedBal.RESET;
            BidAuditedBal.SETRANGE("No.",Purch."No.");
             IF NOT BidAuditedBal.FINDSET THEN BEGIN
               VendAuditedBal.RESET;
               VendAuditedBal.SETRANGE("Vendor No.",Purch."Vendor No.");
               IF VendAuditedBal.FINDSET THEN BEGIN
                 REPEAT
                   BidAuditedBal.INIT;
                   BidAuditedBal."Document Type":=Purch."Document Type";
                   BidAuditedBal."No.":=Purch."No.";
                   BidAuditedBal."Vendor No.":=vendornumber;
                   BidAuditedBal."Audit Year Code Reference":=VendAuditedBal."Audit Year Code Reference";
                   BidAuditedBal."Current Assets (LCY)":=VendAuditedBal."Current Assets (LCY)";
                   BidAuditedBal."Fixed Assets (LCY)":=VendAuditedBal."Fixed Assets (LCY)";
                   BidAuditedBal."Total Assets (LCY)":=VendAuditedBal."Total Assets (LCY)";
                   BidAuditedBal."Current Liabilities (LCY)":=VendAuditedBal."Current Liabilities (LCY)";
                   BidAuditedBal."Long-term Liabilities (LCY)":=VendAuditedBal."Long-term Liabilities (LCY)";
                   BidAuditedBal."Total Liabilities (LCY)":=VendAuditedBal."Total Liabilities (LCY)";
                   BidAuditedBal."Owners Equity (LCY)":=VendAuditedBal."Owners Equity (LCY)";
                   BidAuditedBal."Total Liabilities & Equity(LCY":=VendAuditedBal."Total Liabilities & Equity(LCY";
                   BidAuditedBal."Debt Ratio":=VendAuditedBal."Debt Ratio";
                   BidAuditedBal."Current Ratio":=VendAuditedBal."Current Ratio";
                   BidAuditedBal."Working Capital (LCY)":=VendAuditedBal."Working Capital (LCY)";
                   BidAuditedBal."Assets-To-Equity Ratio":=VendAuditedBal."Assets-To-Equity Ratio";
                   BidAuditedBal."Debt-To-Equity Ratio":=VendAuditedBal."Debt-To-Equity Ratio";
                   BidAuditedBal.INSERT(TRUE);
                   UNTIL VendAuditedBal.NEXT=0;

                 END;
              END;
              END;
        //f)Audited Income Statement-
        Purch.RESET;
        Purch.SETRANGE("Invitation For Supply No",invitationnumber);
        Purch.SETRANGE("Vendor No.",vendornumber);
        IF Purch.FINDSET THEN BEGIN
            BidIncomeStat.RESET;
            BidIncomeStat.SETRANGE("No.",Purch."No.");
             IF NOT BidIncomeStat.FINDSET THEN BEGIN
               VendIncomeStat.RESET;
               VendIncomeStat.SETRANGE("Vendor No.",Purch."Vendor No.");
               IF VendIncomeStat.FINDSET THEN BEGIN
                 REPEAT
                   BidIncomeStat.INIT;
                   BidIncomeStat."Document Type":=Purch."Document Type";
                   BidIncomeStat."No.":=Purch."No.";
                   BidIncomeStat."Vendor No.":=vendornumber;
                   BidIncomeStat."Audit Year Code Reference":=VendIncomeStat."Audit Year Code Reference";
                   BidIncomeStat."Total Revenue (LCY)":=VendIncomeStat."Total Revenue (LCY)";
                   BidIncomeStat."Total COGS (LCY)":=VendIncomeStat."Total COGS (LCY)";
                   BidIncomeStat."Gross Margin (LCY)":=VendIncomeStat."Gross Margin (LCY)";
                   BidIncomeStat."Total Operating Expenses (LCY)":=VendIncomeStat."Total Operating Expenses (LCY)";
                   BidIncomeStat."Operating Income/EBIT (LCY)":=VendIncomeStat."Operating Income/EBIT (LCY)";
                   BidIncomeStat."Other Non-operating Re/Exp LCY":=VendIncomeStat."Other Non-operating Re/Exp LCY";
                   BidIncomeStat."Interest Expense (LCY)":=VendIncomeStat."Interest Expense (LCY)";
                   BidIncomeStat."Income Before Taxes (LCY)":=VendIncomeStat."Income Before Taxes (LCY)";
                   BidIncomeStat."Income Tax Expense (LCY)":=VendIncomeStat."Income Tax Expense (LCY)";
                   BidIncomeStat."Net Income from Ops  (LCY)":=VendIncomeStat."Net Income from Ops  (LCY)";
                   BidIncomeStat."Below-the-line Items (LCY)":=VendIncomeStat."Below-the-line Items (LCY)";
                   BidIncomeStat."Net Income":=VendIncomeStat."Net Income";
                   BidIncomeStat.INSERT(TRUE);
                   UNTIL VendIncomeStat.NEXT=0;
                   END;
            END;
            END;
        //g)Vendor Bank Accounts
        Purch.RESET;
        Purch.SETRANGE("Invitation For Supply No",invitationnumber);
        Purch.SETRANGE("Vendor No.",vendornumber);
        IF Purch.FINDSET THEN BEGIN
              BidVendBankAccount.RESET;
              BidVendBankAccount.SETRANGE("No.",Purch."No.");
               IF NOT BidVendBankAccount.FINDSET THEN BEGIN
                 VendBankAccount.RESET;
                 VendBankAccount.SETRANGE("Vendor No.",Purch."Vendor No.");
                 IF VendBankAccount.FINDSET THEN BEGIN
                   REPEAT
                     BidVendBankAccount.INIT;
                     BidVendBankAccount."Document Type":=Purch."Document Type";
                     BidVendBankAccount."No.":=Purch."No.";
                     BidVendBankAccount."Vendor No.":=vendornumber;
                     BidVendBankAccount.Code:=VendBankAccount.Code;
                     BidVendBankAccount.Name:=VendBankAccount.Name;
                     BidVendBankAccount."Available Credit Line Valu":=VendBankAccount."Available Credit Line Valu";
                     BidVendBankAccount."Currency Code":=VendBankAccount."Currency Code";
                     BidVendBankAccount.Address:=VendBankAccount.Address;
                     BidVendBankAccount."Address 2":=VendBankAccount."Address 2";
                     BidVendBankAccount."Post Code":=VendBankAccount."Post Code";
                     BidVendBankAccount.City:=VendBankAccount.City;
                     BidVendBankAccount."Country/Region Code":=VendBankAccount."Country/Region Code";
                     BidVendBankAccount."Phone No.":=VendBankAccount."Phone No.";
                     BidVendBankAccount."Bank Account No.":=VendBankAccount."Bank Account No.";
                     BidVendBankAccount."Bank Branch No.":=VendBankAccount."Bank Branch No.";
                     BidVendBankAccount.Contact:=VendBankAccount.Contact;
                     BidVendBankAccount."Telex No.":=VendBankAccount."Telex No.";
                     BidVendBankAccount."Transit No.":=VendBankAccount."Transit No.";
                     BidVendBankAccount.County:=VendBankAccount.County;
                     BidVendBankAccount."Fax No.":=VendBankAccount."Fax No.";
                     BidVendBankAccount."Telex Answer Back":=VendBankAccount."Telex Answer Back";
                     BidVendBankAccount."Language Code":=VendBankAccount."Language Code";
                     BidVendBankAccount."E-Mail":=VendBankAccount."E-Mail";
                     BidVendBankAccount."Home Page":=VendBankAccount."Home Page";
                     BidVendBankAccount.IBAN:=VendBankAccount.IBAN;
                     BidVendBankAccount."SWIFT Code":=VendBankAccount."SWIFT Code";
                     BidVendBankAccount."Bank Clearing Code":=VendBankAccount."Bank Clearing Code";
                     BidVendBankAccount."Bank Clearing Standard":=VendBankAccount."Bank Clearing Standard";
                     BidVendBankAccount.INSERT(TRUE);
                     UNTIL VendBankAccount.NEXT=0;
                   END;

               END;
              END;
        //h)Key staff

        Purch.RESET;
        Purch.SETRANGE("Invitation For Supply No",invitationnumber);
        Purch.SETRANGE("Vendor No.",vendornumber);
        IF Purch.FINDSET THEN BEGIN
                VendKeyStaff.RESET;
                VendKeyStaff.SETRANGE("Vendor No.",Purch."Vendor No.");
                IF VendKeyStaff.FINDSET THEN BEGIN
                  REPEAT
                    BidKeyStaff.INIT;
                    BidKeyStaff."Document Type":=Purch."Document Type";
                    BidKeyStaff."No.":=Purch."No.";
                    BidKeyStaff."Vendor No.":=vendornumber;
                    BidKeyStaff."Staff No.":=VendKeyStaff."Staff Number";
                    BidKeyStaff."Staff Name":=VendKeyStaff."Staff Name";
                    BidKeyStaff."Years with Firm":=VendKeyStaff."Years With the Firm";
                    BidKeyStaff."Staff Category":=VendKeyStaff."Staff Category";
                    BidKeyStaff."Phone No.":=VendKeyStaff."Phone No.";
                    BidKeyStaff.Nationality:=VendKeyStaff.Nationality;
                    BidKeyStaff."E-Mail":=VendKeyStaff."E-Mail";
                    BidKeyStaff.INSERT(TRUE);
                    UNTIL VendKeyStaff.NEXT=0;
                  END;
            END;
        //i)Key Staff Qualifications-
        Purch.RESET;
        Purch.SETRANGE("Invitation For Supply No",invitationnumber);
        Purch.SETRANGE("Vendor No.",vendornumber);
        IF Purch.FINDSET THEN BEGIN
                  VendKeyStaffQual.RESET;
                  VendKeyStaffQual.SETRANGE("Vendor No",vendornumber);
                  IF VendKeyStaffQual.FINDSET THEN BEGIN
                    REPEAT
                      BidKeyStaffQual.INIT;
                      BidKeyStaffQual."Document Type":=Purch."Document Type";
                      BidKeyStaffQual."No.":=Purch."No.";
                      BidKeyStaffQual."Vendor No.":=vendornumber;
                      BidKeyStaffQual."Staff No.":=VendKeyStaffQual."Staff Id";
                      BidKeyStaffQual."Entry No":=VendKeyStaffQual."Entry No";
                      BidKeyStaffQual."Qualification Category":=VendKeyStaffQual."Qualification Category";
                      BidKeyStaffQual."Qualification Name":=VendKeyStaffQual."Qualification Name";
                      BidKeyStaffQual.Institution:=VendKeyStaffQual.Institution;
                      BidKeyStaffQual."Start Year":=VendKeyStaffQual."Start Year";
                      BidKeyStaffQual."End Year":=VendKeyStaffQual."End Year";
                      BidKeyStaffQual."Outstanding Achievements":=VendKeyStaffQual."Outstanding Achievements";
                      BidKeyStaffQual.INSERT(TRUE);
                      UNTIL VendKeyStaffQual.NEXT=0;
                END;
          END;
        //j)Key Staff Experience-
                Purch.RESET;
                Purch.SETRANGE("Invitation For Supply No",invitationnumber);
                Purch.SETRANGE("Vendor No.",vendornumber);
                IF Purch.FINDSET THEN BEGIN
                  VendStaffExperience.RESET;
                  VendStaffExperience.SETRANGE("Vendor No",vendornumber);
                  IF VendStaffExperience.FINDSET THEN BEGIN
                    REPEAT
                      BidStaffExperience.INIT;
                      BidStaffExperience."Document Type":=Purch."Document Type";
                      BidStaffExperience."No.":=Purch."No.";
                      BidStaffExperience."Vendor No.":=vendornumber;
                      BidStaffExperience."Staff No.":=VendStaffExperience."Staff ID";
                      BidStaffExperience."Entry No":=VendStaffExperience."Entry No";
                      BidStaffExperience."Experience Category":=VendStaffExperience."Experience Category";
                      BidStaffExperience."Years of Experience":=VendStaffExperience."Years of Experience";
                      BidStaffExperience."Experience Summary":=VendStaffExperience."Experience Summary";
                      BidStaffExperience."Sample Assignments/Projects":=VendStaffExperience."Assignment Description";
                      BidStaffExperience."Experience From Year":=VendStaffExperience."Start Year";
                      BidStaffExperience."Experience To Year":=VendStaffExperience."End Year";
                      BidStaffExperience.INSERT(TRUE);
                      UNTIL VendStaffExperience.NEXT=0;
                       END;
                    END;

              //K Equipment Specifications.
             Purch.RESET;
             Purch.SETRANGE("Invitation For Supply No",invitationnumber);
             Purch.SETRANGE("Vendor No.",vendornumber);
             IF Purch.FINDSET THEN BEGIN
               IFSRequiredEquipment.RESET;
               IFSRequiredEquipment.SETRANGE("Document No",invitationnumber);
               IFSRequiredEquipment.SETRANGE(Blocked,FALSE);
                  IF IFSRequiredEquipment.FINDSET THEN BEGIN
                    REPEAT
                      BidEquipmentCompliance.INIT;
                      BidEquipmentCompliance."No.":=Purch."No.";
                      BidEquipmentCompliance."Equipment Type Code":=IFSRequiredEquipment."Equipment Type Code";
                      BidEquipmentCompliance.Description:=IFSRequiredEquipment.Description;
                      BidEquipmentCompliance."Qty of Equipment":=IFSRequiredEquipment."Minimum Required Qty";
                      BidEquipmentCompliance.INSERT(TRUE);
                      UNTIL IFSRequiredEquipment.NEXT=0;
                END;
              END;
                   status:='success*This has been created';
                  END ELSE BEGIN
                   status:='found*Your application is in draft status, you can continue to submit!';
              END;
    end;

    procedure fngetBidResponseNumber(InvitationNumber: Code[100]; VendorNumber: Code[100]) responseNumber: Code[100]
    var
        PurchaseHeader: Record "Purchase Header";
    begin
        PurchaseHeader.RESET;
        PurchaseHeader.SETRANGE("Pay-to Vendor No.",VendorNumber);
        PurchaseHeader.SETRANGE("Document Type",PurchaseHeader."Document Type"::Quote);
        PurchaseHeader.SETRANGE("Invitation For Supply No",InvitationNumber);
        IF PurchaseHeader.FINDLAST THEN BEGIN
             responseNumber:=PurchaseHeader."No.";
          END ELSE BEGIN
          responseNumber:='';
        END;
    end;

    procedure fnInserBidInfoTab1(vendorNo: Code[20]; ittNumber: Code[20]; bidderRepName: Text; bidderRepDesignation: Text; bidderRepAddr: Text; bidderWitnessName: Text; bidderWitnessDesignation: Text; bidderWitnessAddr: Text) insertstatus: Text
    begin
         Purch.RESET;
         Purch.SETRANGE("No.",ittNumber);
         Purch.SETRANGE("Vendor No.",vendorNo);
         Purch.SETRANGE("Document Status",Purch."Document Status"::Draft);
        IF Purch.FINDSET THEN BEGIN
            Purch."Bidder Representative Name":= bidderRepName;
            Purch."Bidder Representative Desgn":= bidderRepDesignation;
            Purch."Bidder Representative Address":=bidderRepAddr;
            Purch."Bidder Witness Name":= bidderWitnessName;
            Purch."Bidder Witness Designation":= bidderWitnessDesignation;
            Purch."Bidder Witness Address" := bidderWitnessAddr;
             IF Purch.MODIFY THEN
               insertstatus:='success*Bidder Representative saved successfully!'
             ELSE
               insertstatus:='danger*Error saving your info, contact Kerra Office!'
            END
          ELSE BEGIN
            insertstatus:='danger*Some details not found!'
        END
    end;

    procedure fnInserBidGeneralDetails(vendorNo: Code[20]; ittNumber: Code[20]; bidderRepName: Text; bidderRepDesignation: Text; bidderdocumentssource: Code[10]) insertstatus: Text
    var
        TenderBids: Record "Tender Bids";
    begin
         TenderBids.RESET;
         TenderBids.SETRANGE("Requisition No",ittNumber);
         TenderBids.SETRANGE("Linked vendor",vendorNo);
        IF TenderBids.FINDSET THEN BEGIN
          REPEAT
            TenderBids."Respresentative Name":= bidderRepName;
            TenderBids."Representative Designation":= bidderRepDesignation;
            TenderBids."Tender Document Source" :=bidderdocumentssource;
             IF TenderBids.MODIFY(TRUE) THEN BEGIN
               EprocurementStatistics.RESET;
              EprocurementStatistics.SETRANGE("Vendor No",vendorNo);
              EprocurementStatistics.SETRANGE("Document No",ittNumber);
              EprocurementStatistics.SETRANGE("Procurement Process",EprocurementStatistics."Procurement Process"::"ITT Response");
              IF EprocurementStatistics.FINDSET THEN BEGIN
                EprocurementStatistics.Step := 'Genearal Details Section';
                EprocurementStatistics."Last Modified Date" := CURRENTDATETIME;
                EprocurementStatistics.MODIFY(TRUE);
              END ELSE BEGIN
                EprocurementStatistics.INIT;
                EprocurementStatistics."Vendor No" := vendorNo;
                EprocurementStatistics.VALIDATE("Vendor No");
                EprocurementStatistics."Document No" := ittNumber;
                EprocurementStatistics."Procurement Process" := EprocurementStatistics."Procurement Process"::"ITT Response";
                EprocurementStatistics.Step := 'Genearal Details Section';
                EprocurementStatistics."Last Modified Date" := CURRENTDATETIME;
                EprocurementStatistics.INSERT(TRUE);
              END;
               insertstatus:='success*saved successfully!'
             END ELSE BEGIN
               insertstatus:='danger*Error saving your info!'
           END;
             UNTIL TenderBids.NEXT=0;
          END ELSE BEGIN
            insertstatus:='danger*Some details not found!'
        END;
    end;

    procedure fnInsertBidEquipmentsDetails(vendorNo: Code[20]; biddernumber: Code[20]; equipmentcategory: Code[20]; ownershiptypes: Integer; equipmentyearsused: Decimal; equipmentcondition: Integer; equipmentusabilitycode: Integer; equipmentserialnumber: Text) insertstatus: Text
    begin
          objBidResponseEquipments.RESET;
         objBidResponseEquipments.SETRANGE("No.",biddernumber);
         objBidResponseEquipments.SETRANGE("Equipment Type Code",equipmentcategory);
         objBidResponseEquipments.SETRANGE("Document Type",objBidResponseEquipments."Document Type"::Quote);
        IF objBidResponseEquipments.FINDSET THEN BEGIN
           objBidResponseEquipments."No.":=biddernumber;
            objBidResponseEquipments."Ownership Type":= ownershiptypes;
            objBidResponseEquipments."Equipment Type Code":= equipmentcategory;
            objBidResponseEquipments."Years of Previous Use":=equipmentyearsused;
            objBidResponseEquipments."Equipment Condition Code":=equipmentcondition;
            objBidResponseEquipments."Equipment Usability Code":= equipmentusabilitycode;
             objBidResponseEquipments."Equipment Serial":= equipmentserialnumber;
             IF objBidResponseEquipments.MODIFY(TRUE) THEN
               insertstatus:='success*Bidder Equipments saved successfully!'
             ELSE
               insertstatus:='danger*Error saving your info, contact Kerra Office!'
            END
          ELSE BEGIN
            insertstatus:='danger*Some details not found!'
        END
    end;

    procedure fnAddBidPrefr(agpoCertNo: Code[50]; vendornumber: Code[50]; invitationnumber: Code[50]; registeredSpecialgrpe: Code[50]; productorserviceCategory: Text; certEffectiveDate: Date; certXpiryDate: Date) insertstatus: Text
    begin
        Purch.SETRANGE("No.",invitationnumber);
        Purch.SETRANGE("Vendor No.",vendornumber);
        IF Purch.FINDSET THEN BEGIN
          BidPreferences.INIT;
          BidPreferences."Document Type":=Purch."Document Type";
          BidPreferences."Document No.":=Purch."No.";
          BidPreferences."Vendor No.":= Purch."Vendor No.";
          BidPreferences."AGPO Certificate No":= agpoCertNo;
          BidPreferences."Registered Special Group":= registeredSpecialgrpe;
          BidPreferences."Products/Service Category":= productorserviceCategory;
          BidPreferences."Certificate Effective Date":= certEffectiveDate;
          BidPreferences."Certificate Expiry Date":= certXpiryDate;
          IF BidPreferences.INSERT THEN BEGIN
            insertstatus:='success*Your Bid Preference entry inserted successfully!';
          END ELSE BEGIN
            insertstatus:='danger*Unknown error occured!';
          END
        END;
    end;

    procedure fnDeleteBidAuditedBalsheet(auditYearCode: Code[20]; vendorNo: Code[30]; responseNo: Code[30]) deleteStatus: Text
    begin
        BidAuditedBal.RESET;
        BidAuditedBal.SETRANGE("Audit Year Code Reference", auditYearCode);
        BidAuditedBal.SETRANGE("Vendor No.", vendorNo);
        BidAuditedBal.SETRANGE("No.", responseNo);
        IF BidAuditedBal.FINDSET THEN BEGIN
          IF BidAuditedBal.DELETE THEN
            deleteStatus:='success*Balance sheet entry Removed successfully!'
          ELSE
            deleteStatus:='danger*Error while deleting..!'
        END
        ELSE BEGIN
          ERROR('entry not found!');
        END
    end;

    procedure ResetSendEmail(emailaddress: Text)
    var
        DynasoftPortalUser: Record "Dynasoft Portal User";
        SMTPMailSetup: Record "Email Account" temporary;
        smtpmailsetupScenario: Codeunit "Email Scenario";
        Email2: Text;
        Body: Text;
        SMTP: Codeunit "Email Message";
        smtpEmail: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
    begin
        DynasoftPortalUser.RESET;
        DynasoftPortalUser.SETRANGE("Authentication Email",emailaddress);
        IF DynasoftPortalUser.FINDSET THEN BEGIN
            //code to send email and link to Supplier
            //send notification email
              smtpmailsetupScenario.GetDefaultEmailAccount(SMTPMailSetup);
              Email2:= SMTPMailSetup."Email Address";
              Body:='SUPPLIER PASSWORD RESET';
             SMTP.Create(emailaddress, 'SUPPLIER PASSWORD RESET', 'Dear '+DynasoftPortalUser."Full Name"+',<BR><BR>'+
            'Your Password for the account <b>'+' '+FORMAT(DynasoftPortalUser."Authentication Email")+' '+'</b> has been Reset Successfully.Kindly Change your Password on Login<BR>'+
            'Use the following link to acess the system.'+' '+'<b><a href="http://192.168.1.87:7073">E- Procurement Portal</a></b><BR>Your New Credentials are:'
            +'<BR>'
            +'Username:'+' <b>'+DynasoftPortalUser."Authentication Email"+'</b><BR>Password:'+' <b>'+DynasoftPortalUser."Password Value"+'</b>', TRUE);
            EmailHelper.AddRecipients(SMTP, Enum::"Email Recipient Type"::Bcc, Email2);
            SMTP.AppendToBody('<BR><BR>Kind Regards,'+'<BR><BR>Supply Chain Department<BR><BR>National Commission for Science, Technology and Innovation.<BR><BR>[THIS IS AN AUTOMATED MESSAGE - PLEASE DO NOT REPLY DIRECTLY TO THIS EMAIL]<BR>');
            if not smtpEmail.Send(SMTP, Enum::"Email Scenario"::Default) then
                Error(GetLastErrorText());
            MESSAGE('Notification successfully sent to %1',DynasoftPortalUser."User Name");
        END;
    end;

    procedure fnNewSubmitTenderResponse(vendornumber: Code[50]; invitationnumber: Code[50]) status: Text
    var
        Purch: Record "Purchase Header";
        Vendor: Record Vendor;
        BidOwner: Record "Bid Business Owner";
        VendBusinessOwner: Record "Vendor Business Owner";
        BidPreferences: Record "Bid Preference & Reservation";
        VendSpecialGroup: Record "Vendor Special Group Entry";
        BidLitigation: Record "Bid Litigation History";
        VendLitigation: Record "Vendor Litigation History";
        BidPastExperience: Record "Bid Past Experience";
        VendPastExperience: Record "Vendor Past Experience";
        BidAuditedBal: Record "Bid Audited Balance Sheet";
        VendAuditedBal: Record "Vendor Audited Balance Sheet";
        BidIncomeStat: Record "Bid Audited Income Statement";
        VendIncomeStat: Record "Vendor Audited Income Statemen";
        BidVendBankAccount: Record "Bid Vendor Bank Account";
        VendBankAccount: Record "Vendor Bank Account";
        BidKeyStaff: Record "Bid Key Staff";
        VendKeyStaff: Record "Vendor Professional Staff";
        BidKeyStaffQual: Record "Bid Key Staff Qualification";
        VendKeyStaffQual: Record "Vendor Staff Qualification";
        BidStaffExperience: Record "Bid Key Staff Experience";
        VendStaffExperience: Record "Vendor Staff Experience";
        IFS: Record "Standard Purchase Code";
        IFSLines: Record "Standard Purchase Line";
        PurchLines: Record "Purchase Line";
        EntryNo: Integer;
        BidEquipmentCompliance: Record "Bid Equipment Specification";
        TenderBids: Record "Tender Bids";
        ProcurementRequest: Record "Procurement Request";
        ProcurementRequestLines: Record "Procurement Request Lines";
    begin
         Vendor.RESET;
         Vendor.SETRANGE("No.",vendornumber);
         IF Vendor.FINDSET THEN BEGIN
            TenderBids.RESET;
            TenderBids.SETRANGE("Requisition No",invitationnumber);
            TenderBids.SETRANGE("Linked vendor",vendornumber);
          IF TenderBids.FINDSET THEN BEGIN
            ProcurementRequestLines.RESET;
            ProcurementRequestLines.SETRANGE("Requisition No",invitationnumber);
          IF ProcurementRequestLines.FINDSET THEN BEGIN
              //TenderBids.EntryNo:=TenderBids.EntryNo+100;
              TenderBids."Line No":=ProcurementRequestLines."Line No";
              TenderBids."Requisition No":=invitationnumber;
              TenderBids."Bidder Name":=Vendor.Name;
              TenderBids."Bidder Email":=Vendor.Email;
              TenderBids."Vendor No":=vendornumber;
              TenderBids."Linked vendor":=vendornumber;
              TenderBids.VALIDATE(Type,ProcurementRequestLines.Type);
              TenderBids.VALIDATE(No,ProcurementRequestLines.No);
              TenderBids.VALIDATE("Item No",ProcurementRequestLines.No);
             // TenderBids.Type:=ProcurementRequestLines.Type;
              //TenderBids.No:=ProcurementRequestLines.No;
              TenderBids.Description:=ProcurementRequestLines.Specifications;
              TenderBids.Quantity:=ProcurementRequestLines.Quantity;
              TenderBids."Unit of Measure":=ProcurementRequestLines."Unit of Measure";
           IF TenderBids.MODIFY(TRUE) THEN BEGIN
              EprocurementStatistics.RESET;
              EprocurementStatistics.SETRANGE("Vendor No",vendornumber);
              EprocurementStatistics.SETRANGE("Document No",invitationnumber);
              EprocurementStatistics.SETRANGE("Procurement Process",EprocurementStatistics."Procurement Process"::"ITT Response");
              IF EprocurementStatistics.FINDSET THEN BEGIN
                EprocurementStatistics.Step := 'Initial Section';
                EprocurementStatistics."Last Modified Date" := CURRENTDATETIME;
                EprocurementStatistics.MODIFY(TRUE);
              END ELSE BEGIN
                EprocurementStatistics.INIT;
                EprocurementStatistics."Vendor No" := vendornumber;
                EprocurementStatistics.VALIDATE("Vendor No");
                EprocurementStatistics."Document No" := invitationnumber;
                EprocurementStatistics."Procurement Process" := EprocurementStatistics."Procurement Process"::"ITT Response";
                EprocurementStatistics.Step := 'Initial Section';
                EprocurementStatistics."Last Modified Date" := CURRENTDATETIME;
                EprocurementStatistics.INSERT(TRUE);
              END;
            //MESSAGE('%1 Success',TenderBids."Requisition No");
             status:='success*The Tender Details has been successfully modified*'+TenderBids."Requisition No";
            END ELSE BEGIN
              // MESSAGE('Failed Success');
          status:='danger*The Tender Details could not be submitted successfully 6';
          END;

        //    REPEAT
        //      TenderBids.INIT;
        //      //TenderBids.EntryNo:=TenderBids.EntryNo+100;
        //      TenderBids."Line No":=ProcurementRequestLines."Line No";
        //      TenderBids."Requisition No":=invitationnumber;
        //      TenderBids."Bidder Name":=Vendor.Name;
        //      TenderBids."Bidder Email":=Vendor.Email;
        //      TenderBids."Vendor No":=vendornumber;
        //      TenderBids."Linked vendor":=vendornumber;
        //      TenderBids.VALIDATE(Type,ProcurementRequestLines.Type);
        //      TenderBids.VALIDATE(No,ProcurementRequestLines.No);
        //      TenderBids.VALIDATE("Item No",ProcurementRequestLines.No);
        //     // TenderBids.Type:=ProcurementRequestLines.Type;
        //      //TenderBids.No:=ProcurementRequestLines.No;
        //      TenderBids.Description:=ProcurementRequestLines.Specifications;
        //      TenderBids.Quantity:=ProcurementRequestLines.Quantity;
        //      TenderBids."Unit of Measure":=ProcurementRequestLines."Unit of Measure";
        //   IF TenderBids.MODIFY(TRUE) THEN BEGIN
        //    //MESSAGE('%1 Success',TenderBids."Requisition No");
        //     status:='success*The Tender Details has been successfully submittted*'+TenderBids."Requisition No";
        //    END ELSE BEGIN
        //      // MESSAGE('Failed Success');
        //  status:='danger*The Tender Details could not be submitted successfully 6';
        //  END;
        //  UNTIL ProcurementRequestLines.NEXT=0;
          END;
          END ELSE BEGIN
          ProcurementRequestLines.RESET;
          ProcurementRequestLines.SETRANGE("Requisition No",invitationnumber);
          IF ProcurementRequestLines.FINDSET THEN
            REPEAT
              TenderBids.INIT;
              //TenderBids.EntryNo:=TenderBids.EntryNo+100;
              TenderBids."Line No":=ProcurementRequestLines."Line No";
              TenderBids."Requisition No":=invitationnumber;
              TenderBids."Bidder Name":=Vendor.Name;
              TenderBids."Bidder Email":=Vendor.Email;
              TenderBids."Vendor No":=vendornumber;
              TenderBids."Linked vendor":=vendornumber;
              TenderBids.VALIDATE(Type,ProcurementRequestLines.Type);
              TenderBids.VALIDATE(No,ProcurementRequestLines.No);
              TenderBids.VALIDATE("Item No",ProcurementRequestLines.No);
              //TenderBids.Type:=ProcurementRequestLines.Type;
              //TenderBids."Item No":=ProcurementRequestLines.No;
             // TenderBids.No:=ProcurementRequestLines.No;
              TenderBids.Description:=ProcurementRequestLines.Specifications;
              TenderBids.Quantity:=ProcurementRequestLines.Quantity;
              TenderBids."Unit of Measure":=ProcurementRequestLines."Unit of Measure";

          IF TenderBids.INSERT(TRUE) THEN BEGIN
            //MESSAGE('Success %1',TenderBids."Requisition No");
              status:='success*The Tender Details has been successfully submittted*'+TenderBids."Requisition No";
            END ELSE BEGIN
             // MESSAGE('Failed Success');
           status:='danger*The Tender Details could not be submitted successfully 7';
          END;
          UNTIL ProcurementRequestLines.NEXT=0;
        END;
        END;
    end;

    procedure fnNewSubmitRFQResponseOld(vendornumber: Code[50]; invitationnumber: Code[50]) status: Text
    var
        Purch: Record "Purchase Header";
        Vendor: Record Vendor;
        BidOwner: Record "Bid Business Owner";
        VendBusinessOwner: Record "Vendor Business Owner";
        BidPreferences: Record "Bid Preference & Reservation";
        VendSpecialGroup: Record "Vendor Special Group Entry";
        BidLitigation: Record "Bid Litigation History";
        VendLitigation: Record "Vendor Litigation History";
        BidPastExperience: Record "Bid Past Experience";
        VendPastExperience: Record "Vendor Past Experience";
        BidAuditedBal: Record "Bid Audited Balance Sheet";
        VendAuditedBal: Record "Vendor Audited Balance Sheet";
        BidIncomeStat: Record "Bid Audited Income Statement";
        VendIncomeStat: Record "Vendor Audited Income Statemen";
        BidVendBankAccount: Record "Bid Vendor Bank Account";
        VendBankAccount: Record "Vendor Bank Account";
        BidKeyStaff: Record "Bid Key Staff";
        VendKeyStaff: Record "Vendor Professional Staff";
        BidKeyStaffQual: Record "Bid Key Staff Qualification";
        VendKeyStaffQual: Record "Vendor Staff Qualification";
        BidStaffExperience: Record "Bid Key Staff Experience";
        VendStaffExperience: Record "Vendor Staff Experience";
        IFS: Record "Standard Purchase Code";
        IFSLines: Record "Standard Purchase Line";
        PurchLines: Record "Purchase Line";
        EntryNo: Integer;
        BidEquipmentCompliance: Record "Bid Equipment Specification";
        TenderBids: Record "Tender Bids";
        ProcurementRequest: Record "Procurement Request";
    begin

         Vendor.RESET;
         Vendor.SETRANGE("No.",vendornumber);
         IF Vendor.FINDSET THEN BEGIN
         ProcurementRequest.RESET;
         ProcurementRequest.SETRANGE(No,invitationnumber);
         ProcurementRequest.SETRANGE(Status,ProcurementRequest.Status::Released);
         ProcurementRequest.SETRANGE("Quotation Pending Opening",TRUE);
        IF ProcurementRequest.FINDSET THEN BEGIN
          TenderBids.RESET;
          TenderBids.SETRANGE("Requisition No",invitationnumber);
          IF TenderBids.FINDSET THEN BEGIN
          TenderBids."Requisition No":=ProcurementRequest.No;
          TenderBids."Bidder Name":=Vendor.Name;
          TenderBids."Bidder Email":=Vendor.Email;
          TenderBids."Vendor No":=vendornumber;
          IF TenderBids.MODIFY(TRUE) THEN BEGIN
            status:='success*The Tender Details has been successfully submittted*'+TenderBids."Requisition No";
            END ELSE BEGIN
            status:='danger*The Tender Details could not be submitted successfully 6';
          END;
          END ELSE BEGIN
          TenderBids.INIT;
          TenderBids."Requisition No":=ProcurementRequest.No;
          TenderBids."Bidder Name":=Vendor.Name;
          TenderBids."Bidder Email":=Vendor.Email;
          TenderBids."Vendor No":=vendornumber;
          IF TenderBids.INSERT(TRUE) THEN BEGIN
            status:='success*The Tender Details has been successfully submittted*'+TenderBids."Requisition No";
            END ELSE BEGIN
            status:='danger*The Tender Details could not be submitted successfully 7';
          END;
        END;
        END;
        END;
    end;

    local procedure fnNewSubmitRFPesponseold()
    begin
    end;

    procedure fnNewSubmitRFQResponse(vendornumber: Code[50]; invitationnumber: Code[50]) status: Text
    var
        Purch: Record "Purchase Header";
        Vendor: Record Vendor;
        BidOwner: Record "Bid Business Owner";
        VendBusinessOwner: Record "Vendor Business Owner";
        BidPreferences: Record "Bid Preference & Reservation";
        VendSpecialGroup: Record "Vendor Special Group Entry";
        BidLitigation: Record "Bid Litigation History";
        VendLitigation: Record "Vendor Litigation History";
        BidPastExperience: Record "Bid Past Experience";
        VendPastExperience: Record "Vendor Past Experience";
        BidAuditedBal: Record "Bid Audited Balance Sheet";
        VendAuditedBal: Record "Vendor Audited Balance Sheet";
        BidIncomeStat: Record "Bid Audited Income Statement";
        VendIncomeStat: Record "Vendor Audited Income Statemen";
        BidVendBankAccount: Record "Bid Vendor Bank Account";
        VendBankAccount: Record "Vendor Bank Account";
        BidKeyStaff: Record "Bid Key Staff";
        VendKeyStaff: Record "Vendor Professional Staff";
        BidKeyStaffQual: Record "Bid Key Staff Qualification";
        VendKeyStaffQual: Record "Vendor Staff Qualification";
        BidStaffExperience: Record "Bid Key Staff Experience";
        VendStaffExperience: Record "Vendor Staff Experience";
        IFS: Record "Standard Purchase Code";
        IFSLines: Record "Standard Purchase Line";
        PurchLines: Record "Purchase Line";
        EntryNo: Integer;
        BidEquipmentCompliance: Record "Bid Equipment Specification";
        TenderBids: Record "Tender Bids";
        ProcurementRequest: Record "Procurement Request";
        ProcurementRequestLines: Record "Procurement Request Lines";
    begin

         Vendor.RESET;
         Vendor.SETRANGE("No.",vendornumber);
         IF Vendor.FINDSET THEN BEGIN
          ProcurementRequestLines.RESET;
          ProcurementRequestLines.SETRANGE("Requisition No",invitationnumber);
          TenderBids.SETRANGE("Linked vendor",vendornumber);
          IF ProcurementRequestLines.FINDSET THEN BEGIN
            REPEAT
              TenderBids.INIT;
             // TenderBids.EntryNo:=TenderBids.EntryNo+100;
              TenderBids."Line No":=ProcurementRequestLines."Line No";
              TenderBids."Requisition No":=invitationnumber;
              TenderBids."Bidder Name":=Vendor.Name;
              TenderBids."Bidder Email":=Vendor.Email;
              TenderBids."Vendor No":=vendornumber;
              TenderBids."Linked vendor":=vendornumber;
              TenderBids.Type:=ProcurementRequestLines.Type;
              TenderBids.No:=ProcurementRequestLines.No;
              TenderBids.Description:=ProcurementRequestLines.Description;
              TenderBids.Quantity:=ProcurementRequestLines.Quantity;
              TenderBids."Unit of Measure":=ProcurementRequestLines."Unit of Measure";
              UNTIL ProcurementRequestLines.NEXT=0;
            IF TenderBids.MODIFY(TRUE) THEN BEGIN
            status:='success*The Tender Details has been successfully submittted*'+TenderBids."Requisition No";
            END ELSE BEGIN
            status:='danger*The Tender Details could not be submitted successfully 6';
          END;
          END ELSE BEGIN
          ProcurementRequestLines.RESET;
          ProcurementRequestLines.SETRANGE("Requisition No",invitationnumber);
          IF ProcurementRequestLines.FINDSET THEN BEGIN
            REPEAT
              TenderBids.INIT;
              //TenderBids.EntryNo:=TenderBids.EntryNo+100;
              TenderBids."Line No":=ProcurementRequestLines."Line No";
              TenderBids."Requisition No":=invitationnumber;
              TenderBids."Bidder Name":=Vendor.Name;
              TenderBids."Bidder Email":=Vendor.Email;
              TenderBids."Vendor No":=vendornumber;
              TenderBids."Linked vendor":=vendornumber;
              TenderBids.Type:=ProcurementRequestLines.Type;
              TenderBids.No:=ProcurementRequestLines.No;
              TenderBids.Description:=ProcurementRequestLines.Description;
              TenderBids.Quantity:=ProcurementRequestLines.Quantity;
              TenderBids."Unit of Measure":=ProcurementRequestLines."Unit of Measure";
              UNTIL ProcurementRequestLines.NEXT=0;
          IF TenderBids.INSERT(TRUE) THEN BEGIN
            status:='success*The Tender Details has been successfully submittted*'+TenderBids."Requisition No";
            END ELSE BEGIN
            status:='danger*The Tender Details could not be submitted successfully 7';
          END;
        END;
        END;
        END;
    end;

    procedure fnNewSubmitRFPResponse(vendornumber: Code[50]; invitationnumber: Code[50]) status: Text
    var
        Purch: Record "Purchase Header";
        Vendor: Record Vendor;
        BidOwner: Record "Bid Business Owner";
        VendBusinessOwner: Record "Vendor Business Owner";
        BidPreferences: Record "Bid Preference & Reservation";
        VendSpecialGroup: Record "Vendor Special Group Entry";
        BidLitigation: Record "Bid Litigation History";
        VendLitigation: Record "Vendor Litigation History";
        BidPastExperience: Record "Bid Past Experience";
        VendPastExperience: Record "Vendor Past Experience";
        BidAuditedBal: Record "Bid Audited Balance Sheet";
        VendAuditedBal: Record "Vendor Audited Balance Sheet";
        BidIncomeStat: Record "Bid Audited Income Statement";
        VendIncomeStat: Record "Vendor Audited Income Statemen";
        BidVendBankAccount: Record "Bid Vendor Bank Account";
        VendBankAccount: Record "Vendor Bank Account";
        BidKeyStaff: Record "Bid Key Staff";
        VendKeyStaff: Record "Vendor Professional Staff";
        BidKeyStaffQual: Record "Bid Key Staff Qualification";
        VendKeyStaffQual: Record "Vendor Staff Qualification";
        BidStaffExperience: Record "Bid Key Staff Experience";
        VendStaffExperience: Record "Vendor Staff Experience";
        IFS: Record "Standard Purchase Code";
        IFSLines: Record "Standard Purchase Line";
        PurchLines: Record "Purchase Line";
        EntryNo: Integer;
        BidEquipmentCompliance: Record "Bid Equipment Specification";
        TenderBids: Record "Tender Bids";
        ProcurementRequest: Record "Procurement Request";
        ProcurementRequestLines: Record "Procurement Request Lines";
    begin

         Vendor.RESET;
         Vendor.SETRANGE("No.",vendornumber);
         IF Vendor.FINDSET THEN BEGIN
          ProcurementRequestLines.RESET;
          ProcurementRequestLines.SETRANGE("Requisition No",invitationnumber);
          TenderBids.SETRANGE("Linked vendor",vendornumber);
          IF ProcurementRequestLines.FINDSET THEN BEGIN
            REPEAT
              TenderBids.INIT;
             // TenderBids.EntryNo:=TenderBids.EntryNo+100;
              TenderBids."Line No":=ProcurementRequestLines."Line No";
              TenderBids."Requisition No":=invitationnumber;
              TenderBids."Bidder Name":=Vendor.Name;
              TenderBids."Bidder Email":=Vendor.Email;
              TenderBids."Vendor No":=vendornumber;
              TenderBids."Linked vendor":=vendornumber;
              TenderBids.Type:=ProcurementRequestLines.Type;
              TenderBids.No:=ProcurementRequestLines.No;
              TenderBids.Description:=ProcurementRequestLines.Description;
              TenderBids.Quantity:=ProcurementRequestLines.Quantity;
              TenderBids."Unit of Measure":=ProcurementRequestLines."Unit of Measure";
              UNTIL ProcurementRequestLines.NEXT=0;
            IF TenderBids.MODIFY(TRUE) THEN BEGIN
            status:='success*The Tender Details has been successfully submittted*'+TenderBids."Requisition No";
            END ELSE BEGIN
            status:='danger*The Tender Details could not be submitted successfully 6';
          END;
          END ELSE BEGIN
          ProcurementRequestLines.RESET;
          ProcurementRequestLines.SETRANGE("Requisition No",invitationnumber);
          IF ProcurementRequestLines.FINDSET THEN BEGIN
            REPEAT
              TenderBids.INIT;
              //TenderBids.EntryNo:=TenderBids.EntryNo+100;
              TenderBids."Line No":=ProcurementRequestLines."Line No";
              TenderBids."Requisition No":=invitationnumber;
              TenderBids."Bidder Name":=Vendor.Name;
              TenderBids."Bidder Email":=Vendor.Email;
              TenderBids."Vendor No":=vendornumber;
              TenderBids."Linked vendor":=vendornumber;
              TenderBids.Type:=ProcurementRequestLines.Type;
              TenderBids.No:=ProcurementRequestLines.No;
              TenderBids.Description:=ProcurementRequestLines.Description;
              TenderBids.Quantity:=ProcurementRequestLines.Quantity;
              TenderBids."Unit of Measure":=ProcurementRequestLines."Unit of Measure";
              UNTIL ProcurementRequestLines.NEXT=0;
          IF TenderBids.INSERT(TRUE) THEN BEGIN
            status:='success*The Tender Details has been successfully submittted*'+TenderBids."Requisition No";
            END ELSE BEGIN
            status:='danger*The Tender Details could not be submitted successfully 7';
          END;
        END;
        END;
        END;
    end;

    procedure FnUpdateBid(vendorNo: Code[20]; ittNumber: Code[20]; bidderRepName: Text; bidderRepDesignation: Text; bidderRepAddr: Text; bidderWitnessName: Text; bidderWitnessDesignation: Text; bidderWitnessAddr: Text) insertstatus: Text
    begin
         Purch.RESET;
         Purch.SETRANGE("No.",ittNumber);
         Purch.SETRANGE("Vendor No.",vendorNo);
         Purch.SETRANGE("Document Status",Purch."Document Status"::Draft);
        IF Purch.FINDSET THEN BEGIN
            Purch."Bidder Representative Name":= bidderRepName;
            Purch."Bidder Representative Desgn":= bidderRepDesignation;
            Purch."Bidder Representative Address":=bidderRepAddr;
            Purch."Bidder Witness Name":= bidderWitnessName;
            Purch."Bidder Witness Designation":= bidderWitnessDesignation;
            Purch."Bidder Witness Address" := bidderWitnessAddr;
             IF Purch.MODIFY THEN
               insertstatus:='success*Bidder Representative saved successfully!'
             ELSE
               insertstatus:='danger*Error saving your info, contact Kerra Office!'
            END
          ELSE BEGIN
            insertstatus:='danger*Some details not found!'
        END
    end;

    procedure FnInsertRFQPurchaseLinesDetails(vendorNo: Code[10]; ittno: Code[50]; itemNo: Code[10]; lineno: Integer; unitcost: Decimal; remarks: Text) insertstatus: Text
    var
        TenderBids: Record "Tender Bids";
    begin
         TenderBids.RESET;
         TenderBids.SETRANGE("Requisition No",ittno);
         TenderBids.SETRANGE("Linked vendor",vendorNo);
         TenderBids.SETRANGE("Line No",lineno);
        IF TenderBids.FINDSET THEN BEGIN
            TenderBids."Unit Price":= unitcost;
            TenderBids.Remarks:= remarks;
            TenderBids.Amount:= unitcost*TenderBids.Quantity;
            TenderBids."Amount LCY":= unitcost*TenderBids.Quantity;
             IF TenderBids.MODIFY(TRUE) THEN
               insertstatus:='success*Details saved successfully!'
             ELSE
               insertstatus:='danger*Error saving your info!'
            END
          ELSE BEGIN
            insertstatus:='danger*Some details not found!'
        END
    end;

    procedure FnCreateTenderDocumentsLink(VendorNumber: Code[50]; ResponseNumber: Code[50]; FileName: Text; FileLink: Text) status: Text
    var
        Vendor: Record Vendor;
        DocumentAttachment: Record "Document Attachment";
        RecordLink: Record "Record Link";
        TenderBids: Record "Tender Bids";
    begin
        // Record Links Attachment on the Applications -Obadiah Korir
        IF RecordLink."Link ID"=0 THEN BEGIN
        RecordLink.URL1:=FileLink;
        RecordLink.Description:=FileName;
        RecordLink.Type:=RecordLink.Type::Link;
        RecordLink.Company:=COMPANYNAME;
        RecordLink."User ID":=USERID;
        RecordLink.Created:=CREATEDATETIME(TODAY,TIME);

        TenderBids.RESET;
        TenderBids."Requisition No":=ResponseNumber;
        TenderBids."Vendor No":=VendorNumber;
        IF TenderBids.FIND('=') THEN
        RecordIDNumber:=TenderBids.RECORDID;
        RecordLink."Record ID":=RecordIDNumber;
        IF RecordLink.INSERT(TRUE) THEN BEGIN
          status:='success*Link successfully created';
          END ELSE BEGIN
            status:='error*An error occured during the process of creating link';
            END
        END;
    end;

    procedure FnCreateVendorDocumentsLink(VendorNumber: Code[50]; FileName: Text; FileLink: Text) status: Text
    var
        Vendor: Record Vendor;
        DocumentAttachment: Record "Document Attachment";
        RecordLink: Record "Record Link";
        TenderBids: Record "Tender Bids";
    begin
        // Record Links Attachment on the Applications -Obadiah Korir
        IF RecordLink."Link ID"=0 THEN BEGIN
        RecordLink.URL1:=FileLink;
        RecordLink.Description:=FileName;
        RecordLink.Type:=RecordLink.Type::Link;
        RecordLink.Company:=COMPANYNAME;
        RecordLink."User ID":=USERID;
        RecordLink.Created:=CREATEDATETIME(TODAY,TIME);
        Vendor.RESET;
        Vendor."No.":=VendorNumber;
        IF Vendor.FIND('=') THEN
        RecordIDNumber:=Vendor.RECORDID;
        RecordLink."Record ID":=RecordIDNumber;
        IF RecordLink.INSERT(TRUE) THEN BEGIN
          status:='success*Link successfully created';
          END ELSE BEGIN
            status:='error*An error occured during the process of creating link';
            END
        END;
    end;

    procedure FnCreatePrequalififcationDocumentsLink(invitationNo: Code[50]; FileName: Text; FileLink: Text; vendorNo: Code[10]; procDocument: Code[50]; issueDate: Date; expiryDate: Date) status: Text
    var
        prequalification: Record "RFI Response Filed Document";
        DocumentAttachment: Record "Document Attachment";
        RecordLink: Record "Record Link";
        TenderBids: Record "Tender Bids";
        RFIResponse: Record "RFI Response";
        EprocurementStatistics: Record "Eprocurement Statistics";
    begin
        // Record Links Attachment on the Applications -Obadiah Korir
        // Record Links Attachment on the Applications -Obadiah Korir
        IF RecordLink."Link ID"=0 THEN BEGIN
        RecordLink.URL1:=FileLink;
        RecordLink.Description:=FileName;
        RecordLink.Type:=RecordLink.Type::Link;
        RecordLink.Company:=COMPANYNAME;
        RecordLink."User ID":=USERID;
        RecordLink.Created:=CREATEDATETIME(TODAY,TIME);
        prequalification.RESET;
        prequalification."Vendor No":=vendorNo;
        prequalification."Document No":=invitationNo;
        prequalification.VALIDATE("Document No");
        prequalification."Document Type":=prequalification."Document Type"::"IFP Response";
        prequalification."Document Link" := FileLink;
        prequalification."Procurement Document Type ID" := procDocument;
        prequalification.VALIDATE("Procurement Document Type ID");
        prequalification."Date Filed" := TODAY;
        prequalification."File Name" := FileName;
        prequalification."Issue Date" := issueDate;
        prequalification."Expiry Date" := expiryDate;
        prequalification."Procurement Process" := prequalification."Procurement Process"::Prequalification;
        RFIResponse.RESET;
        RFIResponse.SETRANGE("Document No.",invitationNo);
        IF RFIResponse.FINDFIRST THEN BEGIN
          prequalification."RFI Document No." := RFIResponse."RFI Document No.";
        END;
        IF prequalification.FIND('=') THEN
        RecordIDNumber:=prequalification.RECORDID;
        RecordLink."Record ID":=RecordIDNumber;
        IF prequalification.INSERT(TRUE) THEN BEGIN
              EprocurementStatistics.RESET;
              EprocurementStatistics.SETRANGE("Vendor No",vendorNo);
              EprocurementStatistics.SETRANGE("Document No",RFIResponse."RFI Document No.");
              EprocurementStatistics.SETRANGE("Procurement Process",EprocurementStatistics."Procurement Process"::Prequalification);
              IF EprocurementStatistics.FINDSET THEN BEGIN
                //EprocurementStatistics.VALIDATE("Vendor No");
                EprocurementStatistics.Step := 'Documents Section';
                EprocurementStatistics."Last Modified Date" := CURRENTDATETIME;
                EprocurementStatistics.MODIFY(TRUE);
              END ELSE BEGIN
                EprocurementStatistics.INIT;
                EprocurementStatistics."Vendor No" := vendorNo;
                EprocurementStatistics.VALIDATE("Vendor No");
                EprocurementStatistics."Document No" := RFIResponse."RFI Document No.";
                EprocurementStatistics."Procurement Process" := EprocurementStatistics."Procurement Process"::Prequalification;
                EprocurementStatistics.Step := 'Documents Section';
                EprocurementStatistics."Last Modified Date" := CURRENTDATETIME;
                EprocurementStatistics.INSERT(TRUE);
              END;
          status:='success*Link successfully created';
          END ELSE BEGIN
            status:='error*An error occured during the process of creating link';
            END
        END;
    end;

    procedure FnInsertFiledetailsTenderTechnical(vendorNo: Code[30]; docdescription: Text; fileName: Text; documentNo: Code[20]; documentlink: Text[250]) insertstatus: Text
    var
        BidFiledDocument: Record "Bid Filed Document";
    begin
        BidFiledDocument.INIT;
        BidFiledDocument."Document Type":=BidFiledDocument."Document Type"::Quote;
        BidFiledDocument."Vendor No":=vendorNo;
        BidFiledDocument."No.":=documentNo;
        BidFiledDocument.Description:=docdescription;
        BidFiledDocument."Date Filed":=TODAY;
        BidFiledDocument."File Name":=fileName;
        BidFiledDocument."Procurement Process":=BidFiledDocument."Procurement Process"::"ITT Response";
        BidFiledDocument.DocumentLink:=documentlink;
        IF BidFiledDocument.INSERT THEN BEGIN
              EprocurementStatistics.RESET;
              EprocurementStatistics.SETRANGE("Vendor No",vendorNo);
              EprocurementStatistics.SETRANGE("Document No",documentNo);
              EprocurementStatistics.SETRANGE("Procurement Process",EprocurementStatistics."Procurement Process"::"ITT Response");
              IF EprocurementStatistics.FINDSET THEN BEGIN
                EprocurementStatistics.Step := '3';
                EprocurementStatistics."Last Modified Date" := CURRENTDATETIME;
                EprocurementStatistics.MODIFY(TRUE);
              END ELSE BEGIN
                EprocurementStatistics.INIT;
                EprocurementStatistics."Vendor No" := vendorNo;
                EprocurementStatistics.VALIDATE("Vendor No");
                EprocurementStatistics."Document No" := documentNo;
                EprocurementStatistics."Procurement Process" := EprocurementStatistics."Procurement Process"::"ITT Response";
                EprocurementStatistics.Step := '3';
                EprocurementStatistics."Last Modified Date" := CURRENTDATETIME;
                EprocurementStatistics.INSERT(TRUE);
              END;
          insertstatus:='success*Document saved successfully!';
          END
        ELSE BEGIN
           insertstatus:='danger*Error occured!';
        END
    end;

    procedure FnDeleteRFIFiledDocument(responseNo: Code[100]; entryNo: Integer) status: Text
    var
        RFIResponseFiledDocument: Record "RFI Response Filed Document";
    begin
        RFIResponseFiledDocument.INIT;
        RFIResponseFiledDocument.SETRANGE("Document No",responseNo);
        RFIResponseFiledDocument.SETRANGE("Entry No",entryNo);
        IF RFIResponseFiledDocument.FINDSET THEN BEGIN
          IF RFIResponseFiledDocument.DELETE(TRUE) THEN BEGIN
            status := 'success*The document has been deleted successfully';
          END ELSE BEGIN
            status := 'danger*An error occured while deleting the document';
            END
        END ELSE BEGIN
        status := 'danger*The document could not be found';
          END
    end;

    procedure FnSupplierPrequalificationsDetails(vendorNo: Code[50]; rfiDocumentNo: Code[50]) status: Text
    var
        EprocurementStatistics: Record "Eprocurement Statistics";
    begin
        status := 'success*Prequalification submitted successfully';
        EprocurementStatistics.RESET;
        EprocurementStatistics.SETRANGE("Vendor No",vendorNo);
        EprocurementStatistics.SETRANGE("Document No",rfiDocumentNo);
        EprocurementStatistics.SETRANGE("Procurement Process",EprocurementStatistics."Procurement Process"::Prequalification);
        IF EprocurementStatistics.FINDSET THEN BEGIN
          EprocurementStatistics.Step := 'Submitted';
          EprocurementStatistics.Submitted := TRUE;
          EprocurementStatistics."Sumitted Date" := CURRENTDATETIME;
          EprocurementStatistics.MODIFY(TRUE);
        END ELSE BEGIN
          EprocurementStatistics.INIT;
          EprocurementStatistics."Vendor No" := vendorNo;
          EprocurementStatistics.VALIDATE("Vendor No");
          EprocurementStatistics."Document No" := rfiDocumentNo;
          EprocurementStatistics."Procurement Process" := EprocurementStatistics."Procurement Process"::Prequalification;
          EprocurementStatistics.Step := 'Submitted';
          EprocurementStatistics.Submitted := TRUE;
          EprocurementStatistics."Sumitted Date" := CURRENTDATETIME;
          EprocurementStatistics.INSERT(TRUE);
        END;
    end;

    procedure FnSubmitTenderBid(vendorNo: Code[50]; rfiDocumentNo: Code[50]) status: Text
    var
        EprocurementStatistics: Record "Eprocurement Statistics";
    begin
        status := 'success*Prequalification submitted successfully';
        EprocurementStatistics.RESET;
        EprocurementStatistics.SETRANGE("Vendor No",vendorNo);
        EprocurementStatistics.SETRANGE("Document No",rfiDocumentNo);
        EprocurementStatistics.SETRANGE("Procurement Process",EprocurementStatistics."Procurement Process"::"ITT Response");
        IF EprocurementStatistics.FINDSET THEN BEGIN
          EprocurementStatistics.Step := 'Submitted';
          EprocurementStatistics.Submitted := TRUE;
          EprocurementStatistics."Sumitted Date" := CURRENTDATETIME;
          EprocurementStatistics.MODIFY(TRUE);
        END ELSE BEGIN
          EprocurementStatistics.INIT;
          EprocurementStatistics."Vendor No" := vendorNo;
          EprocurementStatistics.VALIDATE("Vendor No");
          EprocurementStatistics."Document No" := rfiDocumentNo;
          EprocurementStatistics."Procurement Process" := EprocurementStatistics."Procurement Process"::"ITT Response";
          EprocurementStatistics.Step := 'Submitted';
          EprocurementStatistics.Submitted := TRUE;
          EprocurementStatistics."Sumitted Date" := CURRENTDATETIME;
          EprocurementStatistics.INSERT(TRUE);
        END;
    end;

    procedure FnDeleteTenderFiledDocument(responseNo: Code[100]; entryNo: Integer) status: Text
    var
        RFIResponseFiledDocument: Record "Bid Filed Document";
    begin
        RFIResponseFiledDocument.INIT;
        RFIResponseFiledDocument.SETRANGE("No.",responseNo);
        RFIResponseFiledDocument.SETRANGE("Entry No",entryNo);
        IF RFIResponseFiledDocument.FINDSET THEN BEGIN
          IF RFIResponseFiledDocument.DELETE(TRUE) THEN BEGIN
            status := 'success*The document has been deleted successfully';
          END ELSE BEGIN
            status := 'danger*An error occured while deleting the document';
            END
        END ELSE BEGIN
        status := 'danger*The document could not be found';
          END
    end;

    procedure fnDeleteRFIResponseLines(documentNo: Code[30]; procurementCategory: Code[30]; rfiDocumentNo: Code[30]; vendorNo: Code[30]) insertstatus: Text
    var
        EprocurementStatistics: Record "Eprocurement Statistics";
    begin
        objIFPResponseLine.RESET;
        objIFPResponseLine.SETRANGE("Procurement Category", procurementCategory);
        objIFPResponseLine.SETRANGE("Document Type",objIFPResponseLine."Document Type"::"IFP Response");
        objIFPResponseLine.SETRANGE("RFI Document No.", rfiDocumentNo);
        //objIFPResponseLine."Document No.":=documentNo;
        objIFPResponseLine.SETRANGE("Document No.",documentNo);
        objIFPResponseLine.SETRANGE("Vendor No.", vendorNo);
        IF objIFPResponseLine.FINDFIRST THEN BEGIN
          IF objIFPResponseLine.DELETE(TRUE) THEN BEGIN
          insertstatus:='success*Registration Category has been successfully deleted!';
           END ELSE BEGIN
            insertstatus := 'danger*An error occured while deleting the category';
            END

        END ELSE BEGIN
            insertstatus:='danger*Unknown error while deleting your Registration Category!';
        END;
    end;

    procedure fnGenerateRFQForm(tenderNo: Code[50]; supplierName: Text[100]) status: Text
    var
        supplierrec: Record "Prequalified Suppliers1";
        rfqreport: Report "Request for Quotation";
        Supplierrec2: Record "Supplier Selection1";
        setuprec: Record "Purchases & Payables Setup";
    begin
        Supplierrec2.RESET;
        Supplierrec2.SETFILTER("Reference No.",tenderNo);
        Supplierrec2.SETFILTER("Supplier Name",supplierName);
        IF Supplierrec2.FINDFIRST THEN BEGIN
              setuprec.RESET;
              setuprec.GET;
              FileDirectory:=setuprec."RFQ Documents Path";
              FileName:='QUOTE_'+DELCHR('Quotation'+ Supplierrec2."Reference No."+'_'+Supplierrec2."Supplier Name", '=', '/')+'.pdf';
              IF FileName <>'' THEN BEGIN
                  REPORT.SAVEASPDF(70002,FileDirectory+FileName,Supplierrec2);
                status:='Success*'+FileDirectory+FileName;
              END;
           END
    end;
}

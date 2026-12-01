page 55012 "Board Meeting Card1"
{
    Caption = 'Board Meeting Card';
    SourceTable = "Board Meetings1";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(No; No)
                {
                    Caption = 'Meeting Ref No.';
                    Editable = false;
                }
                field(Title; Title)
                {
                    Caption = 'Meeting Ref. No:';
                    Visible = false;
                    MultiLine = false;
                }
                field(Description; Description)
                {
                    Caption = 'Board Meeting Category';
                    Visible = false;
                }
                field("Type of Meeting"; "Type of Meeting")
                {
                }
                field("Meeting Type"; "Meeting Type")
                {
                    Visible = false;
                }
                field("Start date"; "Start date")
                {
                    Caption = 'Meeting Date';
                }
                field("Start time"; "Start time")
                {
                }
                field("End Date"; "End Date")
                {
                    Visible = false;
                }
                field("End time"; "End time")
                {
                }
                field("Venue/Location"; "Venue/Location")
                {
                }
                field("Conference Venue"; "Conference Venue")
                {
                    Caption = 'Conference Venue';
                }
                field("Contact Tel. No"; "Contact Tel. No")
                {
                }
                field("Contact Email"; "Contact Email")
                {
                }
                field("Meeting Status"; "Meeting Status")
                {
                }
                field("Parking Arrangement"; "Parking Arrangement")
                {
                    Caption = 'Logistics Arrangements';
                }
                field("Access requirement"; "Access requirement")
                {
                }
                field("Convened by"; "Convened by")
                {
                    Caption = 'Convened by:';
                }
                field(Published; Published)
                {
                    Editable = false;
                }
                field(Status; Status)
                {
                    Visible = false;
                    Editable = false;
                }
            }
            part(Control28; "Agenda Lines")
            {
                SubPageLink = "Board Meeting No" = field(No);
                Caption = 'Agenda Information';
            }
        }
        area(FactBoxes)
        {
            systempart(Control22; Notes)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action24)
            {
                action(Action25)
                {
                    RunObject = page "Board Meeting Attendance";
                    Caption = 'Board Meeting Attendance';
                    RunPageLink = "Meeting Code" = field(No);
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Absence;
                    PromotedCategory = Process;
                }
                action("Publish the Meeting")
                {

                    trigger OnAction()
                    begin
                        IF CONFIRM('Are you sure you want to publish meeting No. '+ No +' ?')=TRUE THEN
                        BEGIN
                          //Published := TRUE;
                          //Status := Status::Upcoming;
                          "Published By":=USERID;
                          "Date Published":=TODAY;
                          "Time Published":=TIME;
                          MODIFY;

                        //notify board members
                        BoardMembers.RESET;
                        BoardMembers.SETRANGE("Meeting Code",No);
                        IF BoardMembers.FINDSET THEN BEGIN
                          REPEAT
                              CashMgt.GET;
                              IF CashMgt."Send Email Notification" = TRUE THEN BEGIN
                                Email1:='';
                                BoardMemb.RESET;
                                BoardMemb.SETRANGE(Code,BoardMembers."Member No");
                                IF BoardMemb.FINDFIRST() THEN
                                Email1:=BoardMemb.Email;
                                Email2:='mosesotieno@dynasoft.co.ke';
                                MESSAGE('Email 1%',Email1);
                                IF Email1<>'' THEN BEGIN
                                SMTP.Create(Email1, 'Meeting '+'No: '+No, 'Dear '+BoardMembers."Member Name"+',<BR><BR>'+
                                'Your are hereby Invited to a Board Meeting Meeting no:'+' '+ No + ' '+'with below details.'+'<BR>', TRUE);
                                SMTP.AppendToBody('<BR><B>Venue Location:</B>,'+' '+ "Conference Venue"+'<BR>');
                                SMTP.AppendToBody('<B>Meeting Date":</B>'+' '+FORMAT("Start date")+'<BR>');
                                SMTP.AppendToBody('<B>Times:</B>'+' '+FORMAT("Start time")+' '+'<B>To:</B>' +FORMAT("End time")+'<BR>');
                                SMTP.AppendToBody('<BR>Click the this <A href="http://41.89.63.253:8086/">E-Board Website link and log in</A> to view the meeting Agenda<BR>');
                                SMTP.AppendToBody('<BR><BR>Kind Regards,'+'<BR><BR>NACOSTI.<BR>'+'<BR>');
                                EmailHelper.AddRecipients(SMTP, Enum::"Email Recipient Type"::Cc, Email2);
                                if not smtpEmail.Send(SMTP, Enum::"Email Scenario"::Default) then
                                    Error(GetLastErrorText());
                                END;
                              END;
                          UNTIL BoardMembers.NEXT=0;
                          END;
                          MESSAGE('Published, and members notified sucessfully');
                        END;
                    end;
                }
                action(Action26)
                {
                    RunObject = page "Meeting Agenda";
                    Caption = 'Meeting Agenda';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Agreement;
                }
                action("Notify ICT")
                {
                    Image = AddContacts;

                    trigger OnAction()
                    begin
                        BoardMeeting.RESET;
                        BoardMeeting.SETRANGE(No);
                        IF BoardMeeting.FINDFIRST() THEN
                          Email2:=BoardMeeting."Contact Email";
                          MESSAGE(Email2);
                         IF BoardMeeting."Contact Email"<>'' THEN BEGIN
                            SMTP.Create(Email2, 'Meeting '+'No: '+No, 'Dear ICT Admin<BR><BR>'+
                                'Your are hereby notified to create a link to a scheduled board Meeting no:'+' '+ No + ' '+'with below details.'+'<BR>', TRUE);
                                SMTP.AppendToBody('<BR><B>Venue Location:</B>,'+' '+ "Conference Venue"+'<BR>');
                                SMTP.AppendToBody('<B>Meeting Date":</B>'+' '+FORMAT("Start date")+'<BR>');
                                SMTP.AppendToBody('<B>Times:</B>'+' '+FORMAT("Start time")+' '+'-' +FORMAT("End time"));
                                SMTP.AppendToBody('<BR><BR>Kind Regards,'+'<BR>E-BOARD ADMIN.<BR>'+'<BR>');
                                if not smtpEmail.Send(SMTP, Enum::"Email Scenario"::Default) then
                                    Error(GetLastErrorText());
                                MESSAGE('Email Sent successfully');
                                END;
                    end;
                }
                action(Action27)
                {
                    RunObject = page "Board Meeting Comments";
                    Caption = 'Meeting Comments';
                    RunPageLink = "Meeting Code" = field(No);
                    Promoted = true;
                    Visible = false;
                    PromotedIsBig = true;
                    Image = NewSum;
                }
            }
        }
    }

    var
        BoardMembers: Record "Board Meeting Attendance";
        CashMgt: Record "Cash Management Setup";
        SMTP: Codeunit "Email Message";
        smtpEmail: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        Body: Text[1024];
        Email1: Text[250];
        Email2: Text[250];
        CompInfo: Record "Company Information";
        Vend: Record Vendor;
        objPortalUser: Record portalusers;
        Username: Text;
        Password: Text;
        BoardMemb: Record "Board Of Directors";
        BoardMeeting: Record "Board Meetings1";
}

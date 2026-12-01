page 55003 "Board Meeting Card"
{
    Caption = 'Committee Meeting Card';
    SourceTable = "Board Meetings";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(No; No)
                {
                }
                field(Title; Title)
                {
                    Caption = 'Meeting Ref. No:';
                    Visible = false;
                    MultiLine = false;
                }
                field("Meeting group Code"; "Meeting group Code")
                {
                    Caption = 'Committee Meeting Code';
                }
                field("Meeting group"; "Meeting group")
                {
                    Caption = 'Commitee Meeting';
                }
                field("Meeting Type"; "Meeting Type")
                {
                }
                field(Description; Description)
                {
                    Caption = 'Board Meeting Category';
                    Visible = false;
                }
                field("Start date"; "Start date")
                {
                }
                field("Start time"; "Start time")
                {
                }
                field("End Date"; "End Date")
                {
                }
                field("End time"; "End time")
                {
                }
                field("Venue/Location"; "Venue/Location")
                {
                    Caption = 'Location';
                }
                field("Conference Venue"; "Conference Venue")
                {
                }
                field("Convened by"; "Convened by")
                {
                }
                field("Contact Tel. No"; "Contact Tel. No")
                {
                }
                field("Contact Email"; "Contact Email")
                {
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field("Meeting Status"; "Meeting Status")
                {
                }
                field(Published; Published)
                {
                    Editable = false;
                }
                field("Parking Arrangement"; "Parking Arrangement")
                {
                    Caption = 'Logistics Arrangements';
                }
                field("Access requirement"; "Access requirement")
                {
                }
            }
            part(Control35; "Agenda Lines")
            {
                SubPageLink = "Board Meeting No" = field(No);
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
                        IF CONFIRM('Are you sure you want to publish meeting No. '+No+' ?')=TRUE THEN
                        BEGIN
                          Published := TRUE;
                          Status := Status::Upcoming;
                          "Published By":=USERID;
                          "Date Published":=TODAY;
                          "Time Published":=TIME;
                          //TO-DO: For Developer, please insert code for sending group emails here

                          MODIFY;
                          MESSAGE('Published Successfully');


                        //notify board members
                        BoardMembers.RESET;
                        BoardMembers.SETRANGE("Meeting Code",No);
                        IF BoardMembers.FINDSET THEN BEGIN
                          REPEAT
                                  CashMgt.GET;
                                  IF CashMgt."Send Email Notification" = TRUE THEN
                                  BEGIN
                                    Email1:='';
                                    /*Body:='Your imprest application no. '+ Imprestheaders."No." + ' has been created from memo no. '+"No."+
                                    ' Kindly logon to Microsoft Dynamics NAV to confirm and send it for approval.';*/
                                    IF Vend.GET(BoardMembers."Member No") THEN
                                    Email1:=Vend."E-Mail";
                                   Email2:='erickdaudi@dynasoft.co.ke';
                                   //MESSAGE('Email 1%',Email1);
                                   IF Email1<>'' THEN BEGIN
                                    SMTP.Create(Email1, 'Meeting '+'No: '+No, 'Dear '+BoardMembers."Member Name"+',<BR><BR>'+
                                    'Your are Invited to attend Meeting no. '+ No + ', Starting on '+FORMAT("Start date")+ ' Time '+FORMAT("Start time")+ ' To Date '+FORMAT("End Date")
                                    + 'To Time '+FORMAT("End time")+' <BR><BR>', TRUE);
                                    SMTP.AppendToBody('<BR><BR>Location and Venue respectively shall be,'+' '+"Venue/Location"+' , '+ "Conference Venue"+'<BR>');
                                    SMTP.AppendToBody('<BR><BR>Kind Regards,'+'<BR><BR>NACOSTI.<BR>'+'<BR>');
                                    if not smtpEmail.Send(SMTP, Enum::"Email Scenario"::Default) then
                                        Error(GetLastErrorText());
                                    END;
                                  END;
                          UNTIL BoardMembers.NEXT=0;
                          END;
                        END;
                    end;
                }
                action("In Attendance")
                {
                    RunObject = page "Board Meeting In-Attendance";
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Add;
                    PromotedCategory = Process;
                }
                action(Action26)
                {
                    RunObject = page "Meeting Agenda";
                    Caption = 'Meeting Agenda';
                    RunPageLink = Description = field(No);
                    Promoted = true;
                    Visible = false;
                    PromotedIsBig = true;
                    Image = Agreement;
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
                group(Action32)
                {
                }
                action("Cancel Meeting")
                {
                    Promoted = true;
                    Visible = false;
                    Enabled = isCanceled;
                    PromotedIsBig = true;
                    Image = Cancel;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        IF CONFIRM('Are you sure you want to cancel meeting No. '+No+' ?') =TRUE THEN
                          BEGIN
                            IF BoardMeetings.GET(No) THEN BEGIN
                            BoardMeetings."Cancelled By":=USERID;
                            BoardMeetings."Date Cancelled":=TODAY;
                            BoardMeetings."Time Cancelled":=TIME;
                            BoardMeetings.Status := BoardMeetings.Status::Cancelled;
                            BoardMeetings.MODIFY;
                            MESSAGE('Cancelled Successfully');
                            END;
                        END;
                    end;
                }
                action("Completed Meeting")
                {
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = CheckList;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin

                        IF CONFIRM ('Are you sure you want to complete meeting No. '+No+' ?') =TRUE THEN
                          BEGIN
                            IF BoardMeetings.GET(No) THEN BEGIN
                              BoardMeetings."Completed By":=USERID;
                              BoardMeetings."Date Completed":=TODAY;
                              BoardMeetings."Time Completed":=TIME;
                              BoardMeetings.Status:=BoardMeetings.Status::Completed;
                              BoardMeetings.MODIFY;
                              MESSAGE('Completed successfully');
                              END;
                        END;
                    end;
                }
            }
        }
    }

    var
        BoardMeetings: Record "Board Meetings";
        isCanceled: Boolean;
        BoardMembers: Record "Board Meeting Attendance";
        CashMgt: Record "Cash Management Setup";
        SMTP: Codeunit "Email Message";
        smtpEmail: Codeunit Email;
        Body: Text[1024];
        Email1: Text[250];
        Email2: Text[250];
        CompInfo: Record "Company Information";
        Vend: Record Vendor;

    trigger OnOpenPage()
    begin
        IF Status = Status::Cancelled THEN
          isCanceled := FALSE
        ELSE IF Status = Status::Completed THEN
          isCanceled := FALSE
        ELSE
          isCanceled := TRUE;
    end;
}

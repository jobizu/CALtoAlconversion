page 55018 "Committee Recommendations"
{
    Caption = 'Committee Recommendations';
    DeleteAllowed = false;
    SourceTable = "Committee Recommendatio Header";
    PageType = List;
    CardPageId = "Committee Recomendations  Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Recommendation No"; "Recommendation No")
                {
                }
                field("Meeting Group"; "Meeting Group")
                {
                }
                field("Meeting Group Name"; "Meeting Group Name")
                {
                }
                field(Description; Description)
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Date of the Meeting"; "Date of the Meeting")
                {
                }
                field(Time; Time)
                {
                }
                field("No.Series"; "No.Series")
                {
                    Visible = false;
                }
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
                    RunPageLink = "Meeting Code" = field("No.Series");
                    Promoted = true;
                    Visible = false;
                    PromotedIsBig = true;
                    Image = Absence;
                    PromotedCategory = Process;
                }
                action("Publish the Meeting")
                {
                    Visible = false;

                    trigger OnAction()
                    begin
                        /*IF CONFIRM('Are you sure you want to publish meeting No. '+No+' ?')=TRUE THEN
                        BEGIN
                          Published := TRUE;
                          Status := Status::Upcoming;
                          "Published By":=USERID;
                          "Date Published":=TODAY;
                          "Time Published":=TIME;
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
                                    {Body:='Your imprest application no. '+ Imprestheaders."No." + ' has been created from memo no. '+"No."+
                                    ' Kindly logon to Microsoft Dynamics NAV to confirm and send it for approval.';}
                                    IF Vend.GET(BoardMembers."Member No") THEN
                                    Email1:=Vend."E-Mail";
                                   Email2:='erickdaudi@dynasoft.co.ke';
                                   //MESSAGE('Email 1%',Email1);
                                   IF Email1<>'' THEN BEGIN
                                    SMTP.CreateMessage('NACOSTI',Email2,
                                    Email1,'Meeting '+'No: '+No,
                                    'Dear '+BoardMembers."Member Name"+',<BR><BR>'+
                                    'Your are Invited to attend Meeting no. '+ No + ', Starting on '+FORMAT("Start date")+ ' Time '+FORMAT("Start time")+ ' To Date '+FORMAT("End Date")
                                    + 'To Time '+FORMAT("End time")+' <BR><BR>',TRUE);
                                    SMTP.AppendBody('<BR><BR>Location and Venue respectively shall be,'+' '+"Venue/Location"+' , '+ "Conference Venue"+'<BR>');
                                    SMTP.AppendBody('<BR><BR>Kind Regards,'+'<BR><BR>NACOSTI.<BR>'+'<BR>');
                                    SMTP.Send();
                                    END;
                                  END;
                          UNTIL BoardMembers.NEXT=0;
                          END;
                        END;
                        */
                    end;
                }
                action(Action26)
                {
                    RunObject = page "Meeting Agenda";
                    Caption = 'Meeting Agenda';
                    RunPageLink = Description = field("No.Series");
                    Promoted = true;
                    Visible = false;
                    PromotedIsBig = true;
                    Image = Agreement;
                }
                action(Action27)
                {
                    RunObject = page "Board Meeting Comments";
                    Caption = 'Meeting Comments';
                    RunPageLink = "Meeting Code" = field("No.Series");
                    Promoted = true;
                    Visible = false;
                    PromotedIsBig = true;
                    Image = NewSum;
                }
                // BC29: Report 'Missing Report 56005' is missing
                // action(Print)
                // {
                    // RunObject = report "Missing Report 56005";
                    // Ellipsis = true;
                    // Caption = '&Print';
                    // ToolTip = 'Prepare to print the document. The report request window for the document opens where you can specify what to include on the print-out.';
                    // ApplicationArea = Suite;
                    // Promoted = true;
                    // Image = Print;
                    // PromotedCategory = Process;

                    // trigger OnAction()
                    // var
                        // PurchaseHeader: Record "Purchase Header";
                    // begin
                    // end;
                // }
            }
        }
    }

    var
        BoardMembers: Record "Board Meeting Attendance";
        CashMgt: Record "Cash Management Setup";
        SMTP: Codeunit "Email Message";
        smtpEmail: Codeunit Email;
        Body: Text[1024];
        Email1: Text[250];
        Email2: Text[250];
        CompInfo: Record "Company Information";
        Vend: Record Vendor;
}

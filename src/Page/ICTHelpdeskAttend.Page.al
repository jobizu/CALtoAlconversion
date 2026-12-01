page 56078 "ICT Helpdesk Attend"
{
    SourceTable = "ICT Helpdesk";
    SourceTableView = where(Status = filter(Pending));
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Editable = false;
                field("Assigned To"; "Assigned To")
                {
                }
                field("Assigned Date"; "Assigned Date")
                {
                    Caption = 'Date';
                }
                field("Assigned Time"; "Assigned Time")
                {
                    Caption = 'Time';
                }
            }
            group("Part 1: User Information")
            {
                Editable = false;
                field("Job No."; "Job No.")
                {
                }
                field(Department; Department)
                {
                }
                field("Department Name"; "Department Name")
                {
                }
                field("Physical Station"; "Physical Station")
                {
                }
                field("Nature of Service"; "Nature of Service")
                {
                }
                field(EXT; EXT)
                {
                }
                field("Requesting Officer"; "Requesting Officer")
                {
                }
                field("Requesting Officer Name"; "Requesting Officer Name")
                {
                }
                field(Phone; Phone)
                {
                }
                field(Email; Email)
                {
                }
                field("Request Date"; "Request Date")
                {
                }
                field("Request Time"; "Request Time")
                {
                }
                field(Status; Status)
                {
                }
            }
            group("Part 2.1: Hardware Issues")
            {
                Editable = false;
                field("Computer not Starting up"; "Computer not Starting up")
                {
                }
                field("Keyboard, Mouse Failure"; "Keyboard, Mouse Failure")
                {
                }
                field("Printer Failure"; "Printer Failure")
                {
                }
                field("UPS Failure"; "UPS Failure")
                {
                }
                field("LCD /Monitor Failure"; "LCD /Monitor Failure")
                {
                }
                field("Storage Device Failure"; "Storage Device Failure")
                {
                }
                field("Hardware Installation"; "Hardware Installation")
                {
                }
                field("Others, specify HW"; "Others, specify HW")
                {
                }
            }
            group("Part 2.2: Software Issues")
            {
                Editable = false;
                field("Computer Running /Loading Slow"; "Computer Running /Loading Slow")
                {
                }
                field("Network Access Problems"; "Network Access Problems")
                {
                }
                field("Antivirus Inefficiency"; "Antivirus Inefficiency")
                {
                }
                field(Applications; Applications)
                {
                    Caption = 'Applications Software (MS Word, MS Excel, MS Access, MS PowerPoint etc)';
                }
                field("Software Installation"; "Software Installation")
                {
                }
                field("Others, specify SW"; "Others, specify SW")
                {
                }
            }
            group(Control6)
            {
                field(Diagnosis; Diagnosis)
                {
                }
                field("Action Taken"; "Action Taken")
                {
                }
                field("Attended By"; "Attended By")
                {
                    Visible = false;
                }
                field("Attended Date"; "Attended Date")
                {
                    Caption = 'Date';
                    Visible = false;
                }
                field("Attended Time"; "Attended Time")
                {
                    Caption = 'Time';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Close)
            {
                Promoted = true;
                Image = Close;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    IF CONFIRM('Are you sure you want to Close the ICT helpdesk issue?') =TRUE THEN
                    BEGIN
                      "Attended Date":=TODAY;
                      "Attended By":=UPPERCASE(USERID);
                      "Attended Time":=TIME;
                      Status:=Status::Closed;
                      MODIFY;
                    END;

                    //Notify the requester that the issue has been closed
                    // ObjComInfo.GET;
                    // SenderEmailAddress:=ObjComInfo."Administrator Email";
                    // SenderName:=COMPANYNAME;
                    // MESSAGE(COMPANYNAME);
                    // IF UserSetup.GET("Requesting Officer") THEN
                    // Recipient:=UserSetup."E-Mail";
                    // Subject:='ISSUE CLOSURE'+ ' '+"Job No.";
                    // Body:='Please note that the issue on the subject above has been resoved by'+ '  '+"Attended By";
                    // ObjNotify.FnSendEmail(SenderEmailAddress,SenderName,Recipient,Subject,Body);
                end;
            }
            action(Print)
            {
                Promoted = true;
                Image = Print;
                PromotedCategory = Process;

                trigger OnAction()
                begin

                    SETFILTER("Job No.","Job No.");
                    REPORT.RUN(56238,TRUE,TRUE,Rec);
                end;
            }
            action(Escalate)
            {
                Promoted = true;
                Image = Forecast;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    IF CONFIRM('Are you sure you want to escalate the ICT helpdesk issue?'+' '+"Job No.") =TRUE THEN
                    BEGIN
                      "Escalated By":=UPPERCASE(USERID);
                      "Escalated Date":=TODAY;
                      "Escalated Time":=TIME;
                      IF UserSetup.GET("Escalated By") THEN
                      "Escalated To":=UserSetup."Approver ID";
                      Status:=Status::Escalated;
                      MODIFY;
                    END;

                    //Notify the requester that the issue has been escalated
                     ObjComInfo.GET;
                     SenderEmailAddress:=ObjComInfo."Administrator Email";
                     SenderName:=COMPANYNAME;
                     //MESSAGE(COMPANYNAME);
                     IF UserSetup.GET("Requesting Officer") THEN
                     Recipient:=UserSetup."E-Mail";
                     Subject:='ISSUE ESCALATION'+ ' '+"Job No.";
                     Body:='Please note that the issue on the subject above has been escalatd to '+ '  '+"Escalated To";
                     ObjNotify.FnSendEmail(SenderEmailAddress,SenderName,Recipient,Subject,Body);
                end;
            }
        }
    }

    var
        ObjNotify: Codeunit "Insurance Notifications";
        SenderEmailAddress: Text[250];
        SenderName: Text[250];
        Recipient: Text[250];
        Subject: Text[250];
        Body: Text[250];
        ObjComInfo: Record "Company Information";
        UserSetup: Record "User Setup";
}

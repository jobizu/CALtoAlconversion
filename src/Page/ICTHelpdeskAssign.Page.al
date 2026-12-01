page 56077 "ICT Helpdesk Assign"
{
    SourceTable = "ICT Helpdesk";
    SourceTableView = where(Status = filter(Assigned));
    PageType = Card;

    layout
    {
        area(Content)
        {
            group("Part 1: User Information")
            {
                Editable = false;
                field("Job No."; "Job No.")
                {
                }
                field(Department; Department)
                {
                    Visible = false;
                }
                field("Department Name"; "Department Name")
                {
                    Visible = false;
                }
                field("Physical Station"; "Physical Station")
                {
                    Visible = false;
                }
                field("Nature of Service"; "Nature of Service")
                {
                    Visible = false;
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                    Caption = 'Region Name';
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                    Caption = 'Constituency Name';
                    Visible = false;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    Caption = 'Department Name';
                }
                field(EXT; EXT)
                {
                    Visible = false;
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
                Visible = false;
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
                Visible = false;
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
            group("Please describe the issue here")
            {
                Editable = false;
                field("HelpDesk Category"; "HelpDesk Category")
                {
                }
                field("Shared Inventory"; "Shared Inventory")
                {
                    Editable = false;
                }
                field("ICT Inventory"; "ICT Inventory")
                {
                    Caption = 'Asset Involved';
                    Visible = true;
                    Editable = false;
                }
                field("Description of the issue"; "Description of the issue")
                {
                    MultiLine = true;
                }
            }
            group(Control4)
            {
                Caption = 'Assigned';
                Enabled = true;
                Editable = false;
                field("Assigned To"; "Assigned To")
                {
                }
                field("Assigned Date"; "Assigned Date")
                {
                    Visible = false;
                    Editable = false;
                }
            }
            group(Control48)
            {
                Caption = 'Diagnosis';
                field("Action Taken"; "Action Taken")
                {
                    Caption = 'Describe the action taken to resolve the issue here';
                    MultiLine = true;
                    ShowMandatory = true;
                }
            }
            group(Control46)
            {
                Caption = 'Escalation Details';
                field("Ascalation Details"; "Ascalation Details")
                {
                    Caption = 'Escalation Details';
                }
                field("Escalated To"; "Escalated To")
                {
                }
                field("Escalated By"; "Escalated By")
                {
                    Visible = false;
                }
                field("Escalated Date"; "Escalated Date")
                {
                    Visible = false;
                }
                field("Escalated Time"; "Escalated Time")
                {
                    Visible = false;
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Assign)
            {
                Promoted = true;
                Visible = false;
                Image = Delegate;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    IF CONFIRM('Are you sure you want to assign the ICT helpdesk issue?'+' '+ "Job No.") =TRUE THEN
                    BEGIN
                      "Assigned Date":=TODAY;
                      "Assigned Time":=TIME;
                      Status:=Status::Assigned;
                      MODIFY;
                    END;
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
            action(Resolve)
            {
                Promoted = true;
                Image = Close;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    TESTFIELD("Action Taken");
                    IF CONFIRM('Are you sure you want to Close the ICT helpdesk issue?') =TRUE THEN
                    BEGIN
                      "Attended Date":=TODAY;
                      "Attended By":=UPPERCASE(USERID);
                      "Attended Time":=TIME;
                      Status:=Status::Resolved;
                      MODIFY;
                    END;

                    //Release the  Officer
                    Mapping.RESET;
                    Mapping.SETRANGE(Mapping.UserName,"Attended By");
                    Mapping.SETRANGE(Mapping."Help Desk Category","ICT Issue Category");
                    IF Mapping.FINDSET THEN BEGIN
                       Mapping.Assigned:=FALSE;
                       Mapping.MODIFY;
                      END;
                     //Release the  Officer

                    //Notify the requester that the issue has been closed
                     ObjComInfo.GET;
                     SenderEmailAddress:=ObjComInfo."Administrator Email";
                     SenderName:=COMPANYNAME;
                     IF UserSetup.GET("Requesting Officer") THEN
                     Recipient:=UserSetup."E-Mail";
                     Subject:='Issue Resolved'+ ' '+"Job No.";
                     Body:='Please note that the issue on the subject above has been resolved by'+ '  '+"Attended By"+ 'and shall be closed after 24 hours. Kinldy login to the system and confirm.';
                     ObjNotify.FnSendEmail(SenderEmailAddress,SenderName,Recipient,Subject,Body);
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
                      "Assigned To":="Assigned To";
                       //"Assigned To":="Escalated To";
                       Status:=Status::Escalated;
                      MODIFY(TRUE);
                     END;

                    //Notify the requester that the issue has been escalated
                     ObjComInfo.GET;
                     SenderEmailAddress:=ObjComInfo."Administrator Email";
                     SenderName:=COMPANYNAME;
                     IF UserSetup.GET("Requesting Officer") THEN
                     Recipient:=UserSetup."E-Mail";
                     Subject:='ICT ISSUE ESCALATION'+ ' '+"Job No.";
                     Body:='Please note that the issue on the subject above has been escalatd to '+ '  '+"Escalated To";
                     ObjNotify.FnSendEmail(SenderEmailAddress,SenderName,Recipient,Subject,Body);

                    //Notify the Escalted To that the issue has been escalated
                     ObjComInfo.GET;
                     SenderEmailAddress:=ObjComInfo."Administrator Email";
                     SenderName:=COMPANYNAME;
                     IF UserSetup.GET("Escalated To") THEN
                     Recipient:=UserSetup."E-Mail";
                     Subject:='ICT ISSUE ESCALATION'+ ' '+"Job No.";
                     Body:='Please note that the issue on the subject above has been escalatd to you by'+' '+"Assigned To";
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
        ICTHelpdesk: Record "ICT Helpdesk";
        Mapping: Record "ICT Officers Category Mapping";
}

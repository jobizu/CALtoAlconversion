page 56080 "ICT Helpdesk Historyyy"
{
    Editable = true;
    InsertAllowed = false;
    DeleteAllowed = false;
    SourceTable = "ICT Helpdesk";
    SourceTableView = where(Status = filter(Closed));
    PageType = Card;

    layout
    {
        area(Content)
        {
            group("Part 1: User Information.")
            {
                Editable = true;
                field("Job No."; "Job No.")
                {
                    Editable = false;
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                    Caption = 'Region Name';
                    Editable = false;
                }
                field("Region Name"; "Region Name")
                {
                    Visible = false;
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                    Caption = 'Constituency Name';
                    Visible = false;
                    Editable = false;
                }
                field("Constituency Name"; "Constituency Name")
                {
                    Visible = false;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    Caption = 'Department Name';
                    Editable = false;
                }
                field("Department Name"; "Department Name")
                {
                    Visible = false;
                }
                field("Requesting Officer"; "Requesting Officer")
                {
                    Editable = false;
                }
                field("Requesting Officer Name"; "Requesting Officer Name")
                {
                    Editable = false;
                }
                field(Phone; Phone)
                {
                    Editable = false;
                }
                field(Email; Email)
                {
                    Editable = false;
                }
                field("Request Date"; "Request Date")
                {
                    Editable = false;
                }
                field("Request Time"; "Request Time")
                {
                    Editable = false;
                }
                field("ICT Issue Category"; "ICT Issue Category")
                {
                    Editable = false;
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field("Requester Feedback"; "Requester Feedback")
                {
                    Visible = false;
                    ShowMandatory = false;
                }
            }
            group("Part 2:1 Hardware Issues")
            {
                Visible = false;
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
            group("Part 2:2 Software Issues")
            {
                Visible = false;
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
            group("Please describe the issue here:")
            {
                Editable = false;
                field("HelpDesk Category"; "HelpDesk Category")
                {
                }
                field("ICT Inventory"; "ICT Inventory")
                {
                }
                field("ICT Inventory Name"; "ICT Inventory Name")
                {
                }
                field("Description of the issue"; "Description of the issue")
                {
                    MultiLine = true;
                    ShowMandatory = true;
                }
            }
            group(Control46)
            {
                Caption = 'Assigned';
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
            group(Control50)
            {
                Caption = 'Diagnosis';
                field("Action Taken"; "Action Taken")
                {
                    Editable = false;
                }
                field("Attended By"; "Attended By")
                {
                    Editable = false;
                }
                field("Attended Date"; "Attended Date")
                {
                    Editable = false;
                }
                field("Attended Time"; "Attended Time")
                {
                    Editable = false;
                }
            }
            group(Control43)
            {
                Caption = 'Escalation Details';
                Editable = false;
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
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
        }
    }

    var
        Employee: Record Employee;
        Body: Text[250];
        SMTP: Codeunit "Email Message";
        smtpEmail: Codeunit Email;
        Email2: Text[250];
        CInfo: Record "Company Information";
        Category: Record "ICT Helpdesk Category";
        Mapping: Record "ICT Officers Category Mapping";
        UserSetup: Record "User Setup";

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Status := Status::Open;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        VALIDATE("Job No.");
    end;
}

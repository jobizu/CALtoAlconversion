page 56079 "ICT Helpdesk History"
{
    SourceTable = "ICT Helpdesk";
    SourceTableView = where(Status = filter(Resolved));
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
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
                    RowSpan = 3;
                }
            }
            group("Part 2.2: Software Issues")
            {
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
                    RowSpan = 3;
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
                }
                field("Attended Date"; "Attended Date")
                {
                    Caption = 'Date';
                }
                field("Attended Time"; "Attended Time")
                {
                    Caption = 'Time';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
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
        }
    }
}

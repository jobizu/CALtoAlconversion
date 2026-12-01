page 65048 "Grant Admin Tasks Card"
{
    SourceTable = "Grant Admin Tasks";
    SourceTableView = where("Source Document Type" = const("Grant Application"));
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("No."; "No.")
                {
                    Editable = false;
                }
                field("Source Document Type"; "Source Document Type")
                {
                    Enabled = false;
                }
                field("Sourec Document No."; "Sourec Document No.")
                {
                }
                field("Grant Admin Team Code"; "Grant Admin Team Code")
                {
                }
                field("Team Name"; "Team Name")
                {
                }
                field("Researcher No"; "Researcher No")
                {
                    Editable = false;
                }
                field("Research Center"; "Research Center")
                {
                }
                field("Contact No."; "Contact No.")
                {
                }
                field("Task Type"; "Task Type")
                {
                }
                field(Date; Date)
                {
                }
                field(Status; Status)
                {
                }
                field(Priority; Priority)
                {
                }
                field("Research Program"; "Research Program")
                {
                }
                field("Contact Name"; "Contact Name")
                {
                }
                field(Description; Description)
                {
                }
                field(Closed; Closed)
                {
                }
                field("Date Closed"; "Date Closed")
                {
                }
                field(Comment; Comment)
                {
                }
                field("Research Center Description"; "Research Center Description")
                {
                }
                field("Program Description"; "Program Description")
                {
                }
                field("Contact Company No"; "Contact Company No")
                {
                }
                field("Contact Company Name"; "Contact Company Name")
                {
                }
                field(Recurring; Recurring)
                {
                }
                field("Recurring Date Interval"; "Recurring Date Interval")
                {
                }
                field("Calc. Due Date From"; "Calc. Due Date From")
                {
                }
                field("Application Title"; "Application Title")
                {
                }
                field("Start Time"; "Start Time")
                {
                }
                field(Duration; Duration)
                {
                }
                field("Last Date Modified"; "Last Date Modified")
                {
                }
                field("Last Time Modified"; "Last Time Modified")
                {
                }
                field("All Day Event"; "All Day Event")
                {
                }
                field(Location; Location)
                {
                }
                field("Unit Cost (LCY)"; "Unit Cost (LCY)")
                {
                }
                field("Completed By"; "Completed By")
                {
                }
                field("Ending Date"; "Ending Date")
                {
                }
                field("Reminder Due Date Formular"; "Reminder Due Date Formular")
                {
                }
                field("Reminder Due Date"; "Reminder Due Date")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control42; Outlook)
            {
            }
            systempart(Control43; Notes)
            {
            }
            systempart(Control44; MyNotes)
            {
            }
            systempart(Control45; Links)
            {
            }
        }
    }

    trigger OnOpenPage()
    begin
        "Source Document Type":="Source Document Type"::"Grant Application";
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Source Document Type":="Source Document Type"::"Grant Application";
    end;
}

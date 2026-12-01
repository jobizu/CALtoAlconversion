page 56041 "Court Attendance Return Card"
{
    DeleteAllowed = false;
    SourceTable = "Document registration";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Entry No"; "Entry No")
                {
                }
                field("Document Date"; "Document Date")
                {
                    Editable = true;
                }
                field("Registration Entry No"; "Registration Entry No")
                {
                }
                field("Before Type"; "Before Type")
                {
                }
                field("Before Name"; "Before Name")
                {
                }
                field("Prosecutor No."; "Prosecutor No.")
                {
                }
                field("Court Attendance Date"; "Court Attendance Date")
                {
                }
                field("Start time"; "Start time")
                {
                }
                field("End Time"; "End Time")
                {
                }
                field("Exhibit produced in court"; "Exhibit produced in court")
                {
                }
                field("Outcome of Proceedings"; "Outcome of Proceedings")
                {
                }
                field("Next Court Date"; "Court Date")
                {
                }
                field("Next Cause of Action"; "Next Cause of Action")
                {
                }
                field("Accused Counsel"; "Accused Counsel")
                {
                }
                field("Intrested Party Counsel"; "Intrested Party Counsel")
                {
                }
                field("Nature Of Application"; "Nature Of Application")
                {
                }
                field("Case ID"; "Case ID")
                {
                }
                field("Case Title"; "Case Title")
                {
                }
                field("Court Rank"; "Court Rank")
                {
                }
                field("Court Station"; "Court Station")
                {
                }
                field("Accused Name"; "Accused Name")
                {
                }
                field("Date Created"; "Date Created")
                {
                }
                field("Time Created"; "Time Created")
                {
                }
                field("Created By"; "Created By")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control20; Outlook)
            {
            }
            systempart(Control21; Links)
            {
            }
            systempart(Control22; Notes)
            {
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        RegistrationType:=RegistrationType::"Return"
    end;
}

page 56040 "Court Attendance Returns"
{
    DeleteAllowed = false;
    SourceTable = "Document registration";
    SourceTableView = where(RegistrationType = const("Return"));
    PageType = List;
    CardPageId = "Court Attendance Return Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Entry No"; "Entry No")
                {
                    Editable = false;
                }
                field("Registration Entry No"; "Registration Entry No")
                {
                }
                field("Case ID"; "Case ID")
                {
                }
                field("Document Date"; "Document Date")
                {
                }
                field("Next Court Date"; "Court Date")
                {
                }
                field("Prosecutor No."; "Prosecutor No.")
                {
                }
                field("Next Cause of Action"; "Next Cause of Action")
                {
                }
                field("Court Attendance Date"; "Court Attendance Date")
                {
                    Caption = 'Court Attendance Date';
                }
                field("Start time"; "Start time")
                {
                }
                field("End Time"; "End Time")
                {
                }
                field("Before Type"; "Before Type")
                {
                }
                field("Before Name"; "Before Name")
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
            systempart(Control21; Notes)
            {
            }
            systempart(Control22; Links)
            {
            }
        }
    }
}

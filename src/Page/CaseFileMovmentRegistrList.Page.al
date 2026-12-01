page 56042 "CaseFile Movment Registr List"
{
    DeleteAllowed = false;
    SourceTable = "Case File Movement Register";
    PageType = List;
    CardPageId = "Case file Movement register";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field("Movement Reason Code"; "Movement Reason Code")
                {
                }
                field("Movement Reason"; "Movement Reason")
                {
                }
                field("Case ID"; "Case ID")
                {
                }
                field("Source Type"; "Source Type")
                {
                }
                field("Source No"; "Source No")
                {
                }
                field("Destination Type"; "Destination Type")
                {
                }
                field("Destination No"; "Destination No")
                {
                }
                field("Transaction Date"; "Transaction Date")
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
            systempart(Control16; Outlook)
            {
            }
            systempart(Control17; Notes)
            {
            }
            systempart(Control18; Links)
            {
            }
        }
    }
}

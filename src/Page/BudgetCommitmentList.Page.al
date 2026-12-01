page 57043 "Budget Commitment List"
{
    SourceTable = "Budget Commitment";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Entry No."; "Entry No.")
                {
                }
                field("Account No."; "Account No.")
                {
                }
                field("Account Name"; "Account Name")
                {
                }
                field("Budgeted Amount"; "Budgeted Amount")
                {
                }
                field("Commited Amount PRN"; "Commited Amount PRN")
                {
                }
                field("Commited Amount Imprest"; "Commited Amount Imprest")
                {
                }
                field("Commited Amount Orders"; "Commited Amount Orders")
                {
                }
                field("Committed Invoices"; "Committed Invoices")
                {
                }
                field("Budget Name"; "Budget Name")
                {
                }
                field("Budget Start Date"; "Budget Start Date")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control13; Notes)
            {
            }
            systempart(Control14; Links)
            {
            }
        }
    }
}

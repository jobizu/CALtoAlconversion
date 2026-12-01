page 57050 "Imprest Voucher Lines"
{
    SourceTable = "Imprest Voucher Lines";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Account Type"; "Account Type")
                {
                    Lookup = true;
                    DrillDown = true;
                }
                field("Account No."; "Account No.")
                {
                    Lookup = true;
                    DrillDown = true;
                }
                field("Account Name"; "Account Name")
                {
                }
                field(Amount; Amount)
                {
                }
                field("Imprest Subsistence"; "Imprest Subsistence")
                {
                }
                field("Imprest Transport"; "Imprest Transport")
                {
                }
                field("Imprest Fuel"; "Imprest Fuel")
                {
                }
                field("Imprest Casuals"; "Imprest Casuals")
                {
                }
                field("Imprest Other Costs"; "Imprest Other Costs")
                {
                }
                field("Vote Item"; "Vote Item")
                {
                }
                field("Vote Amount"; "Vote Amount")
                {
                }
                field("Actual to Date"; "Actual to Date")
                {
                }
                field(Commitments; Commitments)
                {
                }
                field("Vote Item Desc."; "Vote Item Desc.")
                {
                }
                field("Available Funds"; "Available Funds")
                {
                }
            }
        }
    }
}

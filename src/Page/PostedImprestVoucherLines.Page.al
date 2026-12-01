page 57071 "Posted Imprest Voucher Lines"
{
    Editable = false;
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
                    DrillDown = true;
                    DrillDownPageId = "Employee List";
                }
                field("Account Name"; "Account Name")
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
            }
        }
    }
}

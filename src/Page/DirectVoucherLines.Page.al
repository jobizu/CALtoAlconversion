page 57096 "Direct Voucher Lines"
{
    SourceTable = "Receipt Lines1";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Account Type"; "Account Type")
                {
                }
                field("Account No."; "Account No.")
                {
                }
                field("Account Name"; "Account Name")
                {
                }
                field(Description; Description)
                {
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field("Conversion Rate"; "Conversion Rate")
                {
                }
                field(Amount; Amount)
                {
                }
                field("Amount LCY"; "Amount LCY")
                {
                    Editable = false;
                }
                field("Applies to ID"; "Applies to ID")
                {
                    Visible = false;
                }
                field("Applies to Doc. No"; "Applies to Doc. No")
                {
                    Visible = false;
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                    Visible = false;
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                }
                field("Shortcut Dimension 3 Code"; "Shortcut Dimension 3 Code")
                {
                    Visible = false;
                }
            }
        }
    }
}

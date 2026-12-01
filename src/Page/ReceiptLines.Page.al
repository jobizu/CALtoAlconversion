page 57066 "Receipt Lines"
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
                field(Amount; Amount)
                {
                }
                field("Applies to ID"; "Applies to ID")
                {
                    Visible = false;
                }
                field("Applies to Doc. No"; "Applies to Doc. No")
                {
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                }
                field("Shortcut Dimension 3 Code"; "Shortcut Dimension 3 Code")
                {
                    Visible = false;
                }
                field("Currency Code"; "Currency Code")
                {
                }
            }
        }
    }
}

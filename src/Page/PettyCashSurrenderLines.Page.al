page 57068 "Petty Cash Surrender Lines"
{
    SourceTable = "Petty Cash Lines";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Account Type"; "Account Type")
                {
                    Editable = false;
                }
                field("Account No"; "Account No")
                {
                }
                field("Account Name"; "Account Name")
                {
                    Editable = false;
                }
                field(Description; Description)
                {
                    Visible = false;
                }
                field(Amount; Amount)
                {
                    Editable = false;
                }
                field("Actual Spent"; "Actual Spent")
                {
                }
                field("Receipt No."; "Receipt No.")
                {
                }
                field("Cash Receipt Amount"; "Cash Receipt Amount")
                {
                    Editable = false;
                }
                field("Remaining Amount"; "Remaining Amount")
                {
                    Editable = false;
                }
            }
        }
    }
}

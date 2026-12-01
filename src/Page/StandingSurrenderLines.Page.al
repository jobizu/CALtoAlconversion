page 57161 "Standing Surrender Lines"
{
    SourceTable = "PV Lines";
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
                field("Account No"; "Account No")
                {
                    Caption = 'Account No.';
                }
                field("Account Name"; "Account Name")
                {
                }
                field(Amount; Amount)
                {
                }
                field("Reference No"; "Reference No")
                {
                    Visible = false;
                }
                field(Description; Description)
                {
                    Visible = false;
                }
            }
        }
    }
}

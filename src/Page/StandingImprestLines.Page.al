page 57150 "Standing Imprest Lines"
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
                    Caption = 'Transfer To';
                }
                field("Account Name"; "Account Name")
                {
                }
                field(Amount; Amount)
                {
                }
            }
        }
    }

    trigger OnInit()
    begin
        "Account Type":="Account Type"::"Bank Account";
    end;

    trigger OnOpenPage()
    begin
        "Account Type":="Account Type"::"Bank Account";
    end;
}

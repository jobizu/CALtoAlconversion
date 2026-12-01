page 57060 "Bank Transfer Lines"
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
                field("Net Amount"; "Net Amount")
                {
                }
                field(Amount1; Amount1)
                {
                }
            }
        }
    }
}

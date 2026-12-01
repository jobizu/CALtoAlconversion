page 57080 "Advance Types"
{
    Editable = false;
    Caption = 'Advance Types';
    SourceTable = "Receipts and Payment Types1";
    PageType = List;
    CardPageId = AdvanceType;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Account Type"; "Account Type")
                {
                }
                field("G/L Account"; "G/L Account")
                {
                }
                field("Appear on Imprest?"; "Appear on Imprest?")
                {
                }
            }
        }
    }
}

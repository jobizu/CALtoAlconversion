page 75082 "Specifications Voucher Line"
{
    SourceTable = Item;
    SourceTableView = where("Bill Item Group Code" = filter(<> ''), Description = filter(<> ''));
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                }
                field("Bill Item Group Code"; "Bill Item Group Code")
                {
                }
                field("Base Unit of Measure"; "Base Unit of Measure")
                {
                }
                field(Quantity; Quantity)
                {
                }
                field("Amount Excl. VAT"; "Amount Excl. VAT")
                {
                }
            }
        }
    }
}

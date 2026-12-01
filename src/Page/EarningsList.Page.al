page 69020 "Earnings List"
{
    Editable = false;
    SourceTable = EarningsX;
    PageType = List;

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
                field("Pay Type"; "Pay Type")
                {
                }
                field(Taxable; Taxable)
                {
                }
                field("Calculation Method"; "Calculation Method")
                {
                }
                field("Flat Amount"; "Flat Amount")
                {
                }
                field(Percentage; Percentage)
                {
                }
                field("Total Amount"; "Total Amount")
                {
                }
                field("Reduces Tax"; "Reduces Tax")
                {
                }
                field("Show on Report"; "Show on Report")
                {
                }
                field("Earning Type"; "Earning Type")
                {
                }
                field("Applies to All"; "Applies to All")
                {
                }
                field("Show on Master Roll"; "Show on Master Roll")
                {
                }
                field(Block; Block)
                {
                }
                field("Basic Pay Arrears"; "Basic Pay Arrears")
                {
                }
                field("Negative Earning"; "Negative Earning")
                {
                }
                field("Show No.of Days"; "Show No.of Days")
                {
                }
                field("KRA Classification"; "KRA Classification")
                {
                }
                field("Fluctuation Type"; "Fluctuation Type")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000023; Notes)
            {
            }
            systempart(Control1000000024; MyNotes)
            {
            }
            systempart(Control1000000025; Links)
            {
            }
        }
    }
}

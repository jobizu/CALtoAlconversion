page 75087 "Vendor Audited Income Statemen"
{
    Caption = 'Vendor Audited Income Statement';
    SourceTable = "Vendor Audited Income Statemen";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Audit Year Code Reference"; "Audit Year Code Reference")
                {
                }
                field("Total Revenue (LCY)"; "Total Revenue (LCY)")
                {
                }
                field("Total COGS (LCY)"; "Total COGS (LCY)")
                {
                }
                field("Gross Margin (LCY)"; "Gross Margin (LCY)")
                {
                }
                field("Total Operating Expenses (LCY)"; "Total Operating Expenses (LCY)")
                {
                }
                field("Operating Income/EBIT (LCY)"; "Operating Income/EBIT (LCY)")
                {
                }
                field("Other Non-operating Re/Exp LCY"; "Other Non-operating Re/Exp LCY")
                {
                }
                field("Interest Expense (LCY)"; "Interest Expense (LCY)")
                {
                }
                field("Income Before Taxes (LCY)"; "Income Before Taxes (LCY)")
                {
                }
                field("Income Tax Expense (LCY)"; "Income Tax Expense (LCY)")
                {
                }
                field("Net Income from Ops  (LCY)"; "Net Income from Ops  (LCY)")
                {
                }
                field("Below-the-line Items (LCY)"; "Below-the-line Items (LCY)")
                {
                }
                field("Net Income"; "Net Income")
                {
                }
            }
        }
    }
}

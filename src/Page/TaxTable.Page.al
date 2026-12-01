page 69001 "Tax Table"
{
    SourceTable = BracketsX;
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Table Code"; "Table Code")
                {
                }
                field("Tax Band"; "Tax Band")
                {
                }
                field("Taxable Amount"; "Taxable Amount")
                {
                }
                field(Percentage; Percentage)
                {
                }
                field("Lower Limit"; "Lower Limit")
                {
                }
                field("Upper Limit"; "Upper Limit")
                {
                }
                field(Amount; Amount)
                {
                }
                field("From Date"; "From Date")
                {
                }
                field("End Date"; "End Date")
                {
                }
            }
        }
    }
}

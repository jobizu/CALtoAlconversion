page 75109 "Tender Security Close Code"
{
    SourceTable = "Tender Security Close Code";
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
                field("Security Type"; "Security Type")
                {
                }
                field("Close Type"; "Close Type")
                {
                }
                field(Description; Description)
                {
                }
                field("No. of Transactions"; "No. of Transactions")
                {
                    ToolTip = 'Determines the No. of Forfeiture and Release transactions done for the bid & performance securities';
                }
                field(Blocked; Blocked)
                {
                }
            }
        }
    }
}

page 65054 "Grant Budget Summary List"
{
    SourceTable = "Grant Budget Summary";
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
                field("Budget Currency"; "Budget Currency")
                {
                }
                field("Budget Amount"; "Budget Amount")
                {
                }
                field("Budget Amount(LCY)"; "Budget Amount(LCY)")
                {
                }
            }
        }
    }
}

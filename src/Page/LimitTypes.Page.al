page 59033 "Limit Types"
{
    SourceTable = "Limit Types";
    PageType = List;
    CardPageId = "Limit Types Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Lower Limit"; "Lower Limit")
                {
                }
                field("Upper Limit"; "Upper Limit")
                {
                }
            }
        }
    }
}

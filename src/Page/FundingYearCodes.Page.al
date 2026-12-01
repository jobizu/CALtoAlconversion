page 65079 "Funding Year Codes"
{
    SourceTable = "Funding Year Codes";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Year Code"; "Year Code")
                {
                }
                field(Description; Description)
                {
                }
            }
        }
    }
}

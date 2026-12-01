page 69514 "Case Details"
{
    SourceTable = "Case Details";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Case No"; "Case No")
                {
                }
                field("Case Type"; "Case Type")
                {
                }
                field("Case Details"; "Case Details")
                {
                }
            }
        }
    }
}

page 56226 "Rating Lines"
{
    SourceTable = "Departmental Objectives Lines";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Description; Description)
                {
                }
                field(Rating; Rating)
                {
                }
                field("Rating %"; "Rating %")
                {
                }
            }
        }
    }
}

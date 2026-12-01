page 75117 "BoQ Template Work Category"
{
    SourceTable = "BoQ Template Work Category";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("BoQ Template Code"; "BoQ Template Code")
                {
                }
                field("Works Category Code"; "Works Category Code")
                {
                }
                field(Description; Description)
                {
                }
            }
        }
    }
}

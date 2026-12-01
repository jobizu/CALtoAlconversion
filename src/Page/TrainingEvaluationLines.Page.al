page 69226 "Training Evaluation Lines"
{
    SourceTable = "Training Evaluation Lines";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Evaluation Area"; "Evaluation Area")
                {
                }
                field(Rating; Rating)
                {
                }
            }
        }
    }
}

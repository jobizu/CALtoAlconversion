page 59073 "SubActivity Matrix"
{
    SourceTable = "Subactivity Matrix";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Activity Code"; "Activity Code")
                {
                }
                field(Subactivity; Subactivity)
                {
                }
            }
        }
    }
}

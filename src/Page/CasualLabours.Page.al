page 57105 "Casual Labours"
{
    SourceTable = "Casual Labours";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("National ID Number of casual"; "Resource No.")
                {
                }
                field(Name; Name)
                {
                }
                field(Type; "Work Type")
                {
                }
                field("No. of Days"; "No. of Days")
                {
                }
                field(Rate; Rate)
                {
                }
                field(Amount; Amount)
                {
                }
                field(Activity; Activity)
                {
                }
            }
        }
    }
}

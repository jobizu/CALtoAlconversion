page 56084 "Tracks Other Persons"
{
    SourceTable = "Track Other Persons";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Name; Name)
                {
                }
                field("Id Number"; "Id Number")
                {
                }
                field(Role; Role)
                {
                }
            }
        }
    }
}

page 59005 "Vehicle Make List"
{
    DeleteAllowed = false;
    SourceTable = "Vehicle Make";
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
                field(Description; Description)
                {
                }
            }
        }
    }
}

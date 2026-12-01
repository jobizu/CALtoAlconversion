page 59004 "Vehicle Model List"
{
    DeleteAllowed = false;
    SourceTable = "Vehicle Model";
    PageType = List;
    CardPageId = "Vehicle Model Card";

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

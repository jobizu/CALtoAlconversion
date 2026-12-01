page 75080 "Bill Item Group"
{
    SourceTable = "Item Category";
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

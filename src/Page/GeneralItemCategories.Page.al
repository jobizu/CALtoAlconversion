page 70120 "General Item Categories"
{
    SourceTable = "General Item Categories";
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
                field("Item No"; "Item No")
                {
                }
            }
        }
    }
}

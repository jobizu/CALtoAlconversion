page 56021 "Copyright Sub-Categories Setup"
{
    SourceTable = "Copyright Works Sub-Categories";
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
                field("Category Code"; "Category Code")
                {
                }
                field(Description; Description)
                {
                }
            }
        }
    }
}

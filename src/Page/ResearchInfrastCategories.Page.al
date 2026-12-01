page 65008 "Research Infrast Categories"
{
    SourceTable = "Research Infrust Categories";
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
                field(Category; Category)
                {
                }
                field(Blocked; Blocked)
                {
                }
            }
        }
    }
}

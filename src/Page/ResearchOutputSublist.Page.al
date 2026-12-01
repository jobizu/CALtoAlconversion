page 65016 "Research Output Sublist"
{
    Editable = false;
    SourceTable = "Research Output Subcategories";
    PageType = List;
    CardPageId = "Research Output SubCard";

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
                field(Descriptions; Descriptions)
                {
                }
                field(Blocked; Blocked)
                {
                }
            }
        }
    }
}

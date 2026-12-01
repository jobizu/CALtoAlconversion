page 56116 "ICT Category List"
{
    SourceTable = "ICT Helpdesk Category";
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
                field("Category Head"; "Category Head")
                {
                }
                field("Expected Duration"; "Expected Duration")
                {
                }
            }
        }
    }
}

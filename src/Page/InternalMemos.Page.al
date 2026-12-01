page 56065 "Internal Memos"
{
    SourceTable = "Internal Memos";
    PageType = List;
    CardPageId = "Internal Memo";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field(RE; RE)
                {
                }
                field("Employee UserID"; "Employee UserID")
                {
                }
                field(From; From)
                {
                }
                field("To CEO"; "To CEO")
                {
                }
                field(Through; Through)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control10; Notes)
            {
            }
        }
    }
}

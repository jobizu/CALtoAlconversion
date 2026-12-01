page 65021 "Research Authorship List"
{
    Editable = false;
    SourceTable = "Research Output Authorship";
    PageType = List;
    CardPageId = "Research Authorship Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Research Output Id"; "Research Output Id")
                {
                }
                field("Author No"; "Author No")
                {
                }
                field("Author Name"; "Author Name")
                {
                }
                field("Author Contribution(%)"; "Author Contribution(%)")
                {
                }
                field("Author Category"; "Author Category")
                {
                }
            }
        }
    }
}

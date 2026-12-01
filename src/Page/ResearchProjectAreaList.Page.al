page 65012 "Research Project Area List"
{
    Editable = false;
    SourceTable = "Research Project Area";
    PageType = List;
    CardPageId = "Research Project Area Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field("Research Program ID"; "Research Program ID")
                {
                }
                field("Program Name"; "Program Name")
                {
                }
                field("Project Area Description"; "Project Area Description")
                {
                }
                field(Blocked; Blocked)
                {
                }
            }
        }
    }
}

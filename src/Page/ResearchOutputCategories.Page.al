page 65014 "Research Output Categories"
{
    Editable = false;
    SourceTable = "Research Output Categories";
    PageType = List;
    CardPageId = "Research Output Category Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(code; code)
                {
                }
                field(Description; Description)
                {
                }
                field(Blocked; Blocked)
                {
                }
            }
        }
    }
}

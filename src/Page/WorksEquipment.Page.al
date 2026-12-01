page 75101 "Works Equipment"
{
    SourceTable = "Works Equipment Type";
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
                field("Equipment Category"; "Equipment Category")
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

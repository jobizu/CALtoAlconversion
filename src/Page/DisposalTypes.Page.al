page 70118 "Disposal Types"
{
    SourceTable = "Disposal Types";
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
                field(Blocked; Blocked)
                {
                }
            }
        }
    }
}

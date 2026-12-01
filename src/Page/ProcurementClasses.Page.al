page 70012 "Procurement Classes"
{
    SourceTable = "Procurement Classes";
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
            }
        }
    }
}

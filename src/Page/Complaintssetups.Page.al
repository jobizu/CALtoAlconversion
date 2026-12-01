page 56030 "Complaints set-ups"
{
    SourceTable = "Complaints set-ups";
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
                field(Type; Type)
                {
                }
                field(Description; Description)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control7; Outlook)
            {
            }
            systempart(Control8; Notes)
            {
            }
            systempart(Control9; Links)
            {
            }
        }
    }
}

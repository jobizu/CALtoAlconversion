page 69180 "Disciplinary Cases"
{
    SourceTable = "Disciplinary Cases";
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
                field(Rating; Rating)
                {
                }
                field(Comments; Comments)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000007; Links)
            {
            }
            systempart(Control1000000008; MyNotes)
            {
            }
            systempart(Control1000000009; Notes)
            {
            }
            systempart(Control1000000010; Outlook)
            {
            }
        }
    }
}

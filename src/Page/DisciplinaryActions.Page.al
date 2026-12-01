page 69179 "Disciplinary Actions"
{
    SourceTable = "Disciplinary Actions";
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
                field(Terminate; Terminate)
                {
                }
                field(Document; Document)
                {
                }
                field(Comments; Comments)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000008; Links)
            {
            }
            systempart(Control1000000009; MyNotes)
            {
            }
            systempart(Control1000000010; Notes)
            {
            }
            systempart(Control1000000011; Outlook)
            {
            }
        }
    }
}

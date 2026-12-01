page 69129 "HR Relative"
{
    SourceTable = "HR Relative";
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
                field(Relationship; Relationship)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000005; Links)
            {
            }
            systempart(Control1000000006; MyNotes)
            {
            }
            systempart(Control1000000007; Notes)
            {
            }
            systempart(Control1000000008; Outlook)
            {
            }
        }
    }
}

page 69139 "Confidential Info"
{
    SourceTable = "Confidential Information";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Confidential Code"; "Confidential Code")
                {
                }
                field(Description; Description)
                {
                }
                field(Comment; Comment)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000007; Notes)
            {
            }
            systempart(Control1000000008; MyNotes)
            {
            }
            systempart(Control1000000009; Links)
            {
            }
        }
    }
}

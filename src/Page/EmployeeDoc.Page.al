page 69149 "Employee Doc"
{
    SourceTable = "Document Link";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Document Description"; "Document Description")
                {
                }
                field(Attachement; Attachement)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000005; Notes)
            {
            }
            systempart(Control1000000006; MyNotes)
            {
            }
            systempart(Control1000000007; Links)
            {
            }
        }
    }
}

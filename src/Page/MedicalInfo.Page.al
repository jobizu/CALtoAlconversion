page 69141 "Medical Info"
{
    SourceTable = "Medical History";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Description; Description)
                {
                }
                field(Results; Results)
                {
                }
                field(Date; Date)
                {
                }
                field(Remarks; Remarks)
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

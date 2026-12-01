page 69124 Responsibilities
{
    SourceTable = "Job Responsibilities Lines";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Date; Date)
                {
                }
                field(Responsibility; Responsibility)
                {
                }
                field(Remarks; Remarks)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000006; Notes)
            {
            }
            systempart(Control1000000007; MyNotes)
            {
            }
            systempart(Control1000000008; Links)
            {
            }
        }
    }
}

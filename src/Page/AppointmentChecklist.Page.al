page 69125 "Appointment Checklist"
{
    SourceTable = "Appointment Checklist";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Item; Item)
                {
                }
                field(Date; Date)
                {
                }
                field(Signed; Signed)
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

page 69101 "Rules and Regulations"
{
    SourceTable = "Rules & Regulations";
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
                field(Date; Date)
                {
                }
                field("Rules & Regulations"; "Rules & Regulations")
                {
                }
                field(Remarks; Remarks)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000013; Links)
            {
            }
            systempart(Control1000000010; Notes)
            {
            }
            systempart(Control1000000011; MyNotes)
            {
            }
        }
    }
}

page 69104 "Assigned Committee Members"
{
    SourceTable = "Committee Board Of Directors";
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
                field(SurName; SurName)
                {
                }
                field(OtherNames; OtherNames)
                {
                }
                field(Designation; Designation)
                {
                }
                field(Remarks; Remarks)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000008; Notes)
            {
            }
            systempart(Control1000000009; MyNotes)
            {
            }
            systempart(Control1000000010; Links)
            {
            }
        }
    }
}

page 69163 "Leave Types"
{
    SourceTable = "Leave Types";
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
                field(Days; Days)
                {
                }
                field(Gender; Gender)
                {
                }
                field("Inclusive of Holidays"; "Inclusive of Holidays")
                {
                }
                field("Inclusive of Saturday"; "Inclusive of Saturday")
                {
                }
                field("Inclusive of Sunday"; "Inclusive of Sunday")
                {
                }
                field("Annual Leave"; "Annual Leave")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000011; Notes)
            {
            }
            systempart(Control1000000012; MyNotes)
            {
            }
            systempart(Control1000000013; Links)
            {
            }
        }
    }
}

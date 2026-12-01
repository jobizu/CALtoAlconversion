page 69054 "Regional Rates"
{
    SourceTable = "Regional Rates";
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
                field("Night Allowance Rate"; "Night Allowance Rate")
                {
                }
                field("Guards Wages Daily Rate"; "Guards Wages Daily Rate")
                {
                }
                field("Drivers Wages Daily Rate"; "Drivers Wages Daily Rate")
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

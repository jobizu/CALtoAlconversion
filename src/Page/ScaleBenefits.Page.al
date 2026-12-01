page 69024 "Scale Benefits"
{
    SourceTable = "Scale Benefits";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Salary Scale"; "Salary Scale")
                {
                }
                field("Salary Pointer"; "Salary Pointer")
                {
                }
                field("ED Code"; "ED Code")
                {
                }
                field(Amount; Amount)
                {
                }
                field("ED Description"; "ED Description")
                {
                }
                field("Basic Salary"; "Basic Salary")
                {
                }
                field("G/L Account"; "G/L Account")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000009; Outlook)
            {
            }
            systempart(Control1000000010; Notes)
            {
            }
            systempart(Control1000000011; MyNotes)
            {
            }
            systempart(Control1000000012; Links)
            {
            }
        }
    }
}

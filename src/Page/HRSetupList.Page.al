page 69081 "HR Setup List"
{
    SourceTable = "Human Resources Setup";
    PageType = List;
    CardPageId = "Human Resources Setup";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Primary Key"; "Primary Key")
                {
                }
                field("Employee Nos."; "Employee Nos.")
                {
                }
                field("Base Unit of Measure"; "Base Unit of Measure")
                {
                }
                field("Shift overtime rate"; "Shift overtime rate")
                {
                }
                field("Holiday overtime rate"; "Holiday overtime rate")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000088; Notes)
            {
            }
            systempart(Control1000000089; MyNotes)
            {
            }
            systempart(Control1000000090; Links)
            {
            }
        }
    }
}

page 69042 "Employee Posting Group List"
{
    Editable = false;
    SourceTable = "Employee Posting GroupX";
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
                field("Overtime Base Hrs"; "Overtime Base Hrs")
                {
                }
                field("Guards Wages Daily Rate"; "Guards Wages Daily Rate")
                {
                }
                field("Drivers Wages Daily Rate"; "Drivers Wages Daily Rate")
                {
                }
                field("Monthly Working Days"; "Monthly Working Days")
                {
                }
                field("Interest on advance rate"; "Interest on advance rate")
                {
                }
                field("Payroll Group"; "Payroll Group")
                {
                }
                field("Annual Leave Days"; "Annual Leave Days")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000012; Notes)
            {
            }
            systempart(Control1000000013; MyNotes)
            {
            }
            systempart(Control1000000014; Links)
            {
            }
        }
    }
}

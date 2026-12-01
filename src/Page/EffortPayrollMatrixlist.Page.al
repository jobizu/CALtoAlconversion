page 65093 "Effort & Payroll Matrix list"
{
    Caption = 'Effort & Payroll Matrixs';
    SourceTable = "Effort & Payroll Matrix";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Project No"; "Project No")
                {
                }
                field("Task No"; "Task No")
                {
                }
                field("Resource ID"; "Resource ID")
                {
                }
                field("Employee No"; "Employee No")
                {
                    Editable = true;
                }
                field("Employee Name"; "Employee Name")
                {
                }
                field("Project Position"; "Project Position")
                {
                }
                field("FTE Effort (%)"; "FTE Effort (%)")
                {
                }
                field("Project Invoice Currency Code"; "Project Invoice Currency Code")
                {
                }
                field("Payroll Earning Code"; "Payroll Earning Code")
                {
                }
                field("Earning Description"; "Earning Description")
                {
                }
                field("FTE Annual Earning Amount"; "FTE Annual Earning Amount")
                {
                }
                field("FTE Annual Earning Amount(LCY)"; "FTE Annual Earning Amount(LCY)")
                {
                }
                field("Monthly Earned Amount"; "Monthly Earned Amount")
                {
                }
                field("Monthly Earned Amount(LCY)"; "Monthly Earned Amount(LCY)")
                {
                }
                field("Starting Pay Period"; "Starting Pay Period")
                {
                }
                field("Ending Pay Period"; "Ending Pay Period")
                {
                }
                field("Last Payroll Run Period"; "Last Payroll Run Period")
                {
                }
                field("Total Posted Earnin(LCY)"; "Total Posted Earnin(LCY)")
                {
                }
                field(Blocked; Blocked)
                {
                }
            }
        }
    }
}

page 69030 "Payroll Lines"
{
    SourceTable = "Payroll Lines";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Line No"; "Line No")
                {
                    Visible = false;
                }
                field("Personal No."; "Personal No.")
                {
                }
                field("Employee Name"; "Employee Name")
                {
                }
                field("Payroll Period"; "Payroll Period")
                {
                }
                field("Basic Salary"; "Basic Salary")
                {
                    Visible = false;
                }
                field("Basic Arrears"; "Basic Arrears")
                {
                    Visible = false;
                }
                field("Gross Pay"; "Gross Pay")
                {
                }
                field("Total Deduction"; "Total Deduction")
                {
                }
                field(Netpay; Netpay)
                {
                }
                field("Payroll Header"; "Payroll Header")
                {
                    Visible = false;
                }
                field("Payroll Group"; "Payroll Group")
                {
                    Visible = false;
                }
            }
        }
    }
}

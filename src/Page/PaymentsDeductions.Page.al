page 69006 "Payments & Deductions"
{
    SourceTable = "Assignment Matrix-X";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Employee No"; "Employee No")
                {
                    Visible = false;
                }
                field(Type; Type)
                {
                    Visible = false;
                }
                field(Code; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Payroll Period"; "Payroll Period")
                {
                    Visible = true;
                }
                field("Reference No"; "Reference No")
                {
                }
                field("Days Worked/Lost"; "Days Worked/Lost")
                {
                }
                field("No. Of Hours"; "No. Of Hours")
                {
                }
                field(Amount; Amount)
                {
                }
                field("Insurance Code"; "Insurance Code")
                {
                }
                field("Effective Start Date"; "Effective Start Date")
                {
                }
                field("Effective End Date"; "Effective End Date")
                {
                }
                field("Basic Salary Code"; "Basic Salary Code")
                {
                }
                field("Opening Balance"; "Opening Balance")
                {
                }
                field("Closing Balance"; "Closing Balance")
                {
                }
                field("Employee Voluntary"; "Employee Voluntary")
                {
                }
                field("Employer Amount"; "Employer Amount")
                {
                }
                field("Next Period Entry"; "Next Period Entry")
                {
                }
                field("Posting Group Filter"; "Posting Group Filter")
                {
                }
                field("Profit Centre"; "Profit Centre")
                {
                }
                field(Branch; Branch)
                {
                }
                field("Department Code"; "Department Code")
                {
                }
                field("Staffing Group"; "Staffing Group")
                {
                }
                field("Pay Point"; "Pay Point")
                {
                }
                field("Payroll Grouping"; "Payroll Grouping")
                {
                }
                field(Rank; Rank)
                {
                }
                field("Non-Cash Benefit"; "Non-Cash Benefit")
                {
                }
                field(Taxable; Taxable)
                {
                }
            }
        }
    }
}

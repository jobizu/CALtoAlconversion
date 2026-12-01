page 69041 "Current Earnings/Deductions"
{
    SourceTable = "Assignment Matrix-X";
    SourceTableView = sorting("Employee No", Type, Code, "Payroll Period", "Reference No") order(ascending) where(Closed = const(false));
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Employee No"; "Employee No")
                {
                }
                field("First Name"; "First Name")
                {
                }
                field("Middle Name"; "Middle Name")
                {
                }
                field("Last Name"; "Last Name")
                {
                }
                field(Type; Type)
                {
                }
                field(Code; Code)
                {
                }
                field("Effective Start Date"; "Effective Start Date")
                {
                }
                field("Effective End Date"; "Effective End Date")
                {
                }
                field("Payroll Period"; "Payroll Period")
                {
                }
                field(Amount; Amount)
                {
                }
                field(Description; Description)
                {
                }
                field("Opening Balance"; "Opening Balance")
                {
                }
                field("KRA Classification"; "KRA Classification")
                {
                }
                field("Advance Interest"; "Advance Interest")
                {
                }
                field("Negative Earning"; "Negative Earning")
                {
                }
                field("Closing Balance"; "Closing Balance")
                {
                }
                field("Days Worked/Lost"; "Days Worked/Lost")
                {
                }
                field("No. Of Hours"; "No. Of Hours")
                {
                }
                field(Taxable; Taxable)
                {
                }
                field("Tax Deductible"; "Tax Deductible")
                {
                }
                field(Frequency; Frequency)
                {
                }
                field("Pay Period"; "Pay Period")
                {
                }
                field("Basic Pay"; "Basic Pay")
                {
                }
                field("Employer Amount"; "Employer Amount")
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
                field("Next Period Entry"; "Next Period Entry")
                {
                }
                field("Non-Fluctuating"; "Non-Fluctuating")
                {
                }
                field("Posting Group Filter"; "Posting Group Filter")
                {
                }
                field("Initial Amount"; "Initial Amount")
                {
                }
                field("Outstanding Amount"; "Outstanding Amount")
                {
                }
                field("Basic Salary Code"; "Basic Salary Code")
                {
                }
                field("Payroll Group"; "Payroll Group")
                {
                }
                field(Rank; Rank)
                {
                }
                field("Payroll Grouping"; "Payroll Grouping")
                {
                }
                field(Status; Status)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000041; Notes)
            {
            }
            systempart(Control1000000042; MyNotes)
            {
            }
            systempart(Control1000000043; Links)
            {
            }
        }
    }

    var
        UserSetup: Record "User Setup";

    trigger OnOpenPage()
    begin
        UserSetup.GET(USERID);

        IF UserSetup."Payroll View"=FALSE THEN

        ERROR('You do not have sufficient rights to view payroll!Please contact system administrator.');
    end;
}

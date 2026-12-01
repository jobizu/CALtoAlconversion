page 69218 "HR Employees Factbox"
{
    SourceTable = Employee;
    PageType = CardPart;

    layout
    {
        area(Content)
        {
            field(PersonalDetails; PersonalDetails)
            {
                Style = StrongAccent;
                StyleExpr = TRUE;
            }
            field("No."; "No.")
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
            field("E-Mail"; "E-Mail")
            {
            }
            field("Company E-Mail"; "Company E-Mail")
            {
            }
            field(Status; Status)
            {
            }
            field(JobDetails; JobDetails)
            {
                Style = StrongAccent;
                StyleExpr = TRUE;
            }
            field("Job Title"; "Job Title")
            {
            }
            field(LeaveDetails; LeaveDetails)
            {
                Style = StrongAccent;
                StyleExpr = TRUE;
            }
            field("Annual Leave Account"; "Annual Leave Account")
            {
            }
            field("Compassionate Leave Acc."; "Compassionate Leave Acc.")
            {
            }
            field("Maternity Leave Acc."; "Maternity Leave Acc.")
            {
            }
            field("Paternity Leave Acc."; "Paternity Leave Acc.")
            {
            }
            field("Sick Leave Acc."; "Sick Leave Acc.")
            {
            }
            field("Study Leave Acc"; "Study Leave Acc")
            {
            }
            field("Examination Leave Acc"; "Examination Leave Acc")
            {
            }
        }
    }

    var
        PersonalDetails: Label 'Personal Details';
        BankDetails: Label 'Bank Details';
        JobDetails: Label 'Job Details';
        LeaveDetails: Label 'Leave Details';
        LoanDetails: Label 'LoanDetails';
}

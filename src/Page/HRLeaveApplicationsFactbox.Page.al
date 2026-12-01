page 69209 "HR Leave Applications Factbox"
{
    SourceTable = Employee;
    PageType = CardPart;

    layout
    {
        area(Content)
        {
            // TODO: field control 1102755011 has no SourceExpr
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
            field("Job Title"; "Job Title")
            {
            }
            field(Status; Status)
            {
            }
            field("E-Mail"; "E-Mail")
            {
            }
            // TODO: field control 1102755005 has no SourceExpr
            // TODO: field control 1102755012 has no SourceExpr
            field("Total Leave Taken"; "Total Leave Taken")
            {
            }
            field("Total (Leave Days)"; "Total (Leave Days)")
            {
                Visible = false;
            }
            field("Reimbursed Leave Days"; "Reimbursed Leave Days")
            {
            }
            field("Allocated Leave Days"; "Allocated Leave Days")
            {
            }
            field("Annual Leave Account"; "Annual Leave Account")
            {
                Editable = false;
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
            field("Leave Outstanding Bal"; "Leave Outstanding Bal")
            {
            }
        }
    }

    var
        Text1: Label 'Employee Details';
        Text2: Label 'Employeee Leave Details';
        Text3: TextConst;
}

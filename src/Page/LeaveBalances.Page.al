page 69161 "Leave Balances"
{
    SourceTable = Employee;
    SourceTableView = sorting("No.") order(ascending) where(Status = const(Active));
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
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
                field("Allocated Leave Days"; "Allocated Leave Days")
                {
                }
                field("Total Leave Taken"; "Total Leave Taken")
                {
                }
                field("Leave Outstanding Bal"; "Leave Outstanding Bal")
                {
                    Caption = 'Annual Leave Balance';
                }
                field("Compassionate Leave Days"; "Compassionate Leave Days")
                {
                }
                field("Maternity Leave Days"; "Maternity Leave Days")
                {
                }
                field("Paternity Leave Days"; "Paternity Leave Days")
                {
                }
                field("Study Leave Days"; "Study Leave Days")
                {
                }
                field("Unpaid Leave"; "Unpaid Leave")
                {
                }
                field("Sick Leave"; "Sick Leave")
                {
                }
                field("Examination Leave Acc"; "Examination Leave Acc")
                {
                }
                field("Total Leave Days"; "Total Leave Days")
                {
                    Visible = false;
                }
                field(Gender; Gender)
                {
                }
                field(Status; Status)
                {
                }
                field(Branch; Branch)
                {
                }
                field(Department; Department)
                {
                }
                field("Posting Group"; "Posting Group")
                {
                }
                field(Rank; Rank)
                {
                }
                field("Job Title"; "Job Title")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000022; Notes)
            {
            }
            systempart(Control1000000023; MyNotes)
            {
            }
            systempart(Control1000000024; Links)
            {
            }
        }
    }
}

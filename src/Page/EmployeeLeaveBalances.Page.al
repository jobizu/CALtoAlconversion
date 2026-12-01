page 69208 "Employee Leave Balances"
{
    DeleteAllowed = false;
    SourceTable = Employee;
    SourceTableView = where(Status = const(Active));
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
                    Caption = 'Total Annual Leave Taken';
                }
                field("Leave Outstanding Bal"; "Leave Outstanding Bal")
                {
                    Caption = 'Annual Leave Outstanding Bal';
                }
                field("Other Leave Types Allocated"; "Other Leave Types Allocated")
                {
                }
                field("Other Leave Types"; "Other Leave Types")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control9; Notes)
            {
            }
            systempart(Control10; Links)
            {
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action("Leave Balance report")
            {
                RunObject = report "Leave Balance";
                Promoted = true;
                Image = report;
            }
        }
    }
}

report 69102 "Post Leave Accuals"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("Employee Leaves"; "Employee Leaves")
        {
            DataItemTableView = sorting("Employee No", "Leave Code", "Posting  Date") order(ascending) where(Posted = const(false));
            RequestFilterFields = "Posting  Date", "Employee No";
            column(EmployeeNo_EmployeeLeaves; "Employee Leaves"."Employee No")
            {
            }
            column(FirstName_EmployeeLeaves; "Employee Leaves"."First Name")
            {
            }
            column(LastName_EmployeeLeaves; "Employee Leaves"."Last Name")
            {
            }
            column(LeaveCode_EmployeeLeaves; "Employee Leaves"."Leave Code")
            {
            }
            column(PostingDate_EmployeeLeaves; "Employee Leaves"."Posting  Date")
            {
            }
            column(NoOfDays_EmployeeLeaves; "Employee Leaves"."No. Of Days")
            {
            }
            column(Description_EmployeeLeaves; "Employee Leaves".Description)
            {
            }

            trigger OnAfterGetRecord()
            begin
                 "Employee Leaves".TESTFIELD("Employee Leaves"."Employee No");
                  "Employee Leaves".TESTFIELD("Employee Leaves"."Leave Code");
                   "Employee Leaves".TESTFIELD("Employee Leaves"."Posting  Date");
                    "Employee Leaves".TESTFIELD("Employee Leaves"."No. Of Days");
                     "Employee Leaves".TESTFIELD("Employee Leaves"."Adjustment Type");
                      "Employee Leaves".TESTFIELD("Employee Leaves".Description);
                      // "Employee Leaves".TESTFIELD("Employee Leaves"."Employee No");

                "Employee Leaves".Posted:=TRUE;
                "Employee Leaves".MODIFY;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/PostLeaveAccuals.rdlc';
        }
    }
}

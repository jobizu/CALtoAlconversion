report 69139 "HR Leave analysis"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("HR Employees"; Employee)
        {
            RequestFilterFields = "No.";
            column(No; "HR Employees"."No.")
            {
            }
            column(FullName; "HR Employees"."Last Name" + '  '+ "HR Employees"."Middle Name")
            {
            }
            column(DepartmentName; "HR Employees"."Department Name")
            {
            }
            column(LeaveDaysBF; "HR Employees"."Reimbursed Leave Days")
            {
            }
            column(LeaveDaysEarned; "HR Employees"."Allocated Leave Days")
            {
            }
            column(LeaveDaysApplied; "HR Employees"."Total Leave Taken")
            {
            }
            column(TotalLeaveDays_HREmployees; "HR Employees"."Total Leave Days")
            {
            }
            column(LeaveBalance; "HR Employees"."Leave Outstanding Bal")
            {
            }
            column(Picture; CI.Picture)
            {
            }
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY,0,4))
            {
            }
            column(CurrReport_PAGENO; CurrReport.PAGENO)
            {
            }
            column(UserID; USERID)
            {
            }
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/HRLeaveanalysis.rdlc';
        }
    }

    var
        CI: Record "Company Information";

    trigger OnPreReport()
    begin
        CI.GET();
        CI.CALCFIELDS(CI.Picture);


    end;
}

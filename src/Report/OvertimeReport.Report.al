report 69100 "Overtime Report"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("Overtime Header"; "Overtime Header")
        {
            RequestFilterFields = "EMp No.", "Application Code", "Application Date";
            column(OvertimeNo; "Overtime Header"."Application Code")
            {
            }
            column(EmployeeNo; "Overtime Header"."EMp No.")
            {
            }
            column(EmployeeName; "Overtime Header".Name)
            {
            }
            column(DepartmentName; DeptName)
            {
            }
            column(DateApplied; "Overtime Header"."Application Date")
            {
            }
            column(HoursWorked; "Overtime Header"."Total Hours")
            {
            }
            column(Picture; CI.Picture)
            {
            }
            column(Amount; Amount)
            {
            }

            trigger OnAfterGetRecord()
            begin
                Amount:=0;
                HREmp.RESET;
                IF HREmp.GET("EMp No.") THEN
                DeptName:=HREmp."Department Name";

                HRSetup.RESET;
                IF HRSetup.GET(HRSetup."Overtime Payroll Code") THEN
                PeriodTrans.RESET;
                PeriodTrans.SETRANGE(PeriodTrans."Employee No","EMp No.");
                PeriodTrans.SETRANGE(PeriodTrans.Code,HRSetup."Overtime Payroll Code");
                PeriodTrans.SETRANGE(PeriodTrans."Reference No","Application Code");
                IF PeriodTrans.FIND('-') THEN BEGIN
                Amount:=PeriodTrans.Amount;
                END;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/OvertimeReport.rdlc';
        }
    }

    var
        DeptName: Text[50];
        CI: Record "Company Information";
        HREmp: Record Employee;
        HRSetup: Record "Human Resources Setup";
        PeriodTrans: Record "Assignment Matrix-X";
        Amount: Decimal;

    trigger OnPreReport()
    begin
        CI.RESET;
        CI.GET();
        CI.CALCFIELDS(Picture);
    end;
}

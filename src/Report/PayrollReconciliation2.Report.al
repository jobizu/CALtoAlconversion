report 99082 "Payroll Reconciliation2"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(EarningsX; EarningsX)
        {
            PrintOnlyIfDetail = true;
            RequestFilterFields = "Pay Period Filter", "Posting Group Filter";
            column(EarningsX_Code; Code)
            {
            }
            column(EarningsX_Description; Description)
            {
            }
            dataitem(Employee; Employee)
            {
                column(EmployeeNo; Employee."No.")
                {
                }
                column(ThisMonthVal; ThisMonthVal)
                {
                }
                column(EmpName; EmpName)
                {
                }
                column(LastMonthVal; LastMonthVal)
                {
                }
                column(Difference; Difference)
                {
                }
                column(ThisMonth; Thismonth)
                {
                }
                column(LastMonth; Lastmonth)
                {
                }

                trigger OnAfterGetRecord()
                begin

                      // IF Emp.GET("Assignment Matrix-X"."Employee No") THEN
                      // BEGIN
                       EmpName:=Employee."First Name"+' '+Employee."Middle Name"+' '+Employee."Last Name";
                      // END;
                    ThisMonthVal:=0;
                    LastMonthVal:=0;
                    Difference:=0;

                       Assignmat.RESET;
                       Assignmat.SETRANGE(Assignmat."Employee No",Employee."No.");
                       Assignmat.SETRANGE(Assignmat.Type,Assignmat.Type::Payment);
                       Assignmat.SETRANGE(Assignmat.Code,EarningsX.Code);
                       Assignmat.SETRANGE(Assignmat."Payroll Period",Thismonth);
                       IF PostingGrp<>'' THEN
                       Assignmat.SETRANGE(Assignmat."Posting Group Filter",PostingGrp);
                       IF Assignmat.FINDFIRST THEN
                       ThisMonthVal:=Assignmat.Amount;
                    /*

                       ELSE
                       BEGIN
                       Assignmat.RESET;
                       Assignmat.SETRANGE(Assignmat."Employee No","Assignment Matrix-X"."Employee No");
                       Assignmat.SETRANGE(Assignmat.Type,"Assignment Matrix-X".Type);
                       Assignmat.SETRANGE(Assignmat.Code,"Assignment Matrix-X".Code);
                       Assignmat.SETRANGE(Assignmat."Payroll Period",Lastmonth);
                       IF Assignmat.FIND('+') THEN
                       LastMonthVal:=Assignmat.Amount;

                       END;

                    */
                       Assignmat.RESET;
                       Assignmat.SETRANGE(Assignmat."Employee No",Employee."No.");
                       Assignmat.SETRANGE(Assignmat.Type,Assignmat.Type::Payment);
                       Assignmat.SETRANGE(Assignmat.Code,EarningsX.Code);
                       Assignmat.SETRANGE(Assignmat."Payroll Period",Lastmonth);
                       IF PostingGrp<>'' THEN
                       Assignmat.SETRANGE(Assignmat."Posting Group Filter",PostingGrp);
                       IF Assignmat.FINDFIRST  THEN
                       LastMonthVal:=Assignmat.Amount;

                    Difference:=ThisMonthVal-LastMonthVal;
                    IF  Difference=0 THEN
                    CurrReport.SKIP;
                end;
            }
        }
        dataitem(DeductionsX; DeductionsX)
        {
            PrintOnlyIfDetail = true;
            column(DeductionsX_Code; Code)
            {
            }
            column(DeductionsX_Description; Description)
            {
            }
            dataitem(Employee1; Employee)
            {
                column(EmployeeNo1; Employee1."No.")
                {
                }
                column(ThisMonthVal1; ThisMonthVal)
                {
                }
                column(EmpName1; EmpName)
                {
                }
                column(LastMonthVal1; LastMonthVal)
                {
                }
                column(Difference1; Difference)
                {
                }
                column(ThisMonth1; Thismonth)
                {
                }
                column(LastMonth1; Lastmonth)
                {
                }

                trigger OnAfterGetRecord()
                begin

                       EmpName:=Employee1."First Name"+' '+Employee1."Middle Name"+' '+Employee1."Last Name";
                      // END;
                    ThisMonthVal:=0;
                    LastMonthVal:=0;
                    Difference:=0;

                       Assignmat.RESET;
                       Assignmat.SETRANGE(Assignmat."Employee No",Employee1."No.");
                       Assignmat.SETRANGE(Assignmat.Type,Assignmat.Type::Deduction);
                       Assignmat.SETRANGE(Assignmat.Code,DeductionsX.Code);
                       Assignmat.SETRANGE(Assignmat."Payroll Period",Thismonth);
                       IF PostingGrp<>'' THEN
                       Assignmat.SETRANGE(Assignmat."Posting Group Filter",PostingGrp);
                       IF Assignmat.FIND('-') THEN
                       ThisMonthVal:=Assignmat.Amount;
                    /*

                       ELSE
                       BEGIN
                       Assignmat.RESET;
                       Assignmat.SETRANGE(Assignmat."Employee No","Assignment Matrix-X"."Employee No");
                       Assignmat.SETRANGE(Assignmat.Type,"Assignment Matrix-X".Type);
                       Assignmat.SETRANGE(Assignmat.Code,"Assignment Matrix-X".Code);
                       Assignmat.SETRANGE(Assignmat."Payroll Period",Lastmonth);
                       IF Assignmat.FIND('+') THEN
                       LastMonthVal:=Assignmat.Amount;

                       END;

                    */
                       Assignmat.RESET;
                       Assignmat.SETRANGE(Assignmat."Employee No",Employee1."No.");
                       Assignmat.SETRANGE(Assignmat.Type,Assignmat.Type::Deduction);
                       Assignmat.SETRANGE(Assignmat.Code,DeductionsX.Code);
                       Assignmat.SETRANGE(Assignmat."Payroll Period",Lastmonth);
                       IF PostingGrp<>'' THEN
                       Assignmat.SETRANGE(Assignmat."Posting Group Filter",PostingGrp);
                       IF Assignmat.FIND('-') THEN
                       LastMonthVal:=Assignmat.Amount;

                    Difference:=ThisMonthVal-LastMonthVal;

                    IF  Difference=0 THEN
                    CurrReport.SKIP;
                end;
            }
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/PayrollReconciliation2.rdlc';
        }
    }

    var
        EmpName: Text[230];
        Emp: Record Employee;
        Assignmat: Record "Assignment Matrix-X";
        Thismonth: Date;
        Lastmonth: Date;
        LastMonthVal: Decimal;
        Difference: Decimal;
        PostingGrp: Code[100];
        ThisMonthVal: Decimal;
        Thismonth1: Date;
        Lastmonth1: Date;
        LastMonthVal1: Decimal;
        Difference1: Decimal;
        ThisMonthVal1: Decimal;
        EmpName1: Text;

    trigger OnPreReport()
    begin

        Thismonth:=EarningsX.GETRANGEMIN(EarningsX."Pay Period Filter");
        Lastmonth:=CALCDATE('-1M',Thismonth);
    end;
}

report 69029 "Payroll Reconciliation1"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(EarningsX; EarningsX)
        {
            DataItemTableView = sorting(Code);
            PrintOnlyIfDetail = true;
            RequestFilterFields = "Pay Period Filter", "Posting Group Filter";
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY,0,4))
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PAGENO)
            {
            }
            column(USERID; USERID)
            {
            }
            column(STRSUBSTNO__PERIOD___1__UPPERCASE_FORMAT_Thismonth_0___month_text___year4_____; STRSUBSTNO('PERIOD: %1',UPPERCASE(FORMAT(Thismonth,0,'<month text> <year4>'))))
            {
            }
            column(EarningsX_Code; Code)
            {
            }
            column(EarningsX_Description; Description)
            {
            }
            column(PAYROLL_RECONCILIATIONCaption; PAYROLL_RECONCILIATIONCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(EmployeeCaption; EmployeeCaptionLbl)
            {
            }
            column(Current_PeriodCaption; Current_PeriodCaptionLbl)
            {
            }
            column(Last_PeriodCaption; Last_PeriodCaptionLbl)
            {
            }
            column(DifferenceCaption; DifferenceCaptionLbl)
            {
            }
            dataitem(Employee; Employee)
            {
                DataItemTableView = sorting("No.") order(ascending);
                column(Employee_Employee__No__; Employee."No.")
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
                column(ThisMonthVal_Control1000000015; ThisMonthVal)
                {
                }
                column(LastMonthVal_Control1000000016; LastMonthVal)
                {
                }
                column(Difference_Control1000000017; Difference)
                {
                }

                trigger OnPreDataItem()
                begin
                    CurrReport.CREATETOTALS(Difference,LastMonthVal,ThisMonthVal);
                end;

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
            DataItemTableView = sorting(Code);
            PrintOnlyIfDetail = true;
            column(DeductionsX_Code; Code)
            {
            }
            column(DeductionsX_Description; Description)
            {
            }
            dataitem(Employee1; Employee)
            {
                DataItemTableView = sorting("No.") order(ascending);
                column(Employee1_Employee1__No__; Employee1."No.")
                {
                }
                column(EmpName_Control1000000026; EmpName)
                {
                }
                column(ThisMonthVal_Control1000000027; ThisMonthVal)
                {
                }
                column(LastMonthVal_Control1000000028; LastMonthVal)
                {
                }
                column(Difference_Control1000000029; Difference)
                {
                }
                column(ThisMonthVal_Control1000000031; ThisMonthVal)
                {
                }
                column(LastMonthVal_Control1000000032; LastMonthVal)
                {
                }
                column(Difference_Control1000000033; Difference)
                {
                }

                trigger OnPreDataItem()
                begin
                    //DetailedDeductions.SETRANGE(DetailedDeductions."Payroll Period",Thismonth);
                    //DetailedDeductions.SETRANGE(DetailedDeductions."Posting Group Filter",PostingGrp);
                    CurrReport.CREATETOTALS(Difference,LastMonthVal,ThisMonthVal);
                end;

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
                       Assignmat.SETRANGE(Assignmat.Code,EarningsX.Code);
                       Assignmat.SETRANGE(Assignmat."Payroll Period",Thismonth);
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
                       Assignmat.SETRANGE(Assignmat.Code,EarningsX.Code);
                       Assignmat.SETRANGE(Assignmat."Payroll Period",Lastmonth);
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
            LayoutFile = './src/Report/Layouts/PayrollReconciliation1.rdlc';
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
        PAYROLL_RECONCILIATIONCaptionLbl: Label 'PAYROLL RECONCILIATION';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        EmployeeCaptionLbl: Label 'Employee';
        Current_PeriodCaptionLbl: Label 'Current Period';
        Last_PeriodCaptionLbl: Label 'Last Period';
        DifferenceCaptionLbl: Label 'Difference';

    trigger OnPreReport()
    begin
         Thismonth:=EarningsX.GETRANGEMIN(EarningsX."Pay Period Filter");
         Lastmonth:=CALCDATE('-1M',Thismonth);
        PostingGrp:=EarningsX.GETRANGEMIN(EarningsX."Posting Group Filter");
        /*
        IF UserRole.GET(USERID,'PAYROLLVIEW',' ')=FALSE THEN
        ERROR('You do not have permissions to view this form');
        */
    end;
}

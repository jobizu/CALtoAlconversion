report 69055 "Payroll Reconciliation Summary"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(EarningsX; EarningsX)
        {
            PrintOnlyIfDetail = false;
            RequestFilterFields = "Pay Period Filter", "Posting Group Filter";
            column(EarningsX_Code; EarningsX.Code)
            {
            }
            column(EarningsX_Description; EarningsX.Description)
            {
            }
            column(ThisMonthVal; ThisMonthVal)
            {
            }
            column(LastMonthVal; LastMonthVal)
            {
            }
            column(Difference; Difference)
            {
            }
            column(Thismonth; Thismonth)
            {
            }
            column(Lastmonth; Lastmonth)
            {
            }
            column(SerialNo1; SerialNo)
            {
            }
            column(TotalEmployees; TotalEmployees)
            {
            }
            column(TotalEmployeesLastMonth; TotalEmployeesLastMonth)
            {
            }
            column(NetPayThisMonth; NetPayThisMonth)
            {
            }
            column(NetPayLastMonth; NetPayLastMonth)
            {
            }
            column(Difference2; Difference)
            {
            }
            dataitem(Integer; Integer)
            {
                DataItemTableView = sorting(Number);
                MaxIteration = 1;
                column(CompanyInfoName; CompanyInfo.Name)
                {
                }
                column(CompanyInfoPicture; CompanyInfo.Picture)
                {
                }

                trigger OnPreDataItem()
                begin
                    // Integer.SETRANGE(Number,1,i);
                end;
            }

            trigger OnPreDataItem()
            begin
                TotalEmployees:=0;
                TotalEmployeesLastMonth:=0;
                Employee1.RESET;
                Employee1.SETRANGE(Employee1."Pay Period Filter",Thismonth);

                IF Employee1.FINDFIRST THEN BEGIN
                  REPEAT
                    Employee1.CALCFIELDS(Employee1."Total Allowances1",Employee1."Total Deductions");
                IF Employee1."Total Allowances1">0 THEN
                TotalEmployees:=TotalEmployees+1;
                UNTIL Employee1.NEXT=0;
                END;

                Employee1.RESET;
                Employee1.SETRANGE(Employee1."Pay Period Filter",Lastmonth);

                IF Employee1.FINDFIRST THEN BEGIN
                  REPEAT
                    Employee1.CALCFIELDS(Employee1."Total Allowances1",Employee1."Total Deductions");
                IF Employee1."Total Allowances1">0 THEN
                TotalEmployeesLastMonth:=TotalEmployeesLastMonth+1;
                    UNTIL Employee1.NEXT=0;
                END;

                NetPayThisMonth:=0;
                NetPayLastMonth:=0;
                Difference:=0;

                CompanyInfo.GET;
                CompanyInfo.CALCFIELDS(Picture);


                Employee1.RESET;
                Employee1.SETRANGE(Employee1."Pay Period Filter",Thismonth);

                IF Employee1.FINDFIRST THEN BEGIN
                  REPEAT
                    Employee1.CALCFIELDS(Employee1."Total Allowances1",Employee1."Total Deductions");
                NetPayThisMonth:=NetPayThisMonth+Employee1."Total Allowances1"+Employee1."Total Deductions";
                UNTIL Employee1.NEXT=0;
                END;

                Employee1.RESET;
                Employee1.SETRANGE(Employee1."Pay Period Filter",Lastmonth);

                IF Employee1.FINDFIRST THEN BEGIN
                  REPEAT
                    Employee1.CALCFIELDS(Employee1."Total Allowances1",Employee1."Total Deductions");
                NetPayLastMonth:=NetPayLastMonth+Employee1."Total Allowances1"+Employee1."Total Deductions";
                    UNTIL Employee1.NEXT=0;
                END;

                Difference:=NetPayThisMonth-NetPayLastMonth;
            end;

            trigger OnAfterGetRecord()
            begin
                //SerialNo:=0;
                CompanyInfo.GET;
                CompanyInfo.CALCFIELDS(Picture);

                IF EarningsX."Non-Cash Benefit"=TRUE THEN
                CurrReport.SKIP;


                //Earn.RESET;
                //earningsx.SETRANGE(earningsx.Code,EarningsX.Code);
                EarningsX.SETRANGE(EarningsX."Pay Period Filter",Thismonth);
                //IF EarningsX.GETFILTER(EarningsX."Posting Group Filter")<>'' THEN
                //Earn.SETRANGE(Earn."Posting Group Filter",EarningsX.GETFILTER(EarningsX."Posting Group Filter"));
                //IF EarningsX.FINDFIRST THEN
                EarningsX.CALCFIELDS(EarningsX."Total Amount");
                ThisMonthVal:=EarningsX."Total Amount";
                TotalEarnThisMonth:=TotalEarnThisMonth+ThisMonthVal;

                //Earn.RESET;
                //Earn.SETRANGE(Earn.Code,EarningsX.Code);
                EarningsX.SETRANGE(EarningsX."Pay Period Filter",Lastmonth);
                //IF EarningsX.GETFILTER(EarningsX."Posting Group Filter")<>'' THEN
                //Earn.SETRANGE(Earn."Posting Group Filter",EarningsX.GETFILTER(EarningsX."Posting Group Filter"));
                //IF EarningsX.FINDFIRST THEN
                EarningsX.CALCFIELDS(EarningsX."Total Amount");

                LastMonthVal:=EarningsX."Total Amount";
                TotalEarnLastMonth:=TotalEarnLastMonth+LastMonthVal;

                Difference:=ThisMonthVal-LastMonthVal;

                //IF  (ThisMonthVal=0) AND (LastMonthVal=0) THEN

                /*IF  (Difference=0) THEN
                CurrReport.SKIP;*/

                SerialNo:=SerialNo+1;
            end;
        }
        dataitem(DeductionsX; DeductionsX)
        {
            PrintOnlyIfDetail = false;
            column(DeductionsX_Code; DeductionsX.Code)
            {
            }
            column(DeductionsX_Description; DeductionsX.Description)
            {
            }
            column(ThisMonthVal1; ThisMonthVal)
            {
            }
            column(LastMonthVal1; LastMonthVal)
            {
            }
            column(Difference1; Difference)
            {
            }
            column(SerialNo2; SerialNo2)
            {
            }

            trigger OnPreDataItem()
            begin
                //SerialNo:=0;
            end;

            trigger OnAfterGetRecord()
            begin
                //SerialNo2:=0;

                 LastMonthVal:=0;
                ThisMonthVal:=0;
                Difference:=0;
                //Ded.RESET;
                //Ded.SETRANGE(Ded.Code,DeductionsX.Code);
                DeductionsX.SETRANGE(DeductionsX."Pay Period Filter",Thismonth);
                //IF EarningsX.GETFILTER(EarningsX."Posting Group Filter")<>'' THEN
                //Ded.SETRANGE(Ded."Posting Group Filter",EarningsX.GETFILTER(EarningsX."Posting Group Filter"));
                //IF Ded.FINDFIRST THEN
                DeductionsX.CALCFIELDS(DeductionsX."Total Amount");
                ThisMonthVal:=DeductionsX."Total Amount";
                TotalDedThisMonth:=TotalDedThisMonth+ThisMonthVal;

                //Ded.RESET;
                //Ded.SETRANGE(Ded.Code,DeductionsX.Code);
                DeductionsX.SETRANGE(DeductionsX."Pay Period Filter",Lastmonth);
                //IF EarningsX.GETFILTER(EarningsX."Posting Group Filter")<>'' THEN
                //Ded.SETRANGE(Ded."Posting Group Filter",EarningsX.GETFILTER(EarningsX."Posting Group Filter"));
                //IF Ded.FINDFIRST THEN
                DeductionsX.CALCFIELDS(DeductionsX."Total Amount");

                LastMonthVal:=DeductionsX."Total Amount";
                TotalDedLastMonth:=TotalDedLastMonth+LastMonthVal;

                Difference:=ThisMonthVal-LastMonthVal;

                //IF  (ThisMonthVal=0) AND (LastMonthVal=0) THEN

                IF  (Difference=0) THEN
                CurrReport.SKIP;

                SerialNo2:=SerialNo2+1;
            end;

            trigger OnPostDataItem()
            begin
                //SerialNo:=0;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/PayrollReconciliationSummary.rdlc';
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
        NetPayThisMonth: Decimal;
        NetPayLastMonth: Decimal;
        CompanyInfo: Record "Company Information";
        SerialNo: Integer;
        SerialNo2: Integer;
        SerialNo3: Integer;
        Earn: Record EarningsX;
        TotalEarnThisMonth: Decimal;
        TotalDedThisMonth: Decimal;
        TotalEarnLastMonth: Decimal;
        TotalDedLastMonth: Decimal;
        Ded: Record DeductionsX;
        EarningFilter: Text[200];
        TotalEmployees: Integer;
        TotalEmployeesLastMonth: Integer;
        Employee1: Record Employee;

    trigger OnPreReport()
    begin

         Thismonth:=EarningsX.GETRANGEMIN(EarningsX."Pay Period Filter");
         Lastmonth:=CALCDATE('-1M',Thismonth);
         CompanyInfo.GET;
        CompanyInfo.CALCFIELDS(Picture);
    end;
}

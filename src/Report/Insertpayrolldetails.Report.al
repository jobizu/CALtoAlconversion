report 69038 "Insert payroll details"
{
    ProcessingOnly = true;
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Employee; Employee)
        {
            RequestFilterFields = "Pay Period Filter", "Posting Group", "No.";
            column(No_Employee; Employee."No.")
            {
            }
            column(Employee_Name; "First Name" + ' '+"Middle Name"+' '+"Last Name")
            {
            }
            column(DateSpecified; DateSpecified)
            {
            }
            column(Dept; Employee.Department)
            {
            }
            column(counter; counter)
            {
            }
            column(PayPeriodtext1; PayPeriodtext1)
            {
            }
            column(NetPay2; NetPay2)
            {
            }
            column(GrossPay; GrossPay2)
            {
            }
            column(Totalded; Totalded)
            {
            }
            column(USERID; USERID)
            {
            }
            dataitem(Integer; Integer)
            {
                DataItemTableView = sorting(Number);
                column(Allowances_Number_; Allowances[Number])
                {
                }
                column(EarnDesc_Number_; EarnDesc[Number])
                {
                }
                column(CompanyInfoName; CompanyInfo.Name)
                {
                }
                column(CompanyInfoPicture; CompanyInfo.Picture)
                {
                }

                trigger OnPreDataItem()
                begin
                    Integer.SETRANGE(Number,1,i);
                end;
            }

            trigger OnPreDataItem()
            begin
                //PayPeriod:="Dimension Value".GETRANGEMIN("Pay Period Filter");
                 PayPeriod:=DateSpecified;
                //"Dimension Value".SETRANGE("Dimension Value"."Dimension Code",'DEPARTMENT');
                //MESSAGE('%1',PayPeriod);

                IF PayPeriodX.GET(PayPeriod) THEN
                  PayPeriodtext1:=PayPeriodX.Name;
                 Year:=DATE2DMY(PayPeriod,3);
                 PayPeriodtext1:='PAYROLL SUMMARY '+UPPERCASE(PayPeriodtext1)+'-'+ FORMAT(Year);
                 //MESSAGE('%1',PayPeriodtext1);
                //Net Pay
                ///Calculate Gross pay
                EarnRec.RESET;
                EarnRec.SETRANGE(EarnRec."Earning Type",EarnRec."Earning Type"::"Normal Earning");
                //EarnRec.SETRANGE(EarnRec."Non-Cash Benefit",FALSE);
                EarnRec.SETRANGE(EarnRec."Pay Period Filter",PayPeriod);
                //EarnRec.SETRANGE(EarnRec."Payroll Grouping Filter",EarnRec."Payroll Grouping Filter"::Management);

                IF EarnRec.FIND('-') THEN BEGIN
                REPEAT
                EarnRec.CALCFIELDS(EarnRec."Total Amount");
                GrossPay2:=GrossPay2+EarnRec."Total Amount";
                UNTIL EarnRec.NEXT=0;
                END;

                Ded.RESET;
                Ded.SETRANGE(Ded."Pay Period Filter",PayPeriod);
                //Ded.SETRANGE(Ded."Payroll Grouping Filter",Ded."Payroll Grouping Filter"::Management);
                IF Ded.FIND('-') THEN BEGIN
                REPEAT
                Ded.CALCFIELDS(Ded."Total Amount");
                Totalded:=Totalded+Ded."Total Amount";
                UNTIL Ded.NEXT=0;
                END;

                NetPay2:=ABS(GrossPay2+Totalded);

                PayrollHeader.RESET;
                PayrollHeader.SETRANGE("No.",SalaryvoucherNo);
                PayrollHeader.SETRANGE(PayrollHeader."Payroll Period",DateSpecified);
                IF PayrollHeader.FIND('-') THEN BEGIN
                  PayrollLines.RESET;
                  PayrollLines.SETRANGE("Payroll Header",SalaryvoucherNo);
                  PayrollLines.SETRANGE(PayrollLines."Payroll Period",PayrollHeader."Payroll Period");
                  IF PayrollLines.FIND('-') THEN
                  PayrollLines.DELETEALL
                END;
            end;

            trigger OnAfterGetRecord()
            begin
                CompanyInfo.GET;
                CompanyInfo.CALCFIELDS(Picture);
                //exclude deceased pensioner
                IF Employee.Status=Employee.Status::"12" THEN
                CurrReport.SKIP;
                //MESSAGE('%1',PG);
                Employee.SETRANGE("Posting Group",PG);
                Employee.CALCFIELDS(Employee."Total Allowances",Employee."Total Deductions");
                //IF (Employee."Total Allowances"+Employee."Total Deductions")=0 THEN
                IF Employee."Total Allowances"=0 THEN
                CurrReport.SKIP;
                counter:=counter+1;
                NetPay:=Employee."Total Allowances"+Employee."Total Deductions";

                CLEAR(Allowances);
                CLEAR(Deductions);
                CLEAR(OtherEarn);
                CLEAR(OtherDeduct);
                CLEAR(BasicPay);

                Totallowances:=0;
                TotalDeductions:=0;
                //BasicPay := 0;

                FOR i:=1 TO NoOfEarnings DO
                BEGIN
                Assignmat.RESET;
                Assignmat.SETRANGE(Assignmat."Employee No",Employee."No.");
                Assignmat.SETRANGE(Assignmat.Type,Assignmat.Type::Payment);
                //Muraya exclude accrued gratuity
                //Assignmat.SETRANGE(Assignmat."Accrued Gratuity",FALSE);
                //Assignmat.SETRANGE(Assignmat."Negative Earning",FALSE);
                Assignmat.SETRANGE(Assignmat.Code,Earncode[i]);
                Assignmat.SETRANGE(Assignmat."Payroll Period",DateSpecified);
                IF Assignmat.FIND('-') THEN BEGIN
                Assignmat.CALCSUMS(Amount);
                Allowances[i]:=Assignmat.Amount;
                Totallowances:=Totallowances+Allowances[i];
                END ELSE BEGIN
                   IF Earncode[i]='OTHER EARNINGS' THEN BEGIN
                    Allowances[i]:=Employee."Total Allowances"-Totallowances;
                    END
                   ELSE IF Earncode[i]='GROSS PAY' THEN
                    Allowances[i]:=Employee."Total Allowances";
                  END;
                  Employee.CALCFIELDS(Employee."Basic Salary");
                  BasicPay := Employee."Basic Salary";
                END;


                FOR i:=NoOfEarnings+1 TO NoOfEarnings+NoOfDeductions DO
                BEGIN
                Assignmat.RESET;
                Assignmat.SETRANGE(Assignmat."Employee No",Employee."No.");
                Assignmat.SETRANGE(Assignmat.Type,Assignmat.Type::Deduction);
                Assignmat.SETRANGE(Assignmat.Code,Earncode[i]);
                Assignmat.SETRANGE(Assignmat."Payroll Period",DateSpecified);
                IF Assignmat.FIND('-') THEN BEGIN
                Assignmat.CALCSUMS(Amount);
                Allowances[i]:=Assignmat.Amount;
                TotalDeductions:=TotalDeductions+Allowances[i];
                END ELSE BEGIN
                   IF Earncode[i]='OTHER DEDUCTIONS' THEN
                   Allowances[i]:=ABS(Employee."Total Deductions"-TotalDeductions)
                   ELSE IF Earncode[i]='NET PAY' THEN
                  Allowances[i]:=Employee."Total Allowances"+Employee."Total Deductions";
                  END;
                END;



                PayrollHeader.RESET;
                PayrollHeader.SETRANGE("No.",SalaryvoucherNo);
                PayrollHeader.SETRANGE(PayrollHeader."Payroll Period",DateSpecified);
                IF PayrollHeader.FIND('-') THEN BEGIN
                LineNo:=LineNo+1000;
                   PayrollLines."Line No":=LineNo;
                   PayrollLines."Payroll Header":=PayrollHeader."No.";
                   PayrollLines."Payroll Group":=Assignmat."Posting Group Filter";
                   PayrollLines."Employee Name":=Employee."First Name"+' '+Employee."Middle Name"+' '+Employee."Last Name";
                   //PayrollLines."Basic Arrears":=Assignmat."Basic Pay Arrears";
                   PayrollLines."Basic Salary":=BasicPay;
                   PayrollLines."Gross Pay":=Totallowances;
                   PayrollLines.Netpay:=NetPay;
                   PayrollLines."Total Deduction":="Total Deductions";
                   PayrollLines."Personal No.":=Assignmat."Employee No";
                   PayrollLines."Payroll Period":=PayrollHeader."Payroll Period";
                   PayrollLines.INSERT;
                END;
            end;
        }
        dataitem("Payroll Header"; "Payroll Header")
        {
            RequestFilterFields = "No.";
        }
        dataitem("Dimension Value"; "Dimension Value")
        {
            DataItemTableView = sorting("Dimension Code", Code) order(ascending) where("Dimension Code" = const('PAYROLLGROUP'));
            column(Code_DimensionValue; "Dimension Value".Code)
            {
            }
            column(Name_DimensionValue; "Dimension Value".Name)
            {
            }
            column(DepName; DepName)
            {
            }
            column(DepTotals; DepTotals)
            {
            }

            trigger OnPreDataItem()
            begin
                //PayPeriod:="Dimension Value".GETRANGEMIN("Pay Period Filter");
                 PayPeriod:=DateSpecified;
                "Dimension Value".SETRANGE("Dimension Value"."Dimension Code",'PAYROLLGROUP');
                //MESSAGE('%1',PayPeriod);

                IF PayPeriodX.GET(PayPeriod) THEN
                  PayPeriodtext1:=PayPeriodX.Name;
                 Year:=DATE2DMY(PayPeriod,3);
                 PayPeriodtext1:='PAYROLL SUMMARY '+UPPERCASE(PayPeriodtext1)+'-'+ FORMAT(Year);
                 //MESSAGE('%1',PayPeriodtext1);
                //Net Pay
                ///Calculate Gross pay
                EarnRec.RESET;
                EarnRec.SETRANGE(EarnRec."Earning Type",EarnRec."Earning Type"::"Normal Earning");
                EarnRec.SETRANGE(EarnRec."Non-Cash Benefit",FALSE);
                EarnRec.SETRANGE(EarnRec."Pay Period Filter",PayPeriod);
                //EarnRec.SETRANGE(EarnRec."Payroll Grouping Filter",EarnRec."Payroll Grouping Filter"::Management);

                IF EarnRec.FIND('-') THEN BEGIN
                REPEAT
                EarnRec.CALCFIELDS(EarnRec."Total Amount");
                GrossPay2:=GrossPay2+EarnRec."Total Amount";
                UNTIL EarnRec.NEXT=0;
                END;

                Ded.RESET;
                Ded.SETRANGE(Ded."Pay Period Filter",PayPeriod);
                //Ded.SETRANGE(Ded."Payroll Grouping Filter",Ded."Payroll Grouping Filter"::Management);
                IF Ded.FIND('-') THEN BEGIN
                REPEAT
                Ded.CALCFIELDS(Ded."Total Amount");
                Totalded:=Totalded+Ded."Total Amount";
                UNTIL Ded.NEXT=0;
                END;

                NetPay2:=ABS(GrossPay2+Totalded);

                //MESSAGE('%1',GrossPay);
                ///MESSAGE('%1',Totalded);


                //MESSAGE('%1',NetPay2);
            end;

            trigger OnAfterGetRecord()
            begin
                DepTotals:=0;
                DepName:="Dimension Value".Code+' GROSS PAY';

                /*
                AssMatrix.RESET
                AssMatrix.SETRANGE(AssMatrix."Payroll Period",PayPeriod);
                AssMatrix.SETRANGE(AssMatrix."Department Code","Dimension Value".Code);
                AssMatrix.

                */


                EarnRec.RESET;
                EarnRec.SETRANGE(EarnRec."Earning Type",EarnRec."Earning Type"::"Normal Earning");
                EarnRec.SETRANGE(EarnRec."Non-Cash Benefit",FALSE);
                EarnRec.SETRANGE(EarnRec."Pay Period Filter",PayPeriod);
                EarnRec.SETRANGE(EarnRec."Department Filter","Dimension Value".Code);

                IF EarnRec.FIND('-') THEN BEGIN
                REPEAT
                EarnRec.CALCFIELDS(EarnRec."Total Amount");
                DepTotals:=DepTotals+EarnRec."Total Amount";
                TotalGross:=TotalGross+EarnRec."Total Amount";
                UNTIL EarnRec.NEXT=0;
                END;

                IF DepTotals=0 THEN
                CurrReport.SKIP;
            end;
        }
        dataitem(DeductionsX; DeductionsX)
        {
            column(Code_DeductionsX; DeductionsX.Code)
            {
            }
            column(Description_DeductionsX; DeductionsX.Description)
            {
            }
            column(DeductionTotals; DeductionTotals)
            {
            }
            dataitem("Company Information"; "Company Information")
            {
                column(Picture_CompanyInformation; "Company Information".Picture)
                {
                }
                column(Name_CompanyInformation; "Company Information".Name)
                {
                }
            }

            trigger OnPreDataItem()
            begin
                DeductionsX.SETRANGE(DeductionsX."Pay Period Filter",PayPeriod);
            end;

            trigger OnAfterGetRecord()
            begin

                DeductionsX.CALCFIELDS(DeductionsX."Total Amount");
                DeductionTotals:=ABS(DeductionsX."Total Amount");
                //Totalded:=Totalded+DeductionsX."Total Amount";
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/Insertpayrolldetails.rdlc';
        }
    }

    labels
    {
        MasterRoll = 'MASTER ROLL';
    }

    var
        Allowances: array[1000] of Decimal;
        Deductions: array[1000] of Decimal;
        EarnRec: Record EarningsX;
        DedRec: Record DeductionsX;
        Earncode: array[1000] of Code[20];
        deductcode: array[1000] of Code[20];
        EarnDesc: array[1000] of Text[150];
        DedDesc: array[1000] of Text[150];
        i: Integer;
        j: Integer;
        Assignmat: Record "Assignment Matrix-X";
        DateSpecified: Date;
        Totallowances: Decimal;
        TotalDeductions: Decimal;
        OtherEarn: array[1000] of Decimal;
        OtherDeduct: array[1000] of Decimal;
        counter: Integer;
        HRSetup: Record "Human Resources Setup";
        NetPay: Decimal;
        Payroll: Codeunit Payroll3;
        ExcelBuf: Record "Excel Buffer" temporary;
        PrintToExcel: Boolean;
        NoOfEarnings: Integer;
        NoOfDeductions: Integer;
        PG: Code[20];
        Dpt: Code[20];
        Emp: Code[20];
        GrossPay: array[1000] of Decimal;
        DepName: Text[100];
        PayPeriod: Date;
        AssMatrix: Record "Assignment Matrix-X";
        DepTotals: Decimal;
        TotalGross: Decimal;
        DeductionTotals: Decimal;
        Totalded: Decimal;
        Ded: Record DeductionsX;
        PayPeriodX: Record "Payroll PeriodX";
        Year: Integer;
        PayPeriodtext1: Text[100];
        GrossPay2: Decimal;
        NetPay2: Decimal;
        CompanyInfo: Record "Company Information";
        PayrollLines: Record "Payroll Lines";
        PayrollHeader: Record "Payroll Header";
        LineNo: Integer;
        BasicPay: Decimal;
        SalaryvoucherNo: Code[50];

    trigger OnPreReport()
    begin
         SalaryvoucherNo:="Payroll Header".GETFILTER("No.");
         DateSpecified:=Employee.GETRANGEMIN(Employee."Pay Period Filter");
         PG:=Employee.GETFILTER("Posting Group");
         EarnRec.RESET;
         //EarnRec.SETRANGE("Show on Master Roll",TRUE);
         EarnRec.SETRANGE("Non-Cash Benefit",FALSE);
         EarnRec.SETRANGE("Pay Period Filter",DateSpecified);
         IF EarnRec.FIND('-') THEN
         REPEAT
         EarnRec.CALCFIELDS("Total Amount");
         IF EarnRec."Total Amount"<>0 THEN
         BEGIN
         i:=i+1;
         Earncode[i]:=EarnRec.Code;
         EarnDesc[i]:=EarnRec.Description;
         NoOfEarnings:=NoOfEarnings+1;
         END;
         UNTIL EarnRec.NEXT=0;

         //Add other earnings
         NoOfEarnings:=NoOfEarnings+1;
         i:=i+1;
         Earncode[i]:='Basic Arrears';
         EarnDesc[i]:='Basic Arrears';
         NoOfEarnings:=NoOfEarnings+1;
         i:=i+1;
         Earncode[i]:='Gross Pay';
         EarnDesc[i]:='Gross Pay';

         //

         DedRec.RESET;
         DedRec.SETRANGE(DedRec."Show on Master Roll",TRUE);
         DedRec.SETRANGE("Pay Period Filter",DateSpecified);
         IF DedRec.FIND('-') THEN
         REPEAT

         DedRec.CALCFIELDS("Total Amount");
         IF DedRec."Total Amount"<>0 THEN
         BEGIN
         i:=i+1;
         Earncode[i]:=DedRec.Code;
         EarnDesc[i]:=DedRec.Description;
         NoOfDeductions:=NoOfDeductions+1;
         END;
         UNTIL DedRec.NEXT=0;


        //Add other deductions and Net Pay
         NoOfDeductions:=NoOfDeductions+1;
         i:=i+1;
         Earncode[i]:='OTHER DEDUCTIONS';
         EarnDesc[i]:='OTHER DEDUCTIONS';

         NoOfDeductions:=NoOfDeductions+1;
         i:=i+1;
         Earncode[i]:='NET PAY';
         EarnDesc[i]:='NET PAY';
         //
    end;
}

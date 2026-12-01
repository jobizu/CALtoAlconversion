report 69033 "Employee Master Roll"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Employee; Employee)
        {
            RequestFilterFields = "Pay Period Filter";
            column(No_Employee; Employee."No.")
            {
            }
            column(Employee_Name; "First Name" + ' '+"Middle Name"+' '+"Last Name")
            {
            }
            column(DateSpecified; DateSpecified)
            {
            }
            column(Dept; Employee."Global Dimension 1 Code")
            {
            }
            column(counter; counter)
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

                trigger OnPreDataItem()
                begin
                    Integer.SETRANGE(Number,1,i);
                end;
            }

            trigger OnAfterGetRecord()
            begin

                Employee.CALCFIELDS(Employee."Total Allowances",Employee."Total Deductions");
                IF (Employee."Total Allowances"+Employee."Total Deductions")=0 THEN
                CurrReport.SKIP;
                counter:=counter+1;
                NetPay:=Employee."Total Allowances"+Employee."Total Deductions";




                CLEAR(Allowances);
                CLEAR(Deductions);

                OtherEarn:=0;
                OtherDeduct:=0;
                Totallowances:=0;
                OtherDeduct:=0;
                TotalDeductions:=0;

                FOR i:=1 TO NoOfEarnings DO
                BEGIN
                Assignmat.RESET;
                Assignmat.SETRANGE(Assignmat."Employee No",Employee."No.");
                Assignmat.SETRANGE(Assignmat.Type,Assignmat.Type::Payment);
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
                   Allowances[i]:=-ABS(Employee."Total Deductions"-TotalDeductions)
                  ELSE IF Earncode[i]='NET PAY' THEN
                  Allowances[i]:=Employee."Total Allowances"+Employee."Total Deductions";
                END;
                END;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/EmployeeMasterRoll.rdlc';
        }
    }

    labels
    {
        MasterRoll = 'MASTER ROLL';
    }

    var
        Allowances: array[100] of Decimal;
        Deductions: array[100] of Decimal;
        EarnRec: Record EarningsX;
        DedRec: Record DeductionsX;
        Earncode: array[100] of Code[20];
        deductcode: array[100] of Code[20];
        EarnDesc: array[100] of Text[150];
        DedDesc: array[100] of Text[150];
        i: Integer;
        j: Integer;
        Assignmat: Record "Assignment Matrix-X";
        DateSpecified: Date;
        Totallowances: Decimal;
        TotalDeductions: Decimal;
        OtherEarn: Decimal;
        OtherDeduct: Decimal;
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

    trigger OnPreReport()
    begin

         DateSpecified:=Employee.GETRANGEMIN(Employee."Pay Period Filter");

         EarnRec.RESET;
         EarnRec.SETRANGE("Show on Master Roll",TRUE);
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
         Earncode[i]:='OTHER EARNINGS';
         EarnDesc[i]:='OTHER EARNINGS';
         NoOfEarnings:=NoOfEarnings+1;
         i:=i+1;
         Earncode[i]:='GROSS PAY';
         EarnDesc[i]:='GROSS PAY';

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

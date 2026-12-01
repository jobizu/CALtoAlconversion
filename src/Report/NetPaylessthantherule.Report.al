report 89029 "Net Pay less than the rule"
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

                Employee.CALCFIELDS(Employee."Total Allowances",Employee."Total Deductions","Total Statutory");
                IF (Employee."Total Allowances"+Employee."Total Deductions")=0 THEN
                CurrReport.SKIP;
                counter:=counter+1;
                NetPay:=Employee."Total Allowances"+Employee."Total Deductions";

                IF Assignmat.GET(Employee."No.",Assignmat.Type::Deduction,HRSetup."Net Pay Advance Code",DateSpecified) THEN
                 NetPayAdvance:=Assignmat.Amount
                ELSE
                 NetPayAdvance:=0;


                IF (((Employee."Total Allowances"+Employee."Total Deductions")=0) AND (NetPayAdvance=0))  THEN
                CurrReport.SKIP;



                IF (Employee."Total Allowances"+Employee."Total Deductions")>1/3*(Employee."Total Allowances"+Employee."Total Statutory") THEN
                CurrReport.SKIP;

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
                   CASE TRUE OF
                   Earncode[i]='OTHER DEDUCTIONS':
                    Allowances[i]:=-ABS(Employee."Total Deductions"-TotalDeductions);
                   Earncode[i]='NET PAY':
                    Allowances[i]:=Employee."Total Allowances"+Employee."Total Deductions";
                   Earncode[i]='1/3 NET PAY':
                    Allowances[i]:=1/3*(Employee."Total Allowances"+Employee."Total Statutory");
                   Earncode[i]='DIFFERENCE':
                    Allowances[i]:=(Employee."Total Deductions"+"Total Allowances")-1/3*(Employee."Total Allowances"+Employee."Total Statutory");
                  //
                  END;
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
            LayoutFile = './src/Report/Layouts/NetPaylessthantherule.rdlc';
        }
    }

    labels
    {
        MasterRoll = 'NET PAY LESS THAN A THIRD';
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
        NetPayAdvance: Decimal;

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

        //1/3 Net Pay and the Difference
         NoOfDeductions:=NoOfDeductions+1;
         i:=i+1;
         Earncode[i]:='1/3 NET PAY';
         EarnDesc[i]:='1/3 Net Pay';

         NoOfDeductions:=NoOfDeductions+1;
         i:=i+1;
         Earncode[i]:='DIFFERENCE';
         EarnDesc[i]:='Difference';
         //


        HRSetup.GET;
        HRSetup.TESTFIELD("Net Pay Advance Code");
    end;
}

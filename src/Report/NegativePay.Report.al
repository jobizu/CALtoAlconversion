report 69014 "Negative Pay"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Employee; Employee)
        {
            DataItemTableView = sorting("No.") order(ascending);
            RequestFilterFields = "Pay Period Filter", "No.", Status;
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
            column(UPPERCASE_FORMAT_DateSpecified_0___month_text___year4____; UPPERCASE(FORMAT(DateSpecified,0,'<month text> <year4>')))
            {
            }
            column(EarnDesc_1_; EarnDesc[1])
            {
            }
            column(EarnDesc_2_; EarnDesc[2])
            {
            }
            column(EarnDesc_3_; EarnDesc[3])
            {
            }
            column(DedDesc_1_; DedDesc[1])
            {
            }
            column(DedDesc_2_; DedDesc[2])
            {
            }
            column(DedDesc_3_; DedDesc[3])
            {
            }
            column(DedDesc_4_; DedDesc[4])
            {
            }
            column(Other_Deductions_; 'Other Deductions')
            {
            }
            column(Net_Pay_; 'Net Pay')
            {
            }
            column(PF_No__; 'PF No.')
            {
            }
            column(Name_; 'Name')
            {
            }
            column(First_Name_________Middle_Name_______Last_Name_; "First Name" + ' '+"Middle Name"+' '+"Last Name")
            {
            }
            column(Employee__No__; "No.")
            {
            }
            column(Allowances_1_; Allowances[1])
            {
            }
            column(Allowances_2_; Allowances[2])
            {
            }
            column(Allowances_2__Control1000000013; Allowances[2])
            {
            }
            column(OtherEarn; OtherEarn)
            {
            }
            column(Deductions_1_; Deductions[1])
            {
            }
            column(Deductions_2_; Deductions[2])
            {
            }
            column(Deductions_3_; Deductions[3])
            {
            }
            column(Deductions_4_; Deductions[4])
            {
            }
            column(OtherDeduct; OtherDeduct)
            {
            }
            column(Employee__Total_Deductions___Total_Allowances1_; Employee."Total Deductions"+"Total Allowances1")
            {
            }
            column(Allowances_1__Control1000000009; Allowances[1])
            {
            }
            column(Allowances_2__Control1000000018; Allowances[2])
            {
            }
            column(Allowances_2__Control1000000032; Allowances[2])
            {
            }
            column(OtherEarn_Control1000000033; OtherEarn)
            {
            }
            column(Deductions_1__Control1000000034; Deductions[1])
            {
            }
            column(Deductions_2__Control1000000035; Deductions[2])
            {
            }
            column(Deductions_3__Control1000000036; Deductions[3])
            {
            }
            column(Deductions_4__Control1000000037; Deductions[4])
            {
            }
            column(OtherDeduct_Control1000000038; OtherDeduct)
            {
            }
            column(Employee__Total_Deductions___Total_Allowances1__Control1000000039; Employee."Total Deductions"+"Total Allowances1")
            {
            }
            column(STRSUBSTNO__Employees__1__counter_; STRSUBSTNO('Employees=%1',counter))
            {
            }
            column(MASTER_ROLL_NEGATIVE_PAYCaption; MASTER_ROLL_NEGATIVE_PAYCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Other_AllowancesCaption; Other_AllowancesCaptionLbl)
            {
            }

            trigger OnPreDataItem()
            begin
                // BC29: CREATETOTALS is not supported; totals belong in the report layout
                // CurrReport.CREATETOTALS(Allowances,Deductions,OtherEarn,OtherDeduct);
            end;

            trigger OnAfterGetRecord()
            begin
                Employee.CALCFIELDS(Employee."Total Allowances1",Employee."Total Deductions");
                IF (Employee."Total Allowances1"+Employee."Total Deductions")>=0 THEN
                CurrReport.SKIP;

                counter:=counter+1;
                FOR i:=1 TO 10 DO
                BEGIN
                CLEAR(Allowances[i]);
                CLEAR(Deductions[i]);
                END;
                OtherEarn:=0;
                OtherDeduct:=0;
                Totallowances:=0;
                OtherDeduct:=0;
                TotalDeductions:=0;

                FOR i:=1 TO 10 DO
                BEGIN
                Assignmat.RESET;
                Assignmat.SETRANGE(Assignmat."Employee No",Employee."No.");
                Assignmat.SETRANGE(Assignmat.Type,Assignmat.Type::Payment);
                Assignmat.SETRANGE(Assignmat.Code,Earncode[i]);
                Assignmat.SETRANGE(Assignmat."Payroll Period",DateSpecified);
                IF Assignmat.FIND('-') THEN
                Allowances[i]:=Assignmat.Amount;
                Totallowances:=Totallowances+Allowances[i];
                END;
                OtherEarn:=Employee."Total Allowances1"-Totallowances;

                FOR i:=1 TO 10 DO
                BEGIN
                Assignmat.RESET;
                Assignmat.SETRANGE(Assignmat."Employee No",Employee."No.");
                Assignmat.SETRANGE(Assignmat.Type,Assignmat.Type::Deduction);
                Assignmat.SETRANGE(Assignmat.Code,deductcode[i]);
                Assignmat.SETRANGE(Assignmat."Payroll Period",DateSpecified);
                IF Assignmat.FIND('-') THEN
                Deductions[i]:=ABS(Assignmat.Amount);
                TotalDeductions:=TotalDeductions+Deductions[i];
                END;
                OtherDeduct:=ABS(Employee."Total Deductions"+TotalDeductions);
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/NegativePay.rdlc';
        }
    }

    var
        Allowances: array[20] of Decimal;
        Deductions: array[20] of Decimal;
        EarnRec: Record EarningsX;
        DedRec: Record DeductionsX;
        Earncode: array[20] of Code[10];
        deductcode: array[20] of Code[10];
        EarnDesc: array[20] of Text[30];
        DedDesc: array[20] of Text[30];
        i: Integer;
        j: Integer;
        Assignmat: Record "Assignment Matrix-X";
        DateSpecified: Date;
        Totallowances: Decimal;
        TotalDeductions: Decimal;
        OtherEarn: Decimal;
        OtherDeduct: Decimal;
        counter: Integer;
        MASTER_ROLL_NEGATIVE_PAYCaptionLbl: Label 'MASTER ROLL-NEGATIVE PAY';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Other_AllowancesCaptionLbl: Label 'Other Allowances';

    trigger OnPreReport()
    begin

         DateSpecified:=Employee.GETRANGEMIN(Employee."Pay Period Filter");

         EarnRec.RESET;
         EarnRec.SETRANGE(EarnRec."Show on Master Roll",TRUE);
         IF EarnRec.FIND('-') THEN
         REPEAT
         i:=i+1;
         Earncode[i]:=EarnRec.Code;
         EarnDesc[i]:=EarnRec.Description;
         UNTIL EarnRec.NEXT=0;


        DedRec.RESET;
         DedRec.SETRANGE(DedRec."Show on Master Roll",TRUE);
         IF DedRec.FIND('-') THEN
         REPEAT
         j:=j+1;
         deductcode[j]:=DedRec.Code;
         DedDesc[j]:=    DedRec.Description;
         UNTIL DedRec.NEXT=0;
    end;
}

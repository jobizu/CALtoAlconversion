report 69002 "Master Roll Report"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Employee; Employee)
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "Pay Period Filter", "No.", "Posting Group", Department, Status;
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
            column(TIME; TIME)
            {
            }
            column(CoRec_Picture; CoRec.Picture)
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
            column(DedDesc_3_; DedDesc[12])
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
            column(Employee__No__; "No.")
            {
            }
            column(Allowances_1_; Allowances[1])
            {
            }
            column(Allowances_2_; Allowances[2])
            {
            }
            column(Allowances_3_; Allowances[3])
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
            column(Deductions_3_; Deductions[12])
            {
            }
            column(Deductions_4_; Deductions[4])
            {
            }
            column(OtherDeduct; OtherDeduct)
            {
            }
            column(NetPay; NetPay)
            {
            }
            column(First_Name_________Middle_Name_______Last_Name_; "First Name" + ' '+"Middle Name"+' '+"Last Name")
            {
            }
            column(Allowances_1__Control1000000009; Allowances[1])
            {
            }
            column(Allowances_2__Control1000000018; Allowances[2])
            {
            }
            column(Allowances_3__Control1000000032; Allowances[3])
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
            column(Deductions_3__Control1000000036; Deductions[12])
            {
            }
            column(Deductions_4__Control1000000037; Deductions[4])
            {
            }
            column(OtherDeduct_Control1000000038; OtherDeduct)
            {
            }
            column(NetPay_Control1000000039; NetPay)
            {
            }
            column(STRSUBSTNO__Employees__1__counter_; STRSUBSTNO('Employees=%1',counter))
            {
            }
            column(Prepared_By________________________________________________; 'Prepared By.....................................................')
            {
            }
            column(Approved_By_____________________________________________; 'Approved By....................................................')
            {
            }
            column(Approved_By_______________________________________; 'Approved By............................................')
            {
            }
            column(MASTER_ROLLCaption; MASTER_ROLLCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Other_AllowancesCaption; Other_AllowancesCaptionLbl)
            {
            }
            column(PostingGroup_Employee; Employee."Posting Group")
            {
            }

            trigger OnPreDataItem()
            begin
                // BC29: CREATETOTALS is not supported; totals belong in the report layout
                // CurrReport.CREATETOTALS(Allowances,Deductions,OtherEarn,OtherDeduct,NetPay);
                 HRSetup.GET;
            end;

            trigger OnAfterGetRecord()
            begin
                Employee.CALCFIELDS(Employee."Total Allowances",Employee."Total Deductions");
                IF (Employee."Total Allowances"+Employee."Total Deductions")=0 THEN
                CurrReport.SKIP;
                counter:=counter+1;
                NetPay:=Employee."Total Allowances"+Employee."Total Deductions";

                NetPay:=PayrollMgt.PayrollRounding(NetPay);


                FOR i:=1 TO 13 DO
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
                OtherEarn:=Employee."Total Allowances"-Totallowances;

                FOR i:=1 TO 13 DO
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
                OtherDeduct:=ABS(Employee."Total Deductions"+TotalDeductions-Employee."Cumm. PAYE");
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/MasterRollReport.rdlc';
        }
    }

    var
        Allowances: array[20] of Decimal;
        Deductions: array[20] of Decimal;
        EarnRec: Record EarningsX;
        DedRec: Record DeductionsX;
        Earncode: array[40] of Code[40];
        deductcode: array[50] of Code[40];
        EarnDesc: array[40] of Text[40];
        DedDesc: array[50] of Text[40];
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
        PayrollMgt: Codeunit Payroll3;
        CoRec: Record "Company Information";
        MASTER_ROLLCaptionLbl: Label 'MASTER ROLL';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Other_AllowancesCaptionLbl: Label 'Other Allowances';

    trigger OnPreReport()
    begin

         DateSpecified:=Employee.GETRANGEMIN(Employee."Pay Period Filter");

         EarnRec.RESET;
         EarnRec.SETRANGE(EarnRec."Show on Master Roll",TRUE);
         IF EarnRec.FINDSET THEN BEGIN
         REPEAT
         i:=i+1;
         Earncode[i]:=EarnRec.Code;
         EarnDesc[i]:=EarnRec.Description;
         UNTIL EarnRec.NEXT=0;
         END;

        DedRec.RESET;
         DedRec.SETRANGE(DedRec."Show on Master Roll",TRUE);
         IF DedRec.FIND('-') THEN
         REPEAT
         j:=j+1;
         deductcode[j]:=DedRec.Code;
         DedDesc[j]:=    DedRec.Description;
         UNTIL DedRec.NEXT=0;
         CoRec.GET;
         CoRec.CALCFIELDS(Picture);
    end;
}

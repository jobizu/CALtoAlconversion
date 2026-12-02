report 69069 "Employee Biodata"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Employee; Employee)
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "Pay Period Filter", "No.", "Posting Group";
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
            column(Deductions_3_; Deductions[3])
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
            column(Deductions_3__Control1000000036; Deductions[3])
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
            column(Prepared_By______________________________________________________; 'Prepared By.....................................................')
            {
            }
            column(Approved_By_____________________________________________________; 'Approved By....................................................')
            {
            }
            column(Approved_By_____________________________________________; 'Approved By............................................')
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

            trigger OnPreDataItem()
            begin
                // BC29: CREATETOTALS is not supported; totals belong in the report layout
                // CurrReport.CREATETOTALS(Allowances,Deductions,OtherEarn,OtherDeduct,NetPay);
                 HRSetup.GET;

                MakeExcelHeader;
            end;

            trigger OnAfterGetRecord()
            begin
                GrossPay:=0;
                TaxRelief:=0;
                EmployerPension:=0;
                EmployerNSSF:=0;
                TotalDed:=0;
                Department:='';
                Dep:='';
                ProfitCtr:='';
                Branch1:='';
                PayPoint1:='';
                Classification1:='';
                Rank1:='';
                JobTitle:='';

                PayModE:='';
                BankCode:='';
                BankAccount:='';
                NSSF1:='';
                PIN:='';
                ID:='';
                DateJoined:=0D;
                DateLeft:=0D;
                DateBorn:=0D;
                NHIF1:='';


                HRSetup.GET;
                HRSetup.TESTFIELD(HRSetup."Net Pay Advance Code");

                Employee.CALCFIELDS(Employee."Total Allowances",Employee."Total Deductions",Employee."Total Allowances1");
                Employee.CALCFIELDS(Employee.Branch,Employee.Paypoint,Employee."Staffing Group",Employee.Department);
                //IF (Employee."Total Allowances"+Employee."Total Deductions")=0 THEN

                IF Assignmat.GET(Employee."No.",Assignmat.Type::Deduction,HRSetup."Net Pay Advance Code",DateSpecified) THEN
                NetPayAdvance:=Assignmat.Amount
                ELSE
                NetPayAdvance:=0;


                IF (((Employee."Total Allowances1"+Employee."Total Deductions")=0) AND (NetPayAdvance=0))  THEN
                CurrReport.SKIP;

                TotalDed:=ABS(Employee."Total Deductions");
                counter:=counter+1;
                NetPay:=Employee."Total Allowances"+Employee."Total Deductions";

                NetPay:=PayrollMgt.PayrollRounding(NetPay);


                FOR i:=1 TO 10 DO
                BEGIN
                CLEAR(Allowances[i]);
                CLEAR(Deductions[i]);
                CLEAR(Allowances2[i]);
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



                /*

                //BEGIN
                Assignmat.RESET;
                Assignmat.SETRANGE(Assignmat."Employee No",Employee."No.");
                Assignmat.SETRANGE(Assignmat.Type,Assignmat.Type::Payment);
                Assignmat.SETRANGE(Assignmat."Payroll Period",DateSpecified);
                IF Assignmat.FIND('-') THEN BEGIN
                Department:=Assignmat."Department Code";

                END;
                //END;
                */



                /*

                EarnRec.RESET;
                EarnRec.SETRANGE(EarnRec."Earning Type",EarnRec."Earning Type"::"Normal Earning");
                EarnRec.SETRANGE(EarnRec."Non-Cash Benefit",FALSE);
                IF DateSpecified<>0D THEN
                EarnRec.SETRANGE(EarnRec."Pay Period Filter",DateSpecified);
                IF PostingGrp<>'' THEN
                EarnRec.SETRANGE(EarnRec."Posting Group Filter",PostingGrp);
                EarnRec.CALCFIELDS(EarnRec."Total Amount");
                EarnRec.SETFILTER(EarnRec."Total Amount",'<>%1',0);


                k:=1;
                IF EarnRec.FIND('-') THEN BEGIN
                REPEAT

                IF Assignmat.GET(Employee."No.",Assignmat.Type::Payment,EarnRec.Code,DateSpecified) THEN
                Allowances[k]:=Assignmat.Amount
                ELSE
                Allowances[k]:=0;

                IF EarnRec."Show No.of Days"=TRUE THEN BEGIN
                 k:=k+1;
                Allowances[k]:=Assignmat."Days Worked/Lost";
                END;

                IF EarnRec."Show No.of Hours"=TRUE THEN BEGIN
                 k:=k+1;
                Allowances[k]:=Assignmat."No. Of Hours";
                END;

                 k:=k+1;

                UNTIL EarnRec.NEXT=0;

                END;


                //Non-Cash Benefit.
                EarnRec.RESET;
                EarnRec.SETRANGE(EarnRec."Earning Type",EarnRec."Earning Type"::"Normal Earning");
                EarnRec.SETRANGE(EarnRec."Non-Cash Benefit",TRUE);
                IF DateSpecified<>0D THEN
                EarnRec.SETRANGE(EarnRec."Pay Period Filter",DateSpecified);
                IF PostingGrp<>'' THEN
                EarnRec.SETRANGE(EarnRec."Posting Group Filter",PostingGrp);
                EarnRec.CALCFIELDS(EarnRec."Total Amount");
                EarnRec.SETFILTER(EarnRec."Total Amount",'<>%1',0);


                m:=1;
                IF EarnRec.FIND('-') THEN BEGIN
                REPEAT

                IF Assignmat.GET(Employee."No.",Assignmat.Type::Payment,EarnRec.Code,DateSpecified) THEN
                Allowances2[m]:=Assignmat.Amount
                ELSE
                Allowances2[m]:=0;

                IF EarnRec."Show No.of Days"=TRUE THEN BEGIN
                m:=m+1;
                Allowances2[m]:=Assignmat."Days Worked/Lost";
                END;

                IF EarnRec."Show No.of Hours"=TRUE THEN BEGIN
                 m:=m+1;
                 Allowances2[m]:=0;
                Allowances2[m]:=Assignmat."No. Of Hours";
                END;

                 m:=m+1;

                UNTIL EarnRec.NEXT=0;

                END;
                ///end Non-Cash Benefit.

                */


                /*

                ///Calculate Tax Relief
                EarnRec.RESET;
                EarnRec.SETRANGE(EarnRec."Earning Type",EarnRec."Earning Type"::"Tax Relief");
                //EarnRec.SETRANGE(EarnRec."Non-Cash Benefit",FALSE);

                IF EarnRec.FIND('-') THEN BEGIN
                REPEAT

                //ExcelBuf.AddColumn(EarnRec.Description,FALSE,'',TRUE,FALSE,FALSE,'@');
                //FOR i:=1 TO 10 DO
                //BEGIN
                Assignmat.RESET;
                Assignmat.SETRANGE(Assignmat."Employee No",Employee."No.");
                Assignmat.SETRANGE(Assignmat.Type,Assignmat.Type::Payment);
                Assignmat.SETRANGE(Assignmat.Code,EarnRec.Code);
                Assignmat.SETRANGE(Assignmat."Payroll Period",DateSpecified);
                IF Assignmat.FIND('-') THEN BEGIN

                //Allowances[k]:=Assignmat.Amount;
                //Totallowances:=Totallowances+Allowances[i];
                //END;
                //Dep:=Assignmat."Department Code";

                TaxRelief:=TaxRelief+Assignmat.Amount;
                END;
                // k:=k+1;
                UNTIL EarnRec.NEXT=0;
                END;

                //end Tax releif

                //Employer Pension
                DedRec.RESET;
                //DedRec.SETRANGE();
                IF DateSpecified<>0D THEN
                DedRec.SETRANGE(DedRec."Pay Period Filter",DateSpecified);
                DedRec.SETRANGE(DedRec."Pension Scheme",TRUE);
                IF PostingGrp<>'' THEN
                DedRec.SETRANGE(DedRec."Posting Group Filter",PostingGrp);
                DedRec.SETFILTER(DedRec.Description,'<>%1','NSSF');
                DedRec.CALCFIELDS(DedRec."Total Amount Employer");
                DedRec.SETFILTER(DedRec."Total Amount Employer",'<>%1',0);


                IF DedRec.FIND('-') THEN BEGIN
                //REPEAT
                REPEAT
                Assignmat.RESET;
                Assignmat.SETRANGE(Assignmat."Employee No",Employee."No.");
                Assignmat.SETRANGE(Assignmat.Type,Assignmat.Type::Deduction);
                Assignmat.SETRANGE(Assignmat.Code,DedRec.Code);
                Assignmat.SETRANGE(Assignmat."Payroll Period",DateSpecified);
                IF Assignmat.FIND('-') THEN BEGIN

                REPEAT
                //Deductions[L]:=Assignmat.Amount;

                //Totallowances:=Totallowances+Allowances[i];
                //END;
                EmployerPension:=EmployerPension+Assignmat."Employer Amount";
                //GrossPay:=GrossPay+Assignmat.Amount;

                UNTIL Assignmat.NEXT=0;
                 END;

                UNTIL DedRec.NEXT=0
                 END;

                //END;
                //end Employer pension

                //Employer NSSF
                DedRec.RESET;
                //DedRec.SETRANGE();
                IF DateSpecified<>0D THEN
                DedRec.SETRANGE(DedRec."Pay Period Filter",DateSpecified);
                DedRec.SETRANGE(DedRec."Pension Scheme",TRUE);
                IF PostingGrp<>'' THEN
                DedRec.SETRANGE(DedRec."Posting Group Filter",PostingGrp);
                DedRec.SETFILTER(DedRec.Description,'=%1','NSSF');
                DedRec.CALCFIELDS(DedRec."Total Amount Employer");
                DedRec.SETFILTER(DedRec."Total Amount Employer",'<>%1',0);


                IF DedRec.FIND('-') THEN BEGIN
                REPEAT
                Assignmat.RESET;
                Assignmat.SETRANGE(Assignmat."Employee No",Employee."No.");
                Assignmat.SETRANGE(Assignmat.Type,Assignmat.Type::Deduction);
                Assignmat.SETRANGE(Assignmat.Code,DedRec.Code);
                Assignmat.SETRANGE(Assignmat."Payroll Period",DateSpecified);
                IF Assignmat.FIND('-') THEN BEGIN

                REPEAT
                //Deductions[L]:=Assignmat.Amount;

                //Totallowances:=Totallowances+Allowances[i];
                //END;
                EmployerNSSF:=EmployerNSSF+Assignmat."Employer Amount";
                //GrossPay:=GrossPay+Assignmat.Amount;

                UNTIL Assignmat.NEXT=0;
                 END;





                UNTIL DedRec.NEXT=0;
                END;
                //end Employer NSSF


                ///Calculate Gross pay
                EarnRec.RESET;
                EarnRec.SETRANGE(EarnRec."Earning Type",EarnRec."Earning Type"::"Normal Earning");
                EarnRec.SETRANGE(EarnRec."Non-Cash Benefit",FALSE);

                IF EarnRec.FIND('-') THEN BEGIN
                REPEAT

                //ExcelBuf.AddColumn(EarnRec.Description,FALSE,'',TRUE,FALSE,FALSE,'@');
                //FOR i:=1 TO 10 DO
                //BEGIN
                Assignmat.RESET;
                Assignmat.SETRANGE(Assignmat."Employee No",Employee."No.");
                Assignmat.SETRANGE(Assignmat.Type,Assignmat.Type::Payment);
                Assignmat.SETRANGE(Assignmat.Code,EarnRec.Code);
                Assignmat.SETRANGE(Assignmat."Payroll Period",DateSpecified);
                IF Assignmat.FIND('-') THEN BEGIN

                //Allowances[k]:=Assignmat.Amount;
                //Totallowances:=Totallowances+Allowances[i];
                //END;
                //Dep:=Assignmat."Department Code";

                GrossPay:=GrossPay+Assignmat.Amount;
                END;
                // k:=k+1;
                UNTIL EarnRec.NEXT=0;
                END;


                DedRec.RESET;
                //DedRec.SETRANGE();
                IF DateSpecified<>0D THEN
                DedRec.SETRANGE(DedRec."Pay Period Filter",DateSpecified);
                IF PostingGrp<>'' THEN
                DedRec.SETRANGE(DedRec."Posting Group Filter",PostingGrp);
                DedRec.CALCFIELDS(DedRec."Total Amount");
                DedRec.SETFILTER(DedRec."Total Amount",'<>%1',0);

                L:=1;
                IF DedRec.FIND('-') THEN BEGIN
                REPEAT
                Assignmat.RESET;
                Assignmat.SETRANGE(Assignmat."Employee No",Employee."No.");
                Assignmat.SETRANGE(Assignmat.Type,Assignmat.Type::Deduction);
                Assignmat.SETRANGE(Assignmat.Code,DedRec.Code);
                Assignmat.SETRANGE(Assignmat."Payroll Period",DateSpecified);
                IF Assignmat.FIND('-') THEN BEGIN
                Deductions[L]:=Assignmat.Amount;

                //Totallowances:=Totallowances+Allowances[i];
                //END;

                //GrossPay:=GrossPay+Assignmat.Amount;
                 END;
                 L:=L+1;


                UNTIL DedRec.NEXT=0;
                END;
                */




                Dep:=Employee.Department;
                ProfitCtr:=Employee."Global Dimension 2 Code";
                Branch1:=Employee.Branch;
                PayPoint1:=Employee.Paypoint;
                Classification1:=Employee.Classification;
                PayrollGroup:=Employee."Posting Group";
                JobTitle:=Employee."Job Title";
                Rank1:=FORMAT(Employee.Rank);

                PayModE:=FORMAT(Employee."Pay Mode");
                BankCode:=Employee."Employee's Bank"+Employee."Bank Branch";
                BankAccount:=Employee."Bank Account Number";
                NSSF1:=Employee."Social Security No.";
                NHIF1:=Employee."N.H.I.F No";
                PIN:=Employee."P.I.N";
                ID:=Employee."ID Number";
                IF Employee."Employment Date"<>0D THEN
                DateJoined:=Employee."Employment Date"
                ELSE
                DateJoined:=Employee."Date Of Join";
                DateLeft:=Employee."Termination Date";
                DateBorn:=Employee."Birth Date";


                MakeExcelDataBody;
            end;

            trigger OnPostDataItem()
            begin
                MakeExcelFooter;
                CreateExcelbook;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/EmployeeBiodata.rdlc';
        }
    }

    var
        Allowances: array[200] of Decimal;
        Deductions: array[200] of Decimal;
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
        HRSetup: Record "Human Resources Setup";
        NetPay: Decimal;
        PayrollMgt: Codeunit Payroll3;
        CoRec: Record "Company Information";
        ExcelBuf: Record "Excel Buffer" temporary;
        Text002: Label 'MASTER ROLL';
        Text001: Label 'KS';
        Dep: Code[20];
        EarningsCount: Integer;
        DeductionsCount: Integer;
        k: Integer;
        GrossPay: Decimal;
        L: Integer;
        "S/NO": Integer;
        ProfitCtr: Code[20];
        Branch1: Code[20];
        PayPoint1: Code[20];
        EarnCount: Integer;
        EarnAmount: Decimal;
        PostingGrp: Code[20];
        PosGrp: Record "Employee Posting GroupX";
        PayrollGroup: Code[20];
        NetPayAdvance: Decimal;
        m: Integer;
        Allowances2: array[200] of Decimal;
        TaxRelief: Decimal;
        EmployerPension: Decimal;
        EmployerNSSF: Decimal;
        TotalDed: Decimal;
        JobTitle: Text[100];
        Rank1: Text[100];
        PayModE: Text[100];
        BankCode: Code[10];
        BankAccount: Code[100];
        NSSF1: Text[50];
        PIN: Text[50];
        ID: Text[50];
        DateJoined: Date;
        DateLeft: Date;
        DateBorn: Date;
        NHIF1: Text[100];
        Classification1: Code[20];
        MASTER_ROLLCaptionLbl: Label 'MASTER ROLL';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Other_AllowancesCaptionLbl: Label 'Other Allowances';

    procedure CreateExcelbook()
    begin
        /*
        ExcelBuf.CreateBook;
        ExcelBuf.CreateSheet(Text002,Text001,COMPANYNAME,USERID);
        ExcelBuf.GiveUserControl;
        ERROR('');

        */

        //ExcelBuf.CreateBookAndOpenExcel(Text002,Text001,COMPANYNAME,USERID);
        ExcelBuf.CreateBookAndOpenExcel('C:\Payroll\Employee Biodata.xlsx',Text002,Text001,COMPANYNAME,USERID);
        ERROR('');
    end;

    procedure MakeExcelDataBody()
    var
        BlankFiller: Text[250];
    begin

        BlankFiller := PADSTR(' ',MAXSTRLEN(BlankFiller),' ');

        ExcelBuf.NewRow;
        ExcelBuf.AddColumn(counter,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn(Employee."No.",FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        //ExcelBuf.AddColumn(Employee."Last Name",FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn(Employee."First Name"+' '+Employee."Middle Name"
        +' '+Employee."Last Name",FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(JobTitle,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(Rank1,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(ProfitCtr,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(Branch1,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(Dep,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(PayPoint1,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(Classification1,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(PayrollGroup,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);

        ExcelBuf.AddColumn(PayModE,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(BankCode,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(BankAccount,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(NSSF1,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(NHIF1,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(PIN,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(ID,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(DateJoined,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(DateLeft,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(DateBorn,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);


        /*
        EarnRec.RESET;
        EarnRec.SETRANGE(EarnRec."Earning Type",EarnRec."Earning Type"::"Normal Earning");
        EarnRec.SETRANGE(EarnRec."Non-Cash Benefit",FALSE);
        IF DateSpecified<>0D THEN
        EarnRec.SETRANGE(EarnRec."Pay Period Filter",DateSpecified);
        IF PostingGrp<>'' THEN
        EarnRec.SETRANGE(EarnRec."Posting Group Filter",PostingGrp);
        EarnRec.CALCFIELDS(EarnRec."Total Amount");
        EarnRec.SETFILTER(EarnRec."Total Amount",'<>%1',0);
        k:=1;
        IF EarnRec.FIND('-') THEN BEGIN
        REPEAT

        //EarnRec.SETRANGE(EarnRec."Earning Type",EarnRec."Earning Type"::"Normal Earning");
        //FOR k:=1 TO EarnRec.COUNT DO
        //BEGIN
        ExcelBuf.AddColumn(Allowances[k],FALSE,'',FALSE,FALSE,FALSE,'');
        //END;

        IF EarnRec."Show No.of Days"=TRUE THEN BEGIN
         k:=k+1;
        ExcelBuf.AddColumn(Allowances[k],FALSE,'',FALSE,FALSE,FALSE,'');
        END;

        IF EarnRec."Show No.of Hours"=TRUE THEN BEGIN
         k:=k+1;
        ExcelBuf.AddColumn(Allowances[k],FALSE,'',FALSE,FALSE,FALSE,'');
        END;


        k:=k+1;
        UNTIL EarnRec.NEXT=0;
        END;
        ///Non-Cash Benefit


        EarnRec.RESET;
        EarnRec.SETRANGE(EarnRec."Earning Type",EarnRec."Earning Type"::"Normal Earning");
        EarnRec.SETRANGE(EarnRec."Non-Cash Benefit",TRUE);
        IF DateSpecified<>0D THEN
        EarnRec.SETRANGE(EarnRec."Pay Period Filter",DateSpecified);
        IF PostingGrp<>'' THEN
        EarnRec.SETRANGE(EarnRec."Posting Group Filter",PostingGrp);
        EarnRec.CALCFIELDS(EarnRec."Total Amount");
        EarnRec.SETFILTER(EarnRec."Total Amount",'<>%1',0);
        m:=1;
        IF EarnRec.FIND('-') THEN BEGIN
        REPEAT

        //EarnRec.SETRANGE(EarnRec."Earning Type",EarnRec."Earning Type"::"Normal Earning");
        //FOR k:=1 TO EarnRec.COUNT DO
        //BEGIN
        ExcelBuf.AddColumn(Allowances2[m],FALSE,'',FALSE,FALSE,FALSE,'');
        //END;

        IF EarnRec."Show No.of Days"=TRUE THEN BEGIN
         m:=m+1;
        ExcelBuf.AddColumn(Allowances2[m],FALSE,'',FALSE,FALSE,FALSE,'');
        END;

        IF EarnRec."Show No.of Hours"=TRUE THEN BEGIN
         m:=m+1;
        ExcelBuf.AddColumn(Allowances2[m],FALSE,'',FALSE,FALSE,FALSE,'');
        END;


        m:=m+1;
        UNTIL EarnRec.NEXT=0;
        END;

        ///End non-cash benefit
        ExcelBuf.AddColumn(TaxRelief,FALSE,'',FALSE,FALSE,FALSE,'');

        //Employer Pension
        DedRec.RESET;
        //DedRec.SETRANGE();
        IF DateSpecified<>0D THEN
        DedRec.SETRANGE(DedRec."Pay Period Filter",DateSpecified);
        DedRec.SETRANGE(DedRec."Pension Scheme",TRUE);
        IF PostingGrp<>'' THEN
        DedRec.SETRANGE(DedRec."Posting Group Filter",PostingGrp);
        DedRec.SETFILTER(DedRec.Description,'<>%1','NSSF');
        DedRec.CALCFIELDS(DedRec."Total Amount Employer");
        DedRec.SETFILTER(DedRec."Total Amount Employer",'<>%1',0);


        //IF DedRec.FIND('-') THEN BEGIN
        //REPEAT
        IF DedRec.FINDFIRST THEN BEGIN
        ExcelBuf.AddColumn(EmployerPension,FALSE,'',FALSE,FALSE,FALSE,'');

        //UNTIL DedRec.NEXT=0;
        END;
        //end Employer pension

        //Employer NSSF
        DedRec.RESET;
        //DedRec.SETRANGE();
        IF DateSpecified<>0D THEN
        DedRec.SETRANGE(DedRec."Pay Period Filter",DateSpecified);
        DedRec.SETRANGE(DedRec."Pension Scheme",TRUE);
        IF PostingGrp<>'' THEN
        DedRec.SETRANGE(DedRec."Posting Group Filter",PostingGrp);
        DedRec.SETFILTER(DedRec.Description,'=%1','NSSF');
        DedRec.CALCFIELDS(DedRec."Total Amount Employer");
        DedRec.SETFILTER(DedRec."Total Amount Employer",'<>%1',0);


        IF DedRec.FINDFIRST THEN BEGIN
        //REPEAT
        ExcelBuf.AddColumn(EmployerNSSF,FALSE,'',FALSE,FALSE,FALSE,'');
        //UNTIL DedRec.NEXT=0;
        END;
        //end Employer NSSF



        ExcelBuf.AddColumn(GrossPay,FALSE,'',TRUE,FALSE,FALSE,'');

        DedRec.RESET;
        //DedRec.COUNT;
        IF DateSpecified<>0D THEN
        DedRec.SETRANGE(DedRec."Pay Period Filter",DateSpecified);
        IF PostingGrp<>'' THEN
        DedRec.SETRANGE(DedRec."Posting Group Filter",PostingGrp);
        DedRec.CALCFIELDS(DedRec."Total Amount");
        DedRec.SETFILTER(DedRec."Total Amount",'<>%1',0);


        FOR L:=1 TO DedRec.COUNT DO
        BEGIN
        ExcelBuf.AddColumn(Deductions[L],FALSE,'',FALSE,FALSE,FALSE,'');

        END;

        ExcelBuf.AddColumn(TotalDed,FALSE,'',TRUE,FALSE,FALSE,'');

        ExcelBuf.AddColumn(NetPay,FALSE,'',TRUE,FALSE,FALSE,'');
        */

        /*

        ExcelBuf.AddColumn(BranchName,FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn(BankCode,FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn(BranchCode,FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn(BankAcc,FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn(Amount,FALSE,'',FALSE,FALSE,FALSE,'');

        */
    end;

    procedure MakeExcelHeader()
    var
        BlankFiller: Text[250];
    begin

        BlankFiller := PADSTR(' ',MAXSTRLEN(BlankFiller),' ');
        /*
        ExcelBuf.NewRow;

        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(UPPERCASE(COMPANYNAME),FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);

        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('PERIOD: '+UPPERCASE(FORMAT(DateSpecified,0,'<month text> <year4>')),FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);

        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('POSTING GROUP: '+Employee.GETFILTER(Employee."Posting Group"),FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);


        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('GENERATED ON: '+FORMAT(CURRENTDATETIME),FALSE,'',TRUE,FALSE,FALSE,'@');

        ExcelBuf.NewRow;
        */

        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('S/NO.',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('EMP NO.',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('NAME',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('TITLE',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('RANK',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('PROFIT CENTRE',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('BRANCH',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('DEPARTMENT',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('PAYPOINT',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('CLASSIFICATION',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('PAYROLL GROUP',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('PAY MODE',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);

        ExcelBuf.AddColumn('BANK',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('ACCOUNT',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('NSSF#',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('NHIF#',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('PIN#',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('ID#',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('DATE JOINED',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('DATE LEFT',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('DATE BORN',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);


        /*
        ExcelBuf.AddColumn(PayModE,FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn(BankCode,FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn(BankAccount,FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn(NSSF1,FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn(PIN,FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn(ID,FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn(DateJoined,FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn(DateLeft,FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn(DateBorn,FALSE,'',FALSE,FALSE,FALSE,'@');
        */
        /*
        EarnRec.RESET;
        EarnRec.SETRANGE(EarnRec."Earning Type",EarnRec."Earning Type"::"Normal Earning");
        EarnRec.SETRANGE(EarnRec."Non-Cash Benefit",FALSE);
        IF DateSpecified<>0D THEN
        EarnRec.SETRANGE(EarnRec."Pay Period Filter",DateSpecified);
        IF PostingGrp<>'' THEN
        EarnRec.SETRANGE(EarnRec."Posting Group Filter",PostingGrp);
        EarnRec.CALCFIELDS(EarnRec."Total Amount");
        EarnRec.SETFILTER(EarnRec."Total Amount",'<>%1',0);

        IF EarnRec.FIND('-') THEN BEGIN
        REPEAT
        ExcelBuf.AddColumn(EarnRec.Description,FALSE,'',TRUE,FALSE,FALSE,'@');

        IF EarnRec."Show No.of Days"=TRUE THEN
        ExcelBuf.AddColumn(EarnRec.Description+'-DAYS',FALSE,'',TRUE,FALSE,FALSE,'@');
        IF EarnRec."Show No.of Hours"=TRUE THEN
        ExcelBuf.AddColumn(EarnRec.Description+'-HRS',FALSE,'',TRUE,FALSE,FALSE,'@');


        //end;

        UNTIL EarnRec.NEXT=0;
        END;


        //Non-Cash Benefits
        EarnRec.RESET;
        EarnRec.SETRANGE(EarnRec."Earning Type",EarnRec."Earning Type"::"Normal Earning");
        EarnRec.SETRANGE(EarnRec."Non-Cash Benefit",TRUE);
        IF DateSpecified<>0D THEN
        EarnRec.SETRANGE(EarnRec."Pay Period Filter",DateSpecified);
        IF PostingGrp<>'' THEN
        EarnRec.SETRANGE(EarnRec."Posting Group Filter",PostingGrp);
        EarnRec.CALCFIELDS(EarnRec."Total Amount");
        EarnRec.SETFILTER(EarnRec."Total Amount",'<>%1',0);

        IF EarnRec.FIND('-') THEN BEGIN
        REPEAT
        ExcelBuf.AddColumn(EarnRec.Description,FALSE,'',TRUE,FALSE,FALSE,'@');

        IF EarnRec."Show No.of Days"=TRUE THEN
        ExcelBuf.AddColumn(EarnRec.Description+'-DAYS',FALSE,'',TRUE,FALSE,FALSE,'@');
        IF EarnRec."Show No.of Hours"=TRUE THEN
        ExcelBuf.AddColumn(EarnRec.Description+'-HRS',FALSE,'',TRUE,FALSE,FALSE,'@');


        //end;

        UNTIL EarnRec.NEXT=0;
        END;
        //end non-cash benefits
        ExcelBuf.AddColumn('Tax Relief',FALSE,'',TRUE,FALSE,FALSE,'');


        //Employer Pension
        DedRec.RESET;
        //DedRec.SETRANGE();
        IF DateSpecified<>0D THEN
        DedRec.SETRANGE(DedRec."Pay Period Filter",DateSpecified);
        DedRec.SETRANGE(DedRec."Pension Scheme",TRUE);
        IF PostingGrp<>'' THEN
        DedRec.SETRANGE(DedRec."Posting Group Filter",PostingGrp);
        DedRec.SETFILTER(DedRec.Description,'<>%1','NSSF');
        DedRec.CALCFIELDS(DedRec."Total Amount Employer");
        DedRec.SETFILTER(DedRec."Total Amount Employer",'<>%1',0);


        IF DedRec.FINDFIRST THEN BEGIN
        //REPEAT
        ExcelBuf.AddColumn('EMPLOYER PENSION',FALSE,'',TRUE,FALSE,FALSE,'');

        //UNTIL DedRec.NEXT=0;
        END;
        //end Employer pension

        //Employer NSSF
        DedRec.RESET;
        //DedRec.SETRANGE();
        IF DateSpecified<>0D THEN
        DedRec.SETRANGE(DedRec."Pay Period Filter",DateSpecified);
        DedRec.SETRANGE(DedRec."Pension Scheme",TRUE);
        IF PostingGrp<>'' THEN
        DedRec.SETRANGE(DedRec."Posting Group Filter",PostingGrp);
        DedRec.SETFILTER(DedRec.Description,'=%1','NSSF');
        DedRec.CALCFIELDS(DedRec."Total Amount Employer");
        DedRec.SETFILTER(DedRec."Total Amount Employer",'<>%1',0);

        IF DedRec.FINDFIRST THEN BEGIN
        //REPEAT
        ExcelBuf.AddColumn('EMPLOYER NSSF',FALSE,'',TRUE,FALSE,FALSE,'');

        //UNTIL DedRec.NEXT=0;
        END;

        //end Employer NSSF



        ExcelBuf.AddColumn('GROSS PAY',FALSE,'',TRUE,FALSE,FALSE,'');

        DedRec.RESET;

        IF DateSpecified<>0D THEN
        DedRec.SETRANGE(DedRec."Pay Period Filter",DateSpecified);
        IF PostingGrp<>'' THEN
        DedRec.SETRANGE(DedRec."Posting Group Filter",PostingGrp);
        DedRec.CALCFIELDS(DedRec."Total Amount");
        DedRec.SETFILTER(DedRec."Total Amount",'<>%1',0);


        IF DedRec.FIND('-') THEN BEGIN
        REPEAT
        ExcelBuf.AddColumn(DedRec.Description,FALSE,'',TRUE,FALSE,FALSE,'@');

        UNTIL DedRec.NEXT=0;
        END;
        ExcelBuf.AddColumn('TOTAL DEDUCTIONS',FALSE,'',TRUE,FALSE,FALSE,'');
        ExcelBuf.AddColumn('NET PAY',FALSE,'',TRUE,FALSE,FALSE,'');
        */
    end;

    procedure MakeExcelFooter()
    var
        BlankFiller: Text[250];
    begin
        /*

        BlankFiller := PADSTR(' ',MAXSTRLEN(BlankFiller),' ');

        {

        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn(TotalNet,FALSE,'',FALSE,FALSE,FALSE,'');

        }


        */
    end;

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
         CoRec.GET;
         CoRec.CALCFIELDS(Picture);

        //IF PostingGrp='' THEN
        //ERROR('YOU MUST SPECIFY POSTING GROUP UNDER OPTIONS!!PLEASE CHECK!');

        //IF UserRole.GET(USERID,'PAYROLLVIEW',' ')=FALSE THEN
        //ERROR('You do not have permissions to view this form');
    end;
}

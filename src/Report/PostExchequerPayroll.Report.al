report 69057 "Post Exchequer Payroll"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("Payroll PeriodX"; "Payroll PeriodX")
        {
            RequestFilterFields = "Starting Date";
        }
        dataitem("Employee Posting GroupX"; "Employee Posting GroupX")
        {
            RequestFilterFields = "Pay Period Filter", Code;
            dataitem(Employee; Employee)
            {
                DataItemTableView = where("Job No" = filter(<> 'PROJ0001'));
                RequestFilterFields = "Date Filter";
                DataItemLink = "Posting Group" = field(Code), "Pay Period Filter" = field("Pay Period Filter");

                trigger OnPreDataItem()
                begin
                    DateSpecified:=Employee.GETRANGEMIN(Employee."Pay Period Filter");

                    PayrollPeriod.RESET;
                    PayrollPeriod.SETRANGE("Starting Date",DateSpecified);
                    IF PayrollPeriod.FIND('-') THEN BEGIN
                        PayDate:=PayrollPeriod."Starting Date";
                        Payperiodtext:=PayrollPeriod.Name+'_'+'Payroll';
                      END;

                    CompRec.GET;
                    GenJnline.RESET;
                    GenJnline.SETRANGE("Journal Template Name",CompRec."Payroll Journal Template");
                    GenJnline.SETRANGE("Journal Batch Name",CompRec."Payroll Journal Batch");
                    GenJnline.DELETEALL;
                end;

                trigger OnAfterGetRecord()
                begin

                      //IF Employee.interest<>0 THEN


                    AssignmentMatrix.RESET;
                    AssignmentMatrix.SETRANGE("Employee No",Employee."No.");
                    AssignmentMatrix.SETRANGE("Payroll Period",DateSpecified);
                    IF AssignmentMatrix.FIND('-') THEN BEGIN
                       REPEAT
                           AssignmentMatrix."Job No":=Employee."Job No";
                           AssignmentMatrix."Job Task No":=Employee."Job Task No";
                           AssignmentMatrix.VALIDATE(AssignmentMatrix."Job No");
                           AssignmentMatrix.VALIDATE( AssignmentMatrix."Job Task No");
                           AssignmentMatrix.MODIFY;
                         UNTIL AssignmentMatrix.NEXT=0;
                    END;



                    CompRec.GET;
                    AssignmentMatrix.RESET;
                    AssignmentMatrix.SETRANGE("Employee No",Employee."No.");
                    AssignmentMatrix.SETRANGE("Payroll Period",DateSpecified);
                    AssignmentMatrix.SETRANGE("Posting Group Filter",Employee."Posting Group");
                    AssignmentMatrix.SETRANGE(Honoraria,TRUE);
                    AssignmentMatrix.SETRANGE("Non-Cash Benefit",FALSE);
                    IF AssignmentMatrix.FIND('-') THEN BEGIN
                      REPEAT

                          GenJnline.INIT;
                          LineNumber:=LineNumber+10;
                          GenJnline."Journal Template Name":=CompRec."Payroll Journal Template";
                          GenJnline."Journal Batch Name":=CompRec."Payroll Journal Batch";
                          GenJnline."Line No.":=GenJnline."Line No."+10000;
                          GenJnline."Account Type":=GenJnline."Account Type"::"G/L Account";
                          GenJnline."Account No.":='3000090';
                          GenJnline."Posting Date":=CALCDATE('CM',PayDate);
                          GenJnline.Description:=
                          AssignmentMatrix.Description+' '+FORMAT(DateSpecified,0,'<month text> <year4>');
                          GenJnline."Document No.":=Payperiodtext;
                          GenJnline."External Document No.":=AssignmentMatrix.Code;
                          GenJnline."Shortcut Dimension 1 Code":=Employee."Global Dimension 1 Code";
                          GenJnline.Amount:=AssignmentMatrix.Amount;

                          IF GenJnline.Amount<>0 THEN BEGIN
                            GenJnline.INSERT;
                            TotalProjectCredits:=TotalProjectCredits+AssignmentMatrix.Amount;
                          END;
                       UNTIL AssignmentMatrix.NEXT=0;
                      END;

                end;
            }
            dataitem(EarningsX; EarningsX)
            {
                DataItemTableView = sorting(Code);
                DataItemLink = "Posting Group Filter" = field(Code), "Pay Period Filter" = field("Pay Period Filter");

                trigger OnPreDataItem()
                begin

                    EarningsX.SETRANGE(EarningsX."Non-Cash Benefit",FALSE);
                end;

                trigger OnAfterGetRecord()
                begin
                    exchequerAmount:=0;
                    CompRec.GET;
                    AssignmentMatrix.RESET;
                    AssignmentMatrix.SETRANGE("Payroll Period",DateSpecified);
                    AssignmentMatrix.SETRANGE(Code,EarningsX.Code);
                    AssignmentMatrix.SETRANGE(Honoraria,FALSE);
                    AssignmentMatrix.SETRANGE("Non-Cash Benefit",FALSE);
                    AssignmentMatrix.SETRANGE("Job No",Employee."Job No");
                    AssignmentMatrix.SETRANGE("Posting Group Filter",Employee."Posting Group");
                    AssignmentMatrix.CALCSUMS(Amount);
                    exchequerAmount:=AssignmentMatrix.Amount;
                    IF exchequerAmount<>0 THEN BEGIN
                      GenJnline.INIT;
                      LineNumber:=LineNumber+10;
                      GenJnline."Journal Template Name":=CompRec."Payroll Journal Template";
                      GenJnline."Journal Batch Name":=CompRec."Payroll Journal Batch";
                      GenJnline."Line No.":=GenJnline."Line No."+10000;
                      IF PGMapping.GET("Employee Posting GroupX".Code,EarningsX.Code,0) THEN BEGIN
                      GenJnline."Account Type":=PGMapping."Account Type";
                      GenJnline."Account No.":=PGMapping."G/L Account";
                      END ELSE
                      ERROR(Text000,"Employee Posting GroupX".Code,EarningsX.Code,EarningsX.Description);
                      GenJnline."Posting Date":=CALCDATE('CM',PayDate);
                      GenJnline.Description:=
                      AssignmentMatrix.Description+' '+FORMAT(DateSpecified,0,'<month text> <year4>');
                      GenJnline."Document No.":=Payperiodtext;
                      GenJnline."External Document No.":=EarningsX.Code;
                      GenJnline."Shortcut Dimension 1 Code":=Employee."Global Dimension 1 Code";
                      GenJnline.Amount:=exchequerAmount;

                      // BC29: A Decimal (NSSF Amount) was assigned to Job No. in the C/AL source
                      // GenJnline."Job No.":=CompRec."NSSF Amount";
                      GenJnline."Job Task No.":='10000';
                      GenJnline."Job Quantity":=1;
                      GenJnline.VALIDATE(GenJnline."Job No.");
                      GenJnline.VALIDATE(GenJnline."Job Task No.");

                      IF GenJnline.Amount<>0 THEN BEGIN
                        GenJnline.INSERT;
                        TotalCredits:=TotalCredits+exchequerAmount;
                      END;
                    END;
                end;
            }
            dataitem(DeductionsX; DeductionsX)
            {
                DataItemTableView = sorting(Code);
                DataItemLink = "Posting Group Filter" = field(Code), "Pay Period Filter" = field("Pay Period Filter");

                trigger OnPreDataItem()
                begin
                    //DeductionsX.SETRANGE(DeductionsX."Pay Period Filter",DateSpecified);
                end;

                trigger OnAfterGetRecord()
                begin

                    exchequerAmountb:=0;
                    CompRec.GET;
                    AssignmentMatrix.RESET;
                    AssignmentMatrix.SETRANGE("Payroll Period",DateSpecified);
                    AssignmentMatrix.SETRANGE(Code,DeductionsX.Code);
                    AssignmentMatrix.SETRANGE("Job No",Employee."Job No");
                    AssignmentMatrix.SETRANGE(Honoraria,FALSE);
                    AssignmentMatrix.SETRANGE("Posting Group Filter",Employee."Posting Group");
                    AssignmentMatrix.CALCSUMS(Amount);
                    exchequerAmountb:=AssignmentMatrix.Amount;
                    IF exchequerAmountb<>0 THEN BEGIN
                      GenJnline.INIT;
                      LineNumber:=LineNumber+10;
                      GenJnline."Journal Template Name":=CompRec."Payroll Journal Template";
                      GenJnline."Journal Batch Name":=CompRec."Payroll Journal Batch";
                      GenJnline."Line No.":=GenJnline."Line No."+10000;
                      IF PGMapping.GET("Employee Posting GroupX".Code,DeductionsX.Code,1) THEN BEGIN
                      GenJnline."Account Type":=PGMapping."Account Type";
                      GenJnline."Account No.":=PGMapping."G/L Account";
                      END ELSE
                      ERROR(Text000,"Employee Posting GroupX".Code,DeductionsX.Code,DeductionsX.Description);
                      GenJnline."Posting Date":=CALCDATE('CM',PayDate);
                      GenJnline.Description:=
                      AssignmentMatrix.Description+' '+FORMAT(DateSpecified,0,'<month text> <year4>');
                      GenJnline."Document No.":=Payperiodtext;
                      GenJnline."External Document No.":=DeductionsX.Code;
                      GenJnline."Shortcut Dimension 1 Code":=Employee."Global Dimension 1 Code";
                      GenJnline.Amount:=exchequerAmountb;

                      IF PGMapping."Account Type"=PGMapping."Account Type"::"G/L Account" THEN BEGIN
                        // BC29: A Decimal (NSSF Amount) was assigned to Job No. in the C/AL source
                        // GenJnline."Job No.":=CompRec."NSSF Amount";
                        GenJnline."Job Task No.":='10000';
                        GenJnline."Job Quantity":=1;
                        GenJnline.VALIDATE(GenJnline."Job No.");
                        GenJnline.VALIDATE(GenJnline."Job Task No.");
                      END;
                      IF GenJnline.Amount<>0 THEN BEGIN
                        GenJnline.INSERT;
                        TotalDebits:=TotalDebits+exchequerAmountb;

                      END;
                    END;


                    //Employer Amount NssF
                    EmployerAmount:=0;
                    CompRec.GET;
                    AssignmentMatrix.RESET;
                    AssignmentMatrix.SETRANGE("Payroll Period",DateSpecified);
                    AssignmentMatrix.SETRANGE(Code,DeductionsX.Code);
                    AssignmentMatrix.SETRANGE(Honoraria,FALSE);
                    AssignmentMatrix.SETRANGE("Job No",Employee."Job No");
                    AssignmentMatrix.SETRANGE("Posting Group Filter",Employee."Posting Group");
                    IF AssignmentMatrix.FINDFIRST THEN BEGIN
                    AssignmentMatrix.CALCSUMS("Employer Amount");
                    EmployerAmount:=AssignmentMatrix."Employer Amount";
                    IF EmployerAmount<>0 THEN BEGIN
                      GenJnline.INIT;
                      LineNumber:=LineNumber+10;
                      GenJnline."Journal Template Name":=CompRec."Payroll Journal Template";
                      GenJnline."Journal Batch Name":=CompRec."Payroll Journal Batch";
                      GenJnline."Line No.":=GenJnline."Line No."+10000;
                      IF PGMapping.GET("Employee Posting GroupX".Code,DeductionsX.Code,1) THEN BEGIN
                      GenJnline."Account Type":=PGMapping."Account Type";
                      GenJnline."Account No.":=PGMapping."G/L Account";
                      END ELSE
                      ERROR(Text000,"Employee Posting GroupX".Code,DeductionsX.Code,DeductionsX.Description);
                      GenJnline."Posting Date":=CALCDATE('CM',PayDate);
                      GenJnline.Description:=
                      AssignmentMatrix.Description+' '+FORMAT(DateSpecified,0,'<month text> <year4>'+'Employer');
                      GenJnline."Document No.":=Payperiodtext;
                      GenJnline."External Document No.":=DeductionsX.Code;
                      GenJnline."Shortcut Dimension 1 Code":=Employee."Global Dimension 1 Code";
                      GenJnline.Amount:=EmployerAmount*-1;

                      IF PGMapping."Account Type"=PGMapping."Account Type"::"G/L Account" THEN BEGIN
                        // BC29: A Decimal (NSSF Amount) was assigned to Job No. in the C/AL source
                        // GenJnline."Job No.":=CompRec."NSSF Amount";
                        GenJnline."Job Task No.":='10000';
                        GenJnline."Job Quantity":=1;
                        GenJnline.VALIDATE(GenJnline."Job No.");
                       GenJnline.VALIDATE(GenJnline."Job Task No.");
                      END;
                      IF GenJnline.Amount<>0 THEN
                      GenJnline.INSERT
                      END;
                    END;
                end;
            }
            dataitem(Employer; DeductionsX)
            {
                DataItemTableView = sorting(Code);
                DataItemLink = "Posting Group Filter" = field(Code), "Pay Period Filter" = field("Pay Period Filter");

                trigger OnPreDataItem()
                begin

                    Employer.SETRANGE(Employer."Pay Period Filter",DateSpecified);
                end;

                trigger OnAfterGetRecord()
                begin



                    CompRec.GET;
                    EmployerAmount:=0;
                    CompRec.GET;
                    AssignmentMatrix.RESET;
                    AssignmentMatrix.SETRANGE("Payroll Period",DateSpecified);
                    AssignmentMatrix.SETRANGE(Code,Employer.Code);
                    AssignmentMatrix.SETRANGE(Honoraria,FALSE);
                    AssignmentMatrix.SETRANGE("Job No",Employee."Job No");
                    AssignmentMatrix.SETRANGE("Posting Group Filter",Employee."Posting Group");
                    IF AssignmentMatrix.FINDFIRST THEN BEGIN
                    AssignmentMatrix.CALCSUMS("Employer Amount");
                    EmployerAmount:=AssignmentMatrix."Employer Amount";

                    GenJnline.INIT;
                    GenJnline."Journal Template Name":=CompRec."Payroll Journal Template";
                    GenJnline."Journal Batch Name":=CompRec."Payroll Journal Batch";
                    GenJnline."Line No.":=GenJnline."Line No."+10000;
                    IF PGMapping.GET("Employee Posting GroupX".Code,Employer.Code,1) THEN BEGIN
                    GenJnline."Account Type":=  GenJnline."Account Type"::"G/L Account";
                    GenJnline."Account No.":=PGMapping."GL Account Employer";
                    END;
                    GenJnline."Posting Date":=CALCDATE('CM',PayDate);
                    GenJnline.Description:=Employer.Description+' '+FORMAT(DateSpecified,0,'<month text> <year4>'+'Employer');
                    GenJnline."Document No.":=Payperiodtext;


                     EmployeePosting.RESET;
                     // BC29: Fields Exchequer and "Job Task No" do not exist in Employee Posting GroupX
                     // EmployeePosting.SETRANGE(Exchequer,TRUE);
                     IF EmployeePosting.FIND('-') THEN BEGIN
                        EmployeePosting.TESTFIELD("Gratuity Code");
                        // BC29: Fields Exchequer and "Job Task No" do not exist in Employee Posting GroupX
                        // EmployeePosting.TESTFIELD("Job Task No");
                            GenJnline."Job No.":=JobTask."Job No.";
                            GenJnline."Job Task No.":=JobTask."Job Task No.";
                            GenJnline."Job Quantity":=1;
                            GenJnline.VALIDATE(GenJnline."Job No.");
                            GenJnline.VALIDATE(GenJnline."Job Task No.");
                     END;
                      GenJnline.Amount:=ABS(PayrollRounding( EmployerAmount));
                      IF GenJnline.Amount<>0 THEN
                      GenJnline.INSERT;
                    END;
                end;
            }

            trigger OnAfterGetRecord()
            begin

                TotalncomeTax:=0;
                TotalBasic:=0;
                TotalNetPay:=0;
                Totalgross:=0;
                TotalCredits:=0;
                TotalDebits:=0;
                TotalProjectCredits:=0;
                EmployerAmount:=0;


                "Employee Posting GroupX".TESTFIELD("Account No.");
                PayablesAcc:="Employee Posting GroupX"."Account No.";
                LineNumber:=LineNumber+10;
            end;
        }
        dataitem(Summary; Integer)
        {
            DataItemTableView = sorting(Number) where(Number = const(1));

            trigger OnAfterGetRecord()
            begin

                   TotalNetPay:=TotalProjectCredits+TotalCredits+TotalDebits;


                 CompRec.GET;
                 GenJnline.INIT;
                 GenJnline."Journal Template Name":=CompRec."Payroll Journal Template";
                 GenJnline."Journal Batch Name":=CompRec."Payroll Journal Batch";
                 GenJnline."Line No.":=GenJnline."Line No."+10000;
                 GenJnline."Account Type":="Employee Posting GroupX"."Account Type";
                 GenJnline."Account No.":="Employee Posting GroupX"."Account No.";
                 GenJnline."Account No.":=PayablesAcc;
                 GenJnline."Posting Date":=CALCDATE('CM',PayDate);
                 GenJnline.Description:='Salary payable'+' '+FORMAT(DateSpecified,0,'<month text> <year4>');
                 GenJnline."Document No.":=Payperiodtext;
                 GenJnline.Amount:=-PayrollRounding(TotalNetPay);
                 IF GenJnline.Amount<>0 THEN
                 GenJnline.INSERT;


                //CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post Batch",GenJnline);
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/PostExchequerPayroll.rdlc';
        }
    }

    var
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        TaxableAmount: Decimal;
        IncomeTax: Decimal;
        NetPay: Decimal;
        RightBracket: Boolean;
        AmountRemaining: Decimal;
        Company: Record "Company Information";
        Companyz: Code[10];
        "Posting Date": Date;
        BatchName: Text[30];
        DocumentNo: Code[10];
        Description: Text[30];
        Amount: Decimal;
        "G/LAccount": Code[10];
        TotalncomeTax: Decimal;
        GrossPay: Decimal;
        Totalgross: Decimal;
        TotalNetPay: Decimal;
        Payday: Date;
        GenJnline: Record "Gen. Journal Line";
        LineNumber: Integer;
        TotalBasic: Decimal;
        PayrollPeriod: Record "Payroll PeriodX";
        PostingGroup: Record "Employee Posting GroupX";
        TaxAccount: Code[10];
        SalariesAcc: Code[10];
        PayablesAcc: Code[20];
        First: Code[10];
        Last: Code[10];
        EmployeeTemp: Record Employee temporary;
        TotalDebits: Decimal;
        TotalCredits: Decimal;
        AssignmentMat: Record "Assignment Matrix-X";
        JnlTemp: Record "Gen. Journal Batch";
        Found: Boolean;
        TotalSSF: Decimal;
        PeriodStartDate: Date;
        EmpRec: Record Employee;
        DateSpecified: Date;
        Payperiodtext: Text[30];
        TransferLoans: Boolean;
        TaxCode: Code[10];
        BasicSalary: Decimal;
        PAYE: Decimal;
        CompRec: Record "Human Resources Setup";
        HseLimit: Decimal;
        ExcessRetirement: Decimal;
        CfMpr: Decimal;
        relief: Decimal;
        GetPeriodFilter: Date;
        ActivityRec: Record "Dimension Value";
        EarningsCopy: Record EarningsX;
        LoanApp: Record "Loan Application";
        PGMapping: Record "Employee PGroups";
        Loanproduct: Record "Loan Product Type";
        EmpName: Text[70];
        JobTask: Record "Job Task";
        PayrollHeader: Record "Payroll Header";
        Text000: Label 'There is no G/L Account setup for %1 %2 %3';
        Text001: Label 'You are about to transfer the payroll summary for the wrong Period,Continue?';
        Text002: Label 'Pay Date must be Specified for the Period';
        PayDate: Date;
        EmployeePosting: Record "Employee Posting GroupX";
        PayrollPeriodFilter: Date;
        AssignmentMatrix: Record "Assignment Matrix-X";
        exchequerAmount: Decimal;
        ProjectAmount: Decimal;
        TotalProjectCredits: Decimal;
        EmployerAmount: Decimal;
        exchequerAmountb: Decimal;

    procedure GetTaxBracket(var TaxableAmount: Decimal)
    var
        TaxTable: Record BracketsX;
        TotalTax: Decimal;
        Tax: Decimal;
        EndTax: Boolean;
    begin
        AmountRemaining:=TaxableAmount;
        AmountRemaining:=AmountRemaining;
        AmountRemaining:=PayrollRounding(AmountRemaining);
        EndTax:=FALSE;

        TaxTable.SETRANGE("Table Code",TaxCode);

        IF TaxTable.FIND('-') THEN
        BEGIN
          REPEAT
           IF AmountRemaining<=0 THEN
              EndTax:=TRUE
           ELSE
            BEGIN
             IF (TaxableAmount)>TaxTable."Upper Limit" THEN
              Tax:=TaxTable."Taxable Amount"*TaxTable.Percentage/100
             ELSE
             BEGIN
              Tax:=AmountRemaining*TaxTable.Percentage/100;
              TotalTax:=TotalTax+Tax;
              EndTax:=TRUE;
             END;
             IF NOT EndTax THEN
             BEGIN
             AmountRemaining:=AmountRemaining-TaxTable."Taxable Amount";
             TotalTax:=TotalTax+Tax;
             END;
            END;
          UNTIL (TaxTable.NEXT=0) OR EndTax=TRUE;
        END;
        TotalTax:=TotalTax;
        TotalTax:=PayrollRounding(TotalTax);
        IncomeTax:=-TotalTax;
        IF NOT Employee."Pays tax?" THEN
        IncomeTax:=0;
    end;

    procedure GetPayPeriod(var PayPeriods: Record "Payroll PeriodX")
    begin
        PayrollPeriod:=PayPeriods;
    end;

    procedure GetCurrentPeriod()
    var
        PayPeriodRec: Record "Payroll PeriodX";
    begin
        PayPeriodRec.SETRANGE(PayPeriodRec.Closed,FALSE);
        IF PayPeriodRec.FIND('-') THEN
        PeriodStartDate:=PayPeriodRec."Starting Date";
    end;

    procedure AdjustPostingGr()
    begin
        AssignmentMat.RESET;
        AssignmentMat.SETRANGE("Payroll Period",DateSpecified);
        IF AssignmentMat.FIND('-') THEN
        BEGIN
         REPEAT
         IF EmpRec.GET(AssignmentMat."Employee No") THEN
         AssignmentMat."Posting Group Filter":=EmpRec."Posting Group";
         AssignmentMat.MODIFY;
         UNTIL AssignmentMat.NEXT=0;
        END;
    end;

    procedure PayrollRounding(var Amount: Decimal) PayrollRounding: Decimal
    var
        HRsetup: Record "Human Resources Setup";
    begin

          HRsetup.GET;
          IF HRsetup."Payroll Rounding Precision"=0 THEN
             ERROR('You must specify the rounding precision under HR setup');

        IF HRsetup."Payroll Rounding Type"=HRsetup."Payroll Rounding Type"::Nearest THEN
          PayrollRounding:=ROUND(Amount,HRsetup."Payroll Rounding Precision",'=');

        IF HRsetup."Payroll Rounding Type"=HRsetup."Payroll Rounding Type"::Up THEN
          PayrollRounding:=ROUND(Amount,HRsetup."Payroll Rounding Precision",'>');

        IF HRsetup."Payroll Rounding Type"=HRsetup."Payroll Rounding Type"::Down THEN
          PayrollRounding:=ROUND(Amount,HRsetup."Payroll Rounding Precision",'<');
    end;
}

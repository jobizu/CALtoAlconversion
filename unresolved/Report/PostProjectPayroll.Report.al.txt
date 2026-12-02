report 69059 "Post Project Payroll"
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
                end;
            }
            dataitem(Projects; Job)
            {
                DataItemTableView = where(exchequer = const(false));
                RequestFilterFields = "No.";
                DataItemLink = Field69000 = field(Code);

                trigger OnPreDataItem()
                begin
                    TotalCredits:=0;
                    TotalDebits:=0;
                end;

                trigger OnAfterGetRecord()
                begin


                    EarningsX.RESET;
                    EarningsX.SETRANGE("Non-Cash Benefit",FALSE);
                    //EarningsX.SETRANGE("Posting Group Filter","Employee Posting GroupX".Code);
                    IF EarningsX.FIND('-') THEN BEGIN
                       REPEAT
                          exchequerAmount:=0;
                         AssignmentMatrix.RESET;
                         AssignmentMatrix.SETRANGE(Code,EarningsX.Code);
                         AssignmentMatrix.SETRANGE("Non-Cash Benefit",FALSE);
                         AssignmentMatrix.SETRANGE(Type,AssignmentMatrix.Type::Payment);
                         AssignmentMatrix.SETRANGE("Job No",Projects."No.");
                         AssignmentMatrix.SETRANGE("Payroll Period",DateSpecified);
                         AssignmentMatrix.SETRANGE("Posting Group Filter","Employee Posting GroupX".Code);
                         IF AssignmentMatrix.FINDSET THEN BEGIN
                         AssignmentMatrix.CALCSUMS(Amount);
                         exchequerAmount:=AssignmentMatrix.Amount;
                         IF (exchequerAmount<>0) THEN BEGIN
                              GenJnline.INIT;
                              LineNumber:=LineNumber+10;
                              GenJnline."Journal Template Name":=CompRec."Payroll Journal Template";
                              GenJnline."Journal Batch Name":=CompRec."Payroll Journal Batch";
                              GenJnline."Line No.":=GenJnline."Line No."+10000;
                              IF PGMapping.GET("Employee Posting GroupX".Code, AssignmentMatrix.Code,0) THEN BEGIN
                              GenJnline."Account Type":=PGMapping."Account Type";
                              GenJnline."Account No.":=PGMapping."G/L Account";
                              END ELSE
                              ERROR(Text000,"Employee Posting GroupX".Code,AssignmentMatrix.Code,AssignmentMatrix.Description);
                              GenJnline."Posting Date":=CALCDATE('CM',PayDate);
                              GenJnline.Description:=
                              AssignmentMatrix.Description+' '+FORMAT(DateSpecified,0,'<month text> <year4>');
                              GenJnline."Document No.":=Payperiodtext;
                              GenJnline."External Document No.":=AssignmentMatrix.Code+'_'+AssignmentMatrix."Job No";
                              GenJnline."Shortcut Dimension 1 Code":=Employee."Global Dimension 1 Code";
                              GenJnline.Amount:=exchequerAmount;

                              IF PGMapping."Account Type"=PGMapping."Account Type"::"G/L Account" THEN BEGIN
                                GenJnline."Job No.":=Projects."No.";
                                GenJnline."Job Task No.":=AssignmentMatrix."Job Task No";
                                GenJnline."Job Quantity":=1;
                                GenJnline.VALIDATE(GenJnline."Job No.");
                                GenJnline.VALIDATE(GenJnline."Job Task No.");
                              END;
                              IF GenJnline.Amount<>0 THEN BEGIN
                                GenJnline.INSERT;
                                TotalCredits:=TotalCredits+exchequerAmount;

                              END;

                           END;
                          END;
                       UNTIL EarningsX.NEXT=0;
                      END;


                    DeductionX.RESET;
                    DeductionX.SETRANGE("Posting Group Filter","Employee Posting GroupX".Code);
                    IF DeductionX.FIND('-') THEN BEGIN
                       REPEAT
                      exchequerAmountb:=0;
                         AssignmentMatrix.RESET;
                         AssignmentMatrix.SETRANGE(Code,DeductionX.Code);
                         AssignmentMatrix.SETRANGE("Job No",Projects."No.");
                         AssignmentMatrix.SETRANGE("Payroll Period",DateSpecified);
                         AssignmentMatrix.SETRANGE("Posting Group Filter","Employee Posting GroupX".Code);
                         AssignmentMatrix.SETRANGE(Type,AssignmentMatrix.Type::Deduction);
                         IF AssignmentMatrix.FINDSET THEN BEGIN
                         AssignmentMatrix.CALCSUMS(Amount);
                         exchequerAmountb:=AssignmentMatrix.Amount;
                         IF (exchequerAmountb<>0) THEN BEGIN
                              GenJnline.INIT;
                              LineNumber:=LineNumber+10;
                              GenJnline."Journal Template Name":=CompRec."Payroll Journal Template";
                              GenJnline."Journal Batch Name":=CompRec."Payroll Journal Batch";
                              GenJnline."Line No.":=GenJnline."Line No."+10000;
                              IF PGMapping.GET("Employee Posting GroupX".Code, AssignmentMatrix.Code,1) THEN BEGIN
                              GenJnline."Account Type":=PGMapping."Account Type";
                              GenJnline."Account No.":=PGMapping."G/L Account";
                              END ELSE
                              ERROR(Text000,"Employee Posting GroupX".Code,AssignmentMatrix.Code,AssignmentMatrix.Description);
                              GenJnline."Posting Date":=CALCDATE('CM',PayDate);
                              GenJnline.Description:=
                              AssignmentMatrix.Description+' '+FORMAT(DateSpecified,0,'<month text> <year4>');
                              GenJnline."Document No.":=Payperiodtext;
                              GenJnline."External Document No.":=AssignmentMatrix.Code+'_'+AssignmentMatrix."Job No";
                              GenJnline."Shortcut Dimension 1 Code":=Employee."Global Dimension 1 Code";
                              GenJnline.Amount:=exchequerAmountb;

                              IF PGMapping."Account Type"=PGMapping."Account Type"::"G/L Account" THEN BEGIN
                                GenJnline."Job No.":=Projects."No.";
                                GenJnline."Job Task No.":=AssignmentMatrix."Job Task No";
                                GenJnline."Job Quantity":=1;
                                GenJnline.VALIDATE(GenJnline."Job No.");
                                GenJnline.VALIDATE(GenJnline."Job Task No.");
                              END;
                              IF GenJnline.Amount<>0 THEN BEGIN
                                GenJnline.INSERT;
                                TotalDebits:=TotalDebits+exchequerAmountb;

                              END;

                           END;
                          END;
                       UNTIL DeductionX.NEXT=0;
                      END;



                    //Employer deductions
                    DeductionX.RESET;
                    DeductionX.SETRANGE("Posting Group Filter","Employee Posting GroupX".Code);
                    DeductionX.SETRANGE("Pension Scheme",TRUE);
                    DeductionX.SETRANGE("Employer Pension",TRUE);

                    IF DeductionX.FINDSET THEN BEGIN
                       REPEAT
                    EmployerAmount:=0;
                       AssignmentMatrix.RESET;
                         AssignmentMatrix.SETRANGE(Code,DeductionX.Code);
                         AssignmentMatrix.SETRANGE("Job No",Projects."No.");
                         AssignmentMatrix.SETRANGE("Payroll Period",DateSpecified);
                         AssignmentMatrix.SETRANGE("Posting Group Filter","Employee Posting GroupX".Code);
                         IF AssignmentMatrix.FINDSET THEN BEGIN
                         AssignmentMatrix.CALCSUMS("Employer Amount");
                         AssignmentMatrix.CALCSUMS(Amount);
                        EmployerAmount:=AssignmentMatrix."Employer Amount"+AssignmentMatrix.Amount;
                         IF (EmployerAmount<>0) THEN BEGIN
                              GenJnline.INIT;
                              LineNumber:=LineNumber+10;
                              GenJnline."Journal Template Name":=CompRec."Payroll Journal Template";
                              GenJnline."Journal Batch Name":=CompRec."Payroll Journal Batch";
                              GenJnline."Line No.":=GenJnline."Line No."+10000;
                              IF PGMapping.GET("Employee Posting GroupX".Code, AssignmentMatrix.Code,1) THEN BEGIN
                               GenJnline."Account Type":=  GenJnline."Account Type"::"G/L Account";
                               GenJnline."Account No.":=PGMapping."GL Account Employer";
                              END ELSE
                              ERROR(Text000,"Employee Posting GroupX".Code,AssignmentMatrix.Code,AssignmentMatrix.Description);
                              GenJnline."Posting Date":=CALCDATE('CM',PayDate);
                              GenJnline.Description:=
                              AssignmentMatrix.Description+' '+FORMAT(DateSpecified,0,'<month text> <year4>');
                              GenJnline."Document No.":=Payperiodtext;
                              GenJnline."External Document No.":=AssignmentMatrix.Code+'_'+AssignmentMatrix."Job No";
                              GenJnline."Shortcut Dimension 1 Code":=Employee."Global Dimension 1 Code";
                              GenJnline.Amount:=EmployerAmount;

                              IF PGMapping."Account Type"=PGMapping."Account Type"::"G/L Account" THEN BEGIN
                                GenJnline."Job No.":=Projects."No.";
                                GenJnline."Job Task No.":=AssignmentMatrix."Job Task No";
                                GenJnline."Job Quantity":=1;
                                GenJnline.VALIDATE(GenJnline."Job No.");
                                GenJnline.VALIDATE(GenJnline."Job Task No.");
                              END;
                              IF GenJnline.Amount<>0 THEN BEGIN
                                GenJnline.INSERT;
                                TotalEmpDeductions:=TotalEmpDeductions+EmployerAmount;

                              END;
                            END;
                          END;
                        UNTIL DeductionX.NEXT=0;
                      END;
                end;
            }

            trigger OnAfterGetRecord()
            begin

                TotalncomeTax:=0;
                TotalBasic:=0;
                TotalNetPay:=0;
                Totalgross:=0;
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

                   TotalNetPay:=TotalCredits+TotalDebits;
                   //MESSAGE('TotalNetPay is %1 and TotalCredits%2 andTotalDebits%3 ',TotalNetPay,TotalCredits,TotalDebits);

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
            LayoutFile = './src/Report/Layouts/PostProjectPayroll.rdlc';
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
        EarningsX: Record EarningsX;
        DeductionX: Record DeductionsX;
        TotalEmpDeductions: Decimal;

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

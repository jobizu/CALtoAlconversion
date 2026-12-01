report 65015 "Post Payroll"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("Payroll PeriodX"; "Payroll PeriodX")
        {
        }
        dataitem("Employee Posting GroupX"; "Employee Posting GroupX")
        {
            RequestFilterFields = "Pay Period Filter", Code;
            dataitem(Employee; Employee)
            {
                DataItemTableView = sorting("No.");
                DataItemLink = "Posting Group" = field(Code), "Pay Period Filter" = field("Pay Period Filter");

                trigger OnAfterGetRecord()
                begin
                     Employee.CALCFIELDS("Total Allowances","Total Deductions",interest,"Total Gratuity Amount");
                      TotalNetPay:=TotalNetPay+(Employee."Total Allowances"+Employee."Total Deductions"+Employee.interest);
                      /*
                    //Code for Gratuity per Employee
                    IF (Employee."Employement Terms"=Employee."Employement Terms"::Contract) THEN BEGIN
                      IF Employee."Total Gratuity Amount"<>0 THEN BEGIN
                        PostingGroup.RESET;
                        PostingGroup.SETRANGE(Code,Employee."Posting Group");
                        IF PostingGroup.FIND('-') THEN BEGIN
                             GenJnline.INIT;
                             GenJnline."Journal Template Name":=CompRec."Payroll Journal Template";
                             GenJnline."Journal Batch Name":=CompRec."Payroll Journal Batch";
                             GenJnline."Line No.":=GenJnline."Line No."+10000;
                              PGMapping.RESET;
                              PGMapping.SETRANGE(PGMapping.Code,PostingGroup.Code);
                              PGMapping.SETRANGE(PGMapping.Code,PostingGroup."Gratuity Code");
                             IF PGMapping.FIND('-') THEN BEGIN
                               GenJnline."Account Type":=PGMapping."Account Type";
                               GenJnline."Account No.":=PGMapping."Account No.";
                              END ELSE
                              ERROR('Gratuity Code has not been setup on Employee Posting Group');

                             GenJnline."Posting Date":=PayrollPeriod."Pay Date";
                             GenJnline.Description:='Gratuity Payable'+' '+FORMAT(DateSpecified,0,'<month text> <year4>');
                             GenJnline."Document No.":=Payperiodtext;
                             GenJnline.Amount:=-PayrollRounding(Employee."Total Gratuity Amount");
                             IF GenJnline.Amount<>0 THEN
                             GenJnline.INSERT;
                          END;


                          GenJnline.INIT;
                          LineNumber:=LineNumber+10;
                          GenJnline."Journal Template Name":=CompRec."Payroll Journal Template";
                          GenJnline."Journal Batch Name":=CompRec."Payroll Journal Batch";
                          GenJnline."Line No.":=GenJnline."Line No."+10000;
                          PGMapping.RESET;
                          PGMapping.SETRANGE(PGMapping.Code,PostingGroup.Code);
                          PGMapping.SETRANGE(PGMapping.Code,PostingGroup."Gratuity Code");
                          IF PGMapping.FIND('-') THEN BEGIN
                          GenJnline."Account Type":=GenJnline."Account Type"::"G/L Account";
                          GenJnline."Account No.":=PGMapping."G/L Account";
                          END ELSE
                          ERROR('Gratuity Code has not been setup on Employee Posting Group');
                          GenJnline."Posting Date":=PayrollPeriod."Pay Date";
                          GenJnline.Description:='Basic Salary (Monthly)'+' '+FORMAT(DateSpecified,0,'<month text> <year4>');
                          GenJnline."Document No.":=Payperiodtext;
                          PGMapping.RESET;
                          PGMapping.SETRANGE(PGMapping.Code,PostingGroup.Code);
                          IF PGMapping.FIND('-') THEN BEGIN
                            JobTask.RESET;
                          JobTask.SETRANGE(JobTask."Job Task No.",PGMapping."Account No.");
                          IF JobTask.FIND('-') THEN BEGIN
                          GenJnline."Job No.":=JobTask."Job No.";
                           GenJnline."Job Task No.":=JobTask."Job Task No."
                           END;
                           END;
                          GenJnline."Shortcut Dimension 1 Code":=Employee."Global Dimension 1 Code";
                          GenJnline.Amount:=Employee."Total Gratuity Amount";
                          IF GenJnline.Amount<>0 THEN
                          GenJnline.INSERT
                        END;
                     END;

                      */
                end;

                trigger OnPostDataItem()
                begin
                    TotalCredits:= TotalCredits+TotalNetPay;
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

                    EarningsX.CALCFIELDS("Total Amount");
                    //EarningsCopy.COPY(EarningsX);
                    EarningsCopy.SETRANGE("Pay Period Filter",DateSpecified,CALCDATE('1M',DateSpecified)-1);
                    //EarningsCopy.CALCFIELDS(EarningsCopy."Total Days");

                    TotalDebits:=TotalDebits + "Total Amount";
                    IF EarningsX."Total Amount"=0 THEN
                     CurrReport.SKIP;

                    //***************Transfer to the General Journal***************


                    //EarningsX.TESTFIELD(EarningsX."G/L Account");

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
                    GenJnline."Posting Date":=PayrollPeriod."Pay Date";
                    GenJnline.Description:=EarningsX.Description+' '+FORMAT(DateSpecified,0,'<month text> <year4>');
                    GenJnline."Document No.":=Payperiodtext;
                    PGMapping.RESET;
                    PGMapping.SETRANGE(PGMapping.Code,EarningsX.Code);
                    IF PGMapping.FIND('-') THEN BEGIN
                      JobTask.RESET;
                    JobTask.SETRANGE(JobTask."Job Task No.",PGMapping."Account No.");
                    IF JobTask.FIND('-') THEN BEGIN
                    GenJnline."Job No.":=JobTask."Job No.";
                     GenJnline."Job Task No.":=JobTask."Job Task No."
                     END;
                     END;
                    GenJnline."Shortcut Dimension 1 Code":=Employee."Global Dimension 1 Code";
                    GenJnline.Amount:=EarningsX."Total Amount";
                    IF GenJnline.Amount<>0 THEN
                    GenJnline.INSERT
                end;
            }
            dataitem(Gratuity; EarningsX)
            {
                DataItemTableView = sorting(Code) where(Code = const('E0031'));
                DataItemLink = "Posting Group Filter" = field(Code), "Pay Period Filter" = field("Pay Period Filter");

                trigger OnPreDataItem()
                begin

                    Gratuity.SETRANGE(Gratuity.Code,'E0031');
                end;

                trigger OnAfterGetRecord()
                begin

                    Gratuity.CALCFIELDS("Total Amount");
                    //EarningsCopy.COPY(EarningsX);
                    GratuityCopy.SETRANGE("Pay Period Filter",DateSpecified,CALCDATE('1M',DateSpecified)-1);
                    //EarningsCopy.CALCFIELDS(EarningsCopy."Total Days");

                    TotalDebits:=TotalDebits + "Total Amount";
                    IF Gratuity."Total Amount"=0 THEN
                     CurrReport.SKIP;

                    //***************Transfer to the General Journal***************


                    //EarningsX.TESTFIELD(EarningsX."G/L Account");

                    GenJnline.INIT;
                    LineNumber:=LineNumber+10;
                    GenJnline."Journal Template Name":=CompRec."Payroll Journal Template";
                    GenJnline."Journal Batch Name":=CompRec."Payroll Journal Batch";
                    GenJnline."Line No.":=GenJnline."Line No."+10000;
                    IF PGMapping.GET("Employee Posting GroupX".Code,Gratuity.Code,0) THEN BEGIN
                    GenJnline."Account Type":=PGMapping."Account Type";
                    GenJnline."Account No.":=PGMapping."G/L Account";
                    END ELSE
                    ERROR(Text000,"Employee Posting GroupX".Code,Gratuity.Code,Gratuity.Description);
                    GenJnline."Posting Date":=PayrollPeriod."Pay Date";
                    GenJnline.Description:=Gratuity.Description+' '+FORMAT(DateSpecified,0,'<month text> <year4>');
                    GenJnline."Document No.":=Payperiodtext;
                    PGMapping.RESET;
                    PGMapping.SETRANGE(PGMapping.Code,Gratuity.Code);
                    IF PGMapping.FIND('-') THEN BEGIN
                      JobTask.RESET;
                    JobTask.SETRANGE(JobTask."Job Task No.",PGMapping."Account No.");
                    IF JobTask.FIND('-') THEN BEGIN
                    GenJnline."Job No.":=JobTask."Job No.";
                     GenJnline."Job Task No.":=JobTask."Job Task No."
                     END;
                     END;
                    GenJnline."Shortcut Dimension 1 Code":=Employee."Global Dimension 1 Code";
                    GenJnline.Amount:=Gratuity."Total Amount"*-1;
                    IF GenJnline.Amount<>0 THEN
                    GenJnline.INSERT;



                    GenJnline.INIT;
                    LineNumber:=LineNumber+10;
                    GenJnline."Journal Template Name":=CompRec."Payroll Journal Template";
                    GenJnline."Journal Batch Name":=CompRec."Payroll Journal Batch";
                    GenJnline."Line No.":=GenJnline."Line No."+10000;
                    IF PGMapping.GET("Employee Posting GroupX".Code,Gratuity.Code,0) THEN BEGIN
                    GenJnline."Account Type":=GenJnline."Account Type"::"G/L Account";
                    GenJnline."Account No.":=PGMapping."GL Account Employer";
                    END ELSE
                    ERROR(Text000,"Employee Posting GroupX".Code,Gratuity.Code,Gratuity.Description);
                    GenJnline."Posting Date":=PayrollPeriod."Pay Date";
                    GenJnline.Description:=Gratuity.Description+' '+FORMAT(DateSpecified,0,'<month text> <year4>');
                    GenJnline."Document No.":=Payperiodtext;
                    PGMapping.RESET;
                    PGMapping.SETRANGE(PGMapping.Code,Gratuity.Code);
                    IF PGMapping.FIND('-') THEN BEGIN
                      JobTask.RESET;
                    JobTask.SETRANGE(JobTask."Job Task No.",PGMapping."Account No.");
                    IF JobTask.FIND('-') THEN BEGIN
                    GenJnline."Job No.":=JobTask."Job No.";
                     GenJnline."Job Task No.":=JobTask."Job Task No."
                     END;
                     END;
                    GenJnline."Shortcut Dimension 1 Code":=Employee."Global Dimension 1 Code";
                    GenJnline.Amount:=Gratuity."Total Amount";
                    IF GenJnline.Amount<>0 THEN
                    GenJnline.INSERT
                end;
            }
            dataitem(Employer; DeductionsX)
            {
                DataItemTableView = sorting(Code);
                DataItemLink = "Posting Group Filter" = field(Code);

                trigger OnPreDataItem()
                begin

                    Employer.SETRANGE("Pay Period Filter",DateSpecified);
                end;

                trigger OnAfterGetRecord()
                begin

                    IF PGMapping.GET("Employee Posting GroupX".Code,Employer.Code,PGMapping.Type::Deduction) THEN
                     BEGIN
                      GenJnline.INIT;
                      Employer.CALCFIELDS(Employer."Total Amount Employer");
                      GenJnline."Journal Template Name":=CompRec."Payroll Journal Template";
                      GenJnline."Journal Batch Name":=CompRec."Payroll Journal Batch";
                      GenJnline."Line No.":=GenJnline."Line No."+10000;
                      GenJnline."Account No.":=PGMapping."GL Account Employer";
                      GenJnline."Posting Date":=PayrollPeriod."Pay Date";
                      GenJnline.Description:=Employer.Description+' '+FORMAT(DateSpecified,0,'<month text> <year4>'+'Employer Amount Contribution');
                      GenJnline."Document No.":=Payperiodtext;
                      PGMapping.RESET;
                    PGMapping.SETRANGE(PGMapping.Code,EarningsX.Code);
                    IF PGMapping.FIND('-') THEN BEGIN
                      JobTask.RESET;
                    JobTask.SETRANGE(JobTask."Job Task No.",PGMapping."Account No.");
                    IF JobTask.FIND('-') THEN BEGIN
                    GenJnline."Job No.":=JobTask."Job No.";
                     GenJnline."Job Task No.":=JobTask."Job Task No."
                     END;
                     END;
                      GenJnline.Amount:=ABS(PayrollRounding(Employer."Total Amount Employer"));
                      IF GenJnline.Amount<>0 THEN
                      GenJnline.INSERT;
                    END;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                TotalncomeTax:=0;
                TotalBasic:=0;
                //TotalNetPay:=0;
                Totalgross:=0;
                "Employee Posting GroupX".TESTFIELD("Account No.");
                PayablesAcc:="Employee Posting GroupX"."Account No.";
                LineNumber:=LineNumber+10;
            end;
        }
        dataitem(DeductionsX; DeductionsX)
        {
            DataItemTableView = sorting(Code) where(Loan = const(false));

            trigger OnPreDataItem()
            begin
                DeductionsX.SETRANGE("Pay Period Filter",DateSpecified);
                DeductionsX.SETRANGE("Posting Group Filter","Employee Posting GroupX".Code);
            end;

            trigger OnAfterGetRecord()
            begin
                DeductionsX.CALCFIELDS(DeductionsX."Total Amount",DeductionsX."Total Amount Employer");

                 /*IF DeductionsX."Total Amount"=0 THEN
                 CurrReport.SKIP;*/


                 IF (DeductionsX."Total Amount"<> 0)  THEN BEGIN
                 TotalCredits:=ABS(TotalCredits) +ABS( "Total Amount");
                 //*************Transfer DeductionsX************
                 //DeductionsX.TESTFIELD(DeductionsX."G/L Account");
                 IF DeductionsX."Total Amount"=0 THEN
                 CurrReport.SKIP;
                 GenJnline."Journal Template Name":=CompRec."Payroll Journal Template";
                 GenJnline."Journal Batch Name":=CompRec."Payroll Journal Batch";
                 GenJnline."Line No.":=GenJnline."Line No."+10000;
                 IF PGMapping.GET("Employee Posting GroupX".Code,DeductionsX.Code,1) THEN BEGIN
                 GenJnline."Account Type":=PGMapping."Account Type";
                 GenJnline."Account No.":=PGMapping."G/L Account";
                 END ELSE
                 ERROR(Text000,"Employee Posting GroupX".Code,DeductionsX.Code,DeductionsX.Description);
                 //GenJnline."Account No.":=DeductionsX."G/L Account";
                 GenJnline."Posting Date":=PayrollPeriod."Pay Date";
                 GenJnline.Description:=DeductionsX.Description+' '+FORMAT(DateSpecified,0,'<month text> <year4>');
                 GenJnline."Document No.":=Payperiodtext;
                 GenJnline.Amount:=PayrollRounding(DeductionsX."Total Amount");
                 IF TransferLoans=FALSE THEN
                 GenJnline.INSERT;
                 //commit the payable amount1
                 IF PGMapping."Account Type"=PGMapping."Account Type"::Vendor THEN BEGIN
                    CommitPayrollPayable(PGMapping,PayrollRounding(DeductionsX."Total Amount"));
                 END;

                END;


                IF DeductionsX."Total Amount Employer"<>0 THEN
                BEGIN
                 TotalSSF:=ABS(DeductionsX."Total Amount Employer");
                 GenJnline.INIT;
                 GenJnline."Journal Template Name":=CompRec."Payroll Journal Template";
                 GenJnline."Journal Batch Name":=CompRec."Payroll Journal Batch";
                 GenJnline."Line No.":=GenJnline."Line No."+10000;
                 IF PGMapping.GET("Employee Posting GroupX".Code,DeductionsX.Code,1) THEN BEGIN
                 GenJnline."Account Type":=PGMapping."Account Type";
                 GenJnline."Account No.":=PGMapping."G/L Account";
                 END ELSE
                 ERROR(Text000,"Employee Posting GroupX".Code,DeductionsX.Code,DeductionsX.Description);
                 //GenJnline."Account No.":=DeductionsX."G/L Account";
                 GenJnline."Posting Date":=PayrollPeriod."Pay Date";
                 GenJnline.Description:=DeductionsX.Description+' '+FORMAT(DateSpecified,0,'<month text> <year4>'+' Employer Contribution');
                 GenJnline."Document No.":=Payperiodtext;
                 GenJnline.Amount:=-TotalSSF;
                 GenJnline.INSERT;
                 TotalDebits:=TotalDebits+ABS(DeductionsX."Total Amount Employer");
                 TotalCredits:=TotalCredits+TotalSSF;
                END;
            end;
        }
        dataitem(LoansRec; DeductionsX)
        {
            DataItemTableView = sorting(Code) where(Loan = const(true));

            trigger OnPreDataItem()
            begin
                LoansRec.SETRANGE(LoansRec."Pay Period Filter",DateSpecified);
            end;

            trigger OnAfterGetRecord()
            begin

                  LoansRec.CALCFIELDS("Total Amount");
                  TotalCredits:=ABS(TotalCredits) +ABS( "Total Amount");

                  //Internal Loans
                  AssignmentMat.RESET;
                  AssignmentMat.SETRANGE(AssignmentMat.Type,AssignmentMat.Type::Deduction);
                  AssignmentMat.SETRANGE(AssignmentMat.Code,LoansRec.Code);
                  AssignmentMat.SETRANGE(AssignmentMat."Payroll Period",DateSpecified);
                  IF AssignmentMat.FIND('-') THEN
                  BEGIN

                  REPEAT
                  LoanApp.RESET;
                  LoanApp.SETRANGE(LoanApp."Loan No",AssignmentMat."Reference No");
                   IF LoanApp.FIND('+') THEN
                   IF Loanproduct.GET(LoanApp."Loan Product Type") THEN
                   IF Loanproduct."Internal" THEN BEGIN
                  GenJnline.INIT;
                  GenJnline."Journal Template Name":=CompRec."Payroll Journal Template";
                  GenJnline."Journal Batch Name":=CompRec."Payroll Journal Batch";
                  GenJnline."Line No.":=GenJnline."Line No."+10000;
                  GenJnline."Account Type":=GenJnline."Account Type"::Customer;
                  LoanApp.RESET;
                   LoanApp.SETRANGE(LoanApp."Loan No",AssignmentMat."Reference No");
                   IF LoanApp.FIND('+') THEN
                   IF EmpAccMap.GET(AssignmentMat."Employee No",LoanApp."Loan Product Type") THEN
                  GenJnline."Account No.":=EmpAccMap."Customer A/c";

                  GenJnline."Posting Date":=PayrollPeriod."Pay Date";
                  GenJnline.Description:=LoansRec.Description+' '+FORMAT(DateSpecified,0,'<month text> <year4>');
                  GenJnline."Document No.":=Payperiodtext;
                  GenJnline.Amount:=AssignmentMat.Amount+AssignmentMat."Interest Amount";
                  IF GenJnline.Amount<>0 THEN
                  GenJnline.INSERT;
                  END;
                  UNTIL AssignmentMat.NEXT=0;
                  END;
                  //END ELSE BEGIN
                  //External Loans
                  /*
                  GenJnline.INIT;
                  GenJnline."Journal Template Name":='GENERAL';
                  GenJnline."Journal Batch Name":='SALARIES';
                  GenJnline."Line No.":=GenJnline."Line No."+10000;
                  GenJnline."Account Type":=GenJnline."Account Type"::"G/L Account";
                  GenJnline."Account No.":=LoansRec."G/L Account";
                  GenJnline."Posting Date":=PayrollPeriod."Pay Date";
                  GenJnline.Description:=LoansRec.Description+' '+FORMAT(DateSpecified,0,'<month text> <year4>');;
                  GenJnline."Document No.":=Payperiodtext;
                  GenJnline.Amount:=LoansRec."Total Amount";
                  IF GenJnline.Amount<>0 THEN
                  GenJnline.INSERT;
                  */
                  //END;
                  //UNTIL AssignmentMat.NEXT=0;
                  //END;

                TotalDebits:=TotalDebits+ABS(LoansRec."Total Amount Employer");
                TotalCredits:=TotalCredits+LoansRec."Total Amount";
            end;
        }
        dataitem(ExternalLoans; DeductionsX)
        {
            DataItemTableView = sorting(Code) where(Loan = const(true));

            trigger OnPreDataItem()
            begin

                ExternalLoans.SETRANGE(ExternalLoans."Pay Period Filter",DateSpecified);
            end;

            trigger OnAfterGetRecord()
            begin

                  ExternalLoans.CALCFIELDS("Total Amount");
                  TotalCredits:=ABS(TotalCredits) +ABS( "Total Amount");
                  AssignmentMat.RESET;
                  AssignmentMat.SETRANGE(AssignmentMat.Type,AssignmentMat.Type::Deduction);
                  AssignmentMat.SETRANGE(AssignmentMat.Code,ExternalLoans .Code);
                  AssignmentMat.SETRANGE(AssignmentMat."Payroll Period",DateSpecified);
                  IF AssignmentMat.FIND('-') THEN
                  BEGIN
                  REPEAT
                  LoanApp.RESET;
                  LoanApp.SETRANGE(LoanApp."Loan No",AssignmentMat."Reference No");
                   IF LoanApp.FIND('+') THEN
                   IF Loanproduct.GET(LoanApp."Loan Product Type") THEN
                   IF Loanproduct."Internal"=FALSE THEN BEGIN
                      //Get Employee Name
                      IF EmpRec.GET(AssignmentMat."Employee No") THEN BEGIN
                      EmpName:=EmpRec."First Name"+' '+EmpRec."Middle Name"+' '+EmpRec."Last Name";
                      END;
                  //External Loans
                  GenJnline.INIT;
                  GenJnline."Journal Template Name":='GENERAL';
                  GenJnline."Journal Batch Name":='SALARIES';
                  GenJnline."Line No.":=GenJnline."Line No."+10000;
                 // GenJnline."Account Type":=GenJnline."Account Type"::"G/L Account";
                  IF PGMapping.GET("Employee Posting GroupX".Code,DeductionsX.Code,1) THEN BEGIN
                    GenJnline."Account Type":=PGMapping."Account Type";
                  GenJnline."Account No.":=PGMapping."G/L Account";
                  END ELSE
                  ERROR(Text000,"Employee Posting GroupX".Code,DeductionsX.Code,DeductionsX.Description);
                  //GenJnline."Account No.":=ExternalLoans."G/L Account";
                  GenJnline."Posting Date":=PayrollPeriod."Pay Date";
                  GenJnline.Description:=ExternalLoans.Description+' '+FORMAT(DateSpecified,0,'<month text> <year4>')+'-'+EmpName;
                  GenJnline."Document No.":=Payperiodtext;

                  GenJnline.Amount:=AssignmentMat.Amount+AssignmentMat."Interest Amount";
                  IF GenJnline.Amount<>0 THEN
                  GenJnline.INSERT;
                  END;
                  UNTIL AssignmentMat.NEXT=0;
                  END;


                TotalDebits:=TotalDebits+ABS(ExternalLoans."Total Amount Employer");
                TotalCredits:=TotalCredits+ExternalLoans."Total Amount";
            end;
        }
        dataitem(Summary; Integer)
        {
            DataItemTableView = sorting(Number) where(Number = const(1));

            trigger OnAfterGetRecord()
            begin

                 GenJnline.INIT;
                 GenJnline."Journal Template Name":=CompRec."Payroll Journal Template";
                 GenJnline."Journal Batch Name":=CompRec."Payroll Journal Batch";
                 GenJnline."Line No.":=GenJnline."Line No."+10000;
                 GenJnline."Account Type":="Employee Posting GroupX"."Account Type";
                 GenJnline."Account No.":="Employee Posting GroupX"."Account No.";
                 GenJnline."Account No.":=PayablesAcc;
                 GenJnline."Posting Date":=PayrollPeriod."Pay Date";
                 GenJnline.Description:='Salary payable Total Net'+' '+FORMAT(DateSpecified,0,'<month text> <year4>');
                 GenJnline."Document No.":=Payperiodtext;
                 GenJnline.Amount:=-PayrollRounding(TotalNetPay);
                 IF GenJnline.Amount<>0 THEN
                 GenJnline.INSERT;

                //larry
                //CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post Batch",GenJnline);
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/PostPayroll.rdlc';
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
        EmpAccMap: Record "Employee Account Mapping";
        PGMapping: Record "Employee PGroups";
        Loanproduct: Record "Loan Product Type";
        EmpName: Text[70];
        Text000: Label 'There is no G/L Account setup for %1 %2 %3';
        Text001: Label 'You are about to transfer the payroll summary for the wrong Period,Continue?';
        Text002: Label 'Pay Date must be Specified for the Period';
        JobTask: Record "Job Task";
        PayrollHeader: Record "Payroll Header";
        PeriodStatus: Boolean;
        Text003: Label 'You cannot transfer entries for a closed period';
        PostingGroupFilter: Text;
        GratuityCopy: Record EarningsX;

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
        PayPeriodRec.SETRANGE(PayPeriodRec.Closed,TRUE);
        IF PayPeriodRec.FINDLAST THEN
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

    local procedure CommitPayrollPayable(PayableAccount: Record "Employee PGroups"; Amount: Decimal)
    var
        BudgetCommitment: Record "Budget Commitment";
        HRSetup: Record "Human Resources Setup";
        EmployeePGroups: Record "Employee PGroups";
        CMtSetup: Record "Cash Management Setup";
        BudgetCommitment1: Record "Budget Commitment";
        Entry: Integer;
    begin
        CMtSetup.GET;
        BudgetCommitment1.RESET;
        IF BudgetCommitment1.FINDLAST THEN
          Entry:=BudgetCommitment1."Entry No.";

        BudgetCommitment.INIT;
        BudgetCommitment."Entry No.":=Entry+1;
        BudgetCommitment."Document Type":=BudgetCommitment."Document Type"::" ";
        BudgetCommitment."Account No.":=PayableAccount."Vote Item";
        BudgetCommitment."Committment Amount":=Amount*-1;
        BudgetCommitment."Budget Name":=CMtSetup."Current Budget";
        BudgetCommitment.VALIDATE("Budget Name");
        BudgetCommitment.INSERT(TRUE);
    end;

    trigger OnPreReport()
    begin

          Payperiodtext:="Employee Posting GroupX".GETFILTER("Employee Posting GroupX"."Pay Period Filter");
          Payperiodtext:=COPYSTR(Payperiodtext,4,6);
          GetPeriodFilter:="Employee Posting GroupX".GETRANGEMIN("Employee Posting GroupX"."Pay Period Filter");
          DateSpecified:="Employee Posting GroupX".GETRANGEMIN("Employee Posting GroupX"."Pay Period Filter");
          IF PayrollPeriod.GET(DateSpecified) THEN
         Payday:=PayrollPeriod."Pay Date";



        IF Payday=0D THEN
        ERROR(Text002);
        LineNumber:=0;
        GetCurrentPeriod;
        //ERROR ('%1', PeriodStartDate);
        IF PeriodStartDate<>PayrollPeriod."Starting Date" THEN
        IF NOT CONFIRM(Text001,FALSE) THEN
        CurrReport.QUIT;
        AdjustPostingGr;

        //Delete Journal Entries
        CompRec.GET;
        CompRec.TESTFIELD("Payroll Journal Template");
        CompRec.TESTFIELD("Payroll Journal Batch");
        IF NOT JnlTemp.GET(CompRec."Payroll Journal Template",CompRec."Payroll Journal Batch") THEN
        BEGIN
        JnlTemp.INIT;
        JnlTemp."Journal Template Name":=CompRec."Payroll Journal Template";
        JnlTemp.Name:=CompRec."Payroll Journal Batch";
        JnlTemp.INSERT;
        END;

        GenJnline.RESET;
        GenJnline.SETRANGE("Journal Template Name",CompRec."Payroll Journal Template");
        GenJnline.SETRANGE("Journal Batch Name",CompRec."Payroll Journal Batch");
        GenJnline.DELETEALL;
    end;

    trigger OnPostReport()
    begin

        IF JnlTemp.GET(CompRec."Payroll Journal Template",CompRec."Payroll Journal Batch") THEN
        Found:=TRUE
        ELSE
        BEGIN
        JnlTemp.INIT;
        JnlTemp."Journal Template Name":=CompRec."Payroll Journal Template";
        JnlTemp.Name:=CompRec."Payroll Journal Batch";
        JnlTemp.Description:='Salary Journal';
        JnlTemp.INSERT;

        END;
        MESSAGE('Entries have been transfered to Payroll Journal. Kindly proceed to the Payroll Journal to review and post the JV entries and post');
    end;
}

report 69006 "Close Pay period"
{
    ProcessingOnly = true;
    UseRequestPage = false;
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("Assignment Matrix-X"; "Assignment Matrix-X")
        {

            trigger OnPostDataItem()
            begin

                  IF PayperiodStart<>StartingDate THEN
                    ERROR('Cannot Close this Pay period Without Closing the preceding ones')
                  ELSE
                  BEGIN
                  IF PayPeriod.GET(StartingDate) THEN BEGIN
                    PayPeriod."Close Pay":=TRUE;
                    PayPeriod.Closed:=TRUE;
                    PayPeriod.CreateLeaveEntitlment(PayPeriod);
                    PayPeriod.MODIFY;
                    MESSAGE('The period has been closed');
                  END;
                  END;

                // Go thru assignment matrix for loans and validate code
                NewPeriod:=CALCDATE('1M',PayperiodStart);
                Loan.RESET;
                IF Loan.FIND('-') THEN
                 BEGIN
                  REPEAT
                   AssMatrix.RESET;
                   AssMatrix.SETRANGE(AssMatrix."Payroll Period",NewPeriod);
                   AssMatrix.SETRANGE(Code,Loan.Code);
                   IF AssMatrix.FIND('-') THEN BEGIN
                    REPEAT
                      IF EmpRec.GET("Assignment Matrix-X"."Employee No") THEN BEGIN
                         IF (EmpRec.Status=EmpRec.Status::Active) THEN
                           AssMatrix.VALIDATE(Code);
                           AssMatrix.MODIFY
                      END;
                      IF AssMatrix."Closing Balance" <= 0 THEN BEGIN
                        AssMatrix.Amount := 0;
                        AssMatrix.MODIFY;
                      END;
                     UNTIL AssMatrix.NEXT=0;
                    END;
                   UNTIL Loan.NEXT=0;
                  END;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/ClosePayperiod.rdlc';
        }
    }

    var
        Proceed: Boolean;
        CurrentPeriodEnd: Date;
        DaysAdded: Code[10];
        PayPeriod: Record "Payroll PeriodX";
        StartingDate: Date;
        PayperiodStart: Date;
        LoansUpdate: Boolean;
        PayHistory: Record "Employee Ledger EntryX";
        EmpRec: Record Employee;
        TaxableAmount: Decimal;
        RightBracket: Boolean;
        AmountRemaining: Decimal;
        IncomeTax: Decimal;
        NetPay: Decimal;
        Loan: Record "Loans transactionsX";
        ReducedBal: Decimal;
        InterestAmt: Decimal;
        CompRec: Record "Human Resources Setup";
        HseLimit: Decimal;
        ExcessRetirement: Decimal;
        relief: Decimal;
        Outstanding: Decimal;
        CreateRec: Boolean;
        benefits: Record EarningsX;
        deductions: Record DeductionsX;
        InterestDiff: Decimal;
        Rounding: Boolean;
        PD: Record "Assignment Matrix-X";
        Pay: Record EarningsX;
        Ded: Record DeductionsX;
        TaxCode: Code[10];
        CfAmount: Decimal;
        TempAmount: Decimal;
        EmpRec1: Record Employee;
        Emprec2: Record Employee;
        NewPeriod: Date;
        AssMatrix: Record "Assignment Matrix-X";
        PayrollRun: Report "Payroll Run";
        Schedule: Record "Repayment Schedule";
        Window: Dialog;
        EmployeeName: Text[200];
        GetGroup: Codeunit Payroll3;
        GroupCode: Code[20];
        CUser: Code[20];
        LoanApplicationForm: Record "Loan Application";
        Discontinue: Boolean;
        PayPeriodRecX: Record "Payroll PeriodX";

    procedure GetCurrentPeriod(var Payperiod: Record "Payroll PeriodX")
    begin
        CurrentPeriodEnd:=Payperiod."Starting Date";
        StartingDate:=CurrentPeriodEnd;
        CurrentPeriodEnd:= CALCDATE('1M',CurrentPeriodEnd-1);
    end;

    procedure DeducePayPeriod()
    var
        PayPeriodRec: Record "Payroll PeriodX";
    begin
        PayPeriodRec.RESET;
        PayPeriodRec.SETRANGE(PayPeriodRec."Close Pay",FALSE);
        IF PayPeriodRec.FIND('-') THEN
        PayperiodStart:=PayPeriodRec."Starting Date";
    end;

    procedure ClosePeriodTrans()
    var
        EarnDeduct: Record "Assignment Matrix-X";
    begin
        EarnDeduct.RESET;
        EarnDeduct.SETRANGE(EarnDeduct."Payroll Period",PayperiodStart);
        IF EarnDeduct.FIND('-') THEN
           REPEAT
               EarnDeduct.Closed:=TRUE;
               EarnDeduct."Payroll Period":=PayperiodStart;
               EarnDeduct.MODIFY;
           UNTIL EarnDeduct.NEXT=0;
    end;

    procedure CreateNewEntries(var CurrPeriodStat: Date)
    var
        PaymentDed: Record "Assignment Matrix-X";
        AssignMatrix: Record "Assignment Matrix-X";
    begin
          /*This function creates new entries for the next Payroll period which are accessible and editable
          by the user of the Payroll. It should ideally create new entries if the EmpRec is ACTIVE*/
             MESSAGE('Test %1',PayperiodStart);
           NewPeriod:=CALCDATE('+1M',PayperiodStart);

         Window.OPEN('Creating Next period entries ##############################1',EmployeeName);
             PaymentDed.RESET;
             PaymentDed.SETRANGE(PaymentDed."Payroll Period",PayperiodStart);
             PaymentDed.SETRANGE(PaymentDed."Next Period Entry",TRUE);
             //PaymentDed.SETFILTER(PaymentDed.Amount, '<>%1',0);
             IF PaymentDed.FIND('-') THEN  BEGIN
               REPEAT
                  CreateRec:=TRUE;
                  AssignMatrix.INIT;
                  AssignMatrix."Employee No":=PaymentDed."Employee No";
                  AssignMatrix.Type:=PaymentDed.Type;
                  AssignMatrix.Code:=PaymentDed.Code;
                  AssignMatrix."Department Code":=PaymentDed."Department Code";
                  AssignMatrix."Reference No":=PaymentDed."Reference No";
                  AssignMatrix.Retirement:=PaymentDed.Retirement;
                  AssignMatrix."Payroll Period":=CALCDATE('1M',PayperiodStart);
                  AssignMatrix.Amount:=PaymentDed.Amount;
                  AssignMatrix.Description:=PaymentDed.Description;
                  AssignMatrix."Salary Pointer":=EmpRec."Salary Scale";
                  AssignMatrix.Taxable:=PaymentDed.Taxable;
                  AssignMatrix."Tax Deductible":=PaymentDed."Tax Deductible";
                  AssignMatrix.Frequency:=PaymentDed.Frequency;
                  AssignMatrix."Pay Period":=PaymentDed."Pay Period";
                  AssignMatrix."Non-Cash Benefit":=PaymentDed."Non-Cash Benefit";
                  AssignMatrix.Quarters:=PaymentDed.Quarters;
                  AssignMatrix."No. of Units":=PaymentDed."No. of Units";
                  AssignMatrix.Section:=PaymentDed.Section;
                  AssignMatrix."Basic Pay":=PaymentDed."Basic Pay";
                  AssignMatrix."Salary Grade":=PaymentDed."Salary Grade";
                  AssignMatrix."Department Code":=PaymentDed."Department Code";
                  AssignMatrix."Employer Amount":=PaymentDed."Employer Amount";
                  AssignMatrix."Department Code":=PaymentDed."Department Code";
                  AssignMatrix."Next Period Entry":=PaymentDed."Next Period Entry";
                  AssignMatrix."Posting Group Filter":=PaymentDed."Posting Group Filter";
                  AssignMatrix."Loan Repay":=PaymentDed."Loan Repay";
                  AssignMatrix.DebitAcct:=PaymentDed.DebitAcct;
                  AssignMatrix.CreditAcct:=PaymentDed.CreditAcct;
                  AssignMatrix."Basic Salary Code":=PaymentDed."Basic Salary Code";
                  AssignMatrix."Normal Earnings":=PaymentDed."Normal Earnings";
                  AssignMatrix."Effective End Date":=PaymentDed."Effective End Date";
                  AssignMatrix."Effective Start Date":=PaymentDed."Effective Start Date";

                  AssignMatrix."Tax Relief":=PaymentDed."Tax Relief";

                 // IF PaymentDed."Department Code" ='' THEN
                 //  BEGIN
                   Emprec2.RESET;
                   IF Emprec2.GET(PaymentDed."Employee No") THEN BEGIN
                     Emprec2.CALCFIELDS(Emprec2.Department,Emprec2.Branch,Emprec2.Paypoint,Emprec2."Staffing Group");

                    //AssignMatrix."Department Code":=Emprec2."Global Dimension 1 Code";
                    AssignMatrix."Department Code":=Emprec2.Department;
                    AssignMatrix."Profit Centre":=Emprec2."Global Dimension 2 Code";
                   AssignMatrix.Branch:=Emprec2.Branch;
                   AssignMatrix."Pay Point":=Emprec2.Paypoint;
                    AssignMatrix."Staffing Group":=Emprec2."Staffing Group";
                    AssignMatrix."Posting Group Filter":=Emprec2."Posting Group";
                   END;
         //carry forward

        IF deductions.GET(PaymentDed.Code) THEN BEGIN

        IF PaymentDed."Closing Balance">0 THEN BEGIN
        AssignMatrix."Opening Balance":=PaymentDed."Closing Balance";
        IF deductions."Balance Type"=deductions."Balance Type"::Decreasing THEN BEGIN
        IF PaymentDed."Closing Balance"<=ABS(AssignMatrix.Amount) THEN
        AssignMatrix.Amount:=-PaymentDed."Closing Balance"
        ELSE
        AssignMatrix."Closing Balance":=PaymentDed."Closing Balance"+AssignMatrix.Amount;
        END;

        IF deductions."Balance Type"=deductions."Balance Type"::Increasing THEN
        AssignMatrix."Closing Balance":=PaymentDed."Closing Balance"-AssignMatrix.Amount;
        END;
        END;

                 //END EMM
               IF EmpRec.GET(PaymentDed."Employee No") THEN BEGIN
                  // AssignMatrix."Payroll Group":=EmpRec."Posting Group";


               Window.UPDATE(1,EmpRec."First Name"+' '+EmpRec."Middle Name"+ ' '+EmpRec."Last Name");

                   IF (EmpRec.Status=EmpRec.Status::Active) AND (CreateRec=TRUE) THEN
                      AssignMatrix.INSERT;
                   END;
                UNTIL PaymentDed.NEXT=0;
             END;



        ///carry forward any Non-recurring deductions;;

             PaymentDed.RESET;
             PaymentDed.SETRANGE(PaymentDed."Payroll Period",PayperiodStart);
             PaymentDed.SETRANGE(PaymentDed."Next Period Entry",FALSE);
             PaymentDed.SETFILTER(PaymentDed."Closing Balance", '>%1',0);
             IF PaymentDed.FIND('-') THEN  BEGIN
               REPEAT
                  CreateRec:=TRUE;
                  AssignMatrix.INIT;
                  AssignMatrix."Employee No":=PaymentDed."Employee No";
                  AssignMatrix.Type:=PaymentDed.Type;
                  AssignMatrix.Code:=PaymentDed.Code;
                  AssignMatrix."Department Code":=PaymentDed."Department Code";
                  AssignMatrix."Reference No":=PaymentDed."Reference No";
                  AssignMatrix.Retirement:=PaymentDed.Retirement;
                  AssignMatrix."Payroll Period":=CALCDATE('1M',PayperiodStart);
                  AssignMatrix.Amount:=PaymentDed.Amount;
                  AssignMatrix.Description:=PaymentDed.Description;
                  AssignMatrix.Taxable:=PaymentDed.Taxable;
                  AssignMatrix."Tax Deductible":=PaymentDed."Tax Deductible";
                  AssignMatrix.Frequency:=PaymentDed.Frequency;
                  AssignMatrix."Pay Period":=PaymentDed."Pay Period";
                  AssignMatrix."Salary Pointer":=EmpRec."Salary Scale";
                  AssignMatrix."Non-Cash Benefit":=PaymentDed."Non-Cash Benefit";
                  AssignMatrix.Quarters:=PaymentDed.Quarters;
                  AssignMatrix."No. of Units":=PaymentDed."No. of Units";
                  AssignMatrix.Section:=PaymentDed.Section;
                  AssignMatrix."Basic Pay":=PaymentDed."Basic Pay";
                  AssignMatrix."Salary Grade":=PaymentDed."Salary Grade";
                  AssignMatrix."Department Code":=PaymentDed."Department Code";
                  AssignMatrix."Employer Amount":=PaymentDed."Employer Amount";
                  AssignMatrix."Department Code":=PaymentDed."Department Code";
                  AssignMatrix."Next Period Entry":=PaymentDed."Next Period Entry";
                  AssignMatrix."Posting Group Filter":=PaymentDed."Posting Group Filter";
                  AssignMatrix."Loan Repay":=PaymentDed."Loan Repay";
                  AssignMatrix.DebitAcct:=PaymentDed.DebitAcct;
                  AssignMatrix.CreditAcct:=PaymentDed.CreditAcct;
                  AssignMatrix."Basic Salary Code":=PaymentDed."Basic Salary Code";
                  AssignMatrix."Normal Earnings":=PaymentDed."Normal Earnings";

                  AssignMatrix."Tax Relief":=PaymentDed."Tax Relief";
                  AssignMatrix."Effective End Date":=PaymentDed."Effective End Date";
                  AssignMatrix."Effective Start Date":=PaymentDed."Effective Start Date";
                 // IF PaymentDed."Department Code" ='' THEN
                 //  BEGIN
                   Emprec2.RESET;
                   IF Emprec2.GET(PaymentDed."Employee No") THEN BEGIN
                     Emprec2.CALCFIELDS(Emprec2.Department,Emprec2.Branch,Emprec2.Paypoint,Emprec2."Staffing Group");

                    //AssignMatrix."Department Code":=Emprec2."Global Dimension 1 Code";
                    AssignMatrix."Department Code":=Emprec2.Department;
                    AssignMatrix."Profit Centre":=Emprec2."Global Dimension 2 Code";
                    AssignMatrix.Branch:=Emprec2.Branch;
                   AssignMatrix."Pay Point":=Emprec2.Paypoint;
                   AssignMatrix."Staffing Group":=Emprec2."Staffing Group";
                    AssignMatrix."Posting Group Filter":=Emprec2."Posting Group";
                   END;

         //carry forward
        IF deductions.GET(PaymentDed.Code) THEN BEGIN

        IF PaymentDed."Closing Balance">0 THEN BEGIN
        AssignMatrix."Opening Balance":=PaymentDed."Closing Balance";
        IF deductions."Balance Type"=deductions."Balance Type"::Decreasing THEN BEGIN
        IF PaymentDed."Closing Balance"<=ABS(AssignMatrix.Amount) THEN
        AssignMatrix.Amount:=-PaymentDed."Closing Balance"
        ELSE
        AssignMatrix."Closing Balance":=PaymentDed."Closing Balance"+AssignMatrix.Amount;
        END;

        IF deductions."Balance Type"=deductions."Balance Type"::Increasing THEN
        AssignMatrix."Closing Balance":=PaymentDed."Closing Balance"-AssignMatrix.Amount;
        END;
        END;


                 //END EMM
               IF EmpRec.GET(PaymentDed."Employee No") THEN BEGIN
                  // AssignMatrix."Payroll Group":=EmpRec."Posting Group";


               Window.UPDATE(1,EmpRec."First Name"+' '+EmpRec."Middle Name"+ ' '+EmpRec."Last Name");

                   IF (EmpRec.Status=EmpRec.Status::Active) AND (CreateRec=TRUE) THEN
                      AssignMatrix.INSERT;
                   END;
                UNTIL PaymentDed.NEXT=0;
             END;



         //end carry forward any Non-recurring deductions;;




        //Manage loans

             PaymentDed.RESET;
             PaymentDed.SETRANGE(PaymentDed."Payroll Period",NewPeriod);
             PaymentDed.SETRANGE(Type,PaymentDed.Type::Deduction);
             IF PaymentDed.FIND('-') THEN  BEGIN
              REPEAT
              IF LoanApplicationForm.GET(PaymentDed."Reference No",PaymentDed.Code) THEN
              BEGIN
              LoanApplicationForm.SETRANGE(LoanApplicationForm."Date filter",0D,PayperiodStart);
              LoanApplicationForm.CALCFIELDS(LoanApplicationForm."Total Repayment");
              IF (LoanApplicationForm."Approved Amount"+LoanApplicationForm."Total Repayment")=0 THEN
              BEGIN
              MESSAGE('Loan %1 has expired',PaymentDed."Reference No");
              PaymentDed.DELETE;
              END
              ELSE
              BEGIN
              IF (LoanApplicationForm."Approved Amount"+LoanApplicationForm."Total Repayment")<LoanApplicationForm.Repayment THEN
              BEGIN

              LoanApplicationForm.CALCFIELDS(LoanApplicationForm."Total Repayment");

              PaymentDed.Amount:=-(LoanApplicationForm."Approved Amount"+LoanApplicationForm."Total Repayment");
              PaymentDed."Next Period Entry":=FALSE;
              PaymentDed.MODIFY;
              END;

              END;
              END;

              UNTIL PaymentDed.NEXT=0;
             END;
    end;

    procedure Initialize()
    var
        InitEarnDeduct: Record "Assignment Matrix-X";
    begin

        InitEarnDeduct.SETRANGE(InitEarnDeduct.Closed,FALSE);

        REPEAT
          InitEarnDeduct."Payroll Period":=PayperiodStart;
          InitEarnDeduct.MODIFY;
        UNTIL InitEarnDeduct.NEXT=0;
    end;

    procedure GetTaxBracket(var TaxableAmount: Decimal)
    var
        TaxTable: Record BracketsX;
        TotalTax: Decimal;
        Tax: Decimal;
        EndTax: Boolean;
    begin
        AmountRemaining:=TaxableAmount;
        AmountRemaining:=AmountRemaining;
        AmountRemaining:=ROUND(AmountRemaining,0.01);
        EndTax:=FALSE;

        TaxTable.SETRANGE("Table Code",TaxCode);

        IF TaxTable.FIND('-') THEN
        BEGIN
          REPEAT
           IF AmountRemaining<=0 THEN
              EndTax:=TRUE
           ELSE
            BEGIN
             IF ROUND((TaxableAmount),0.01)>TaxTable."Upper Limit" THEN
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
        IncomeTax:=-TotalTax;
    end;

    procedure CreateLIBenefit(var Employee: Code[10]; var BenefitCode: Code[10]; var ReducedBalance: Decimal)
    var
        PaymentDeduction: Record "Assignment Matrix-X";
        Payrollmonths: Record "Payroll PeriodX";
        allowances: Record EarningsX;
    begin
        PaymentDeduction.INIT;
        PaymentDeduction."Employee No":=Employee;
        PaymentDeduction.Code:=BenefitCode;
        PaymentDeduction.Type:=PaymentDeduction.Type::Payment;
        PaymentDeduction."Payroll Period":=CALCDATE('1M',PayperiodStart);
        PaymentDeduction.Amount:=ReducedBalance*InterestDiff;
        PaymentDeduction."Non-Cash Benefit":=TRUE;
        PaymentDeduction.Taxable:=TRUE;
        //PaymentDeduction."Next Period Entry":=TRUE;
        IF allowances.GET(BenefitCode) THEN
        PaymentDeduction.Description:=allowances.Description;
        PaymentDeduction.INSERT;
    end;

    procedure CoinageAnalysis(var NetPay: Decimal) NetPay1: Decimal
    var
        Index: Integer;
        Intex: Integer;
        AmountArray: array[15] of Decimal;
        NoOfUnitsArray: array[15] of Integer;
        MinAmount: Decimal;
    begin
    end;

    procedure UpdateSalaryPointers(var PayrollPeriod: Date)
    var
        Emp: Record Employee;
        RollingMonth: Integer;
        Present: Integer;
        Halt: Integer;
        ScaleBenefits: Record "Scale Benefits";
        IncremenalMonth: Integer;
        NewDateMonth: Integer;
        SalaryPointersrec: Record "Salary Pointers";
        NewPointer: Integer;
        NewPreset: Code[10];
        SalaryPrec: Record "Salary Pointers";
        SalaryPointer: Integer;
    begin
        Emp.RESET;
        Emp.SETRANGE(Emp.Status,Emp.Status::Active);
        Emp.SETFILTER("Incremental Month",'<>%1',0D);
        Emp.SETFILTER(Present,'<>%1','');
        //Emp.SETFILTER(Halt,'<>%1','');
        //Emp.SETRANGE("No.",'2018012');
        IF Emp.FINDSET THEN
        BEGIN
        REPEAT

        /*IF FORMAT(DATE2DMY(NewPeriod,2))=Emp."Incremental Month" THEN
        BEGIN*/ ///Commented by Morris 11.12.2020
        IncremenalMonth := DATE2DMY(Emp."Incremental Month", 2);
        NewDateMonth:=DATE2DMY(NewPeriod,2);
        IF NewDateMonth=IncremenalMonth THEN
        BEGIN
        EVALUATE(Present,Emp.Present);
        //EVALUATE(Halt,Emp.Halt);
        SalaryPointersrec.RESET;
        // IF (Present+1)<Halt THEN
        // BEGIN
        SalaryPointersrec.RESET;
        SalaryPointersrec.SETRANGE("Salary Scale",Emp."Salary Scale");
        SalaryPointersrec.SETRANGE("Salary Pointer",Emp.Present);
        IF SalaryPointersrec.FINDSET THEN BEGIN
        NewPointer:=SalaryPointersrec."Pointer Int"+1;
        SalaryPrec.RESET;
        SalaryPrec.SETRANGE("Salary Scale",Emp."Salary Scale");
        SalaryPrec.SETRANGE("Pointer Int",NewPointer);
        IF SalaryPrec.FINDSET THEN BEGIN
        NewPreset:=SalaryPrec."Salary Pointer";
        Emp.Previous:=FORMAT(Present);
        Emp.Present:=NewPreset;
        //Emp.VALIDATE(Emp.Present);
        Emp.MODIFY;
        END;
        END;
        //END;
        // MESSAGE(FORMAT(Emp."First Name"));
        // ERROR(FORMAT(Emp.Present));

        ScaleBenefits.RESET;
        ScaleBenefits.SETRANGE(ScaleBenefits."Salary Scale",Emp."Salary Scale");
        ScaleBenefits.SETRANGE(ScaleBenefits."Salary Pointer",Emp.Present);
        ScaleBenefits.SETFILTER("ED Code",'<>%1','HRDY');
        IF ScaleBenefits.FIND('-') THEN
        REPEAT
        AssMatrix.INIT;
        AssMatrix."Employee No":=Emp."No.";
        AssMatrix.VALIDATE(AssMatrix."Employee No");
        AssMatrix.Type:=AssMatrix.Type::Payment;
        AssMatrix.Code:=ScaleBenefits."ED Code";
        //AssMatrix.VALIDATE(AssMatrix.Code);
        AssMatrix."Payroll Period":=CALCDATE('1M',PayperiodStart);
        AssMatrix.Amount:=ScaleBenefits.Amount;
        IF NOT AssMatrix.INSERT THEN BEGIN
        AssMatrix.RESET;
        AssMatrix.SETRANGE("Employee No",Emp."No.");
        AssMatrix.SETRANGE(Code,ScaleBenefits."ED Code");
        AssMatrix.SETRANGE("Payroll Period",CALCDATE('1M',PayperiodStart));
        IF AssMatrix.FIND('-') THEN BEGIN
        AssMatrix.Amount:=ScaleBenefits.Amount;
        AssMatrix.MODIFY;
        END;
        END;
        UNTIL ScaleBenefits.NEXT=0;
        END;
        UNTIL Emp.NEXT=0;
        // validate codes.
        END;
    end;

    trigger OnPreReport()
    begin
          IF NOT CONFIRM('Please backup up before closing current period! OK to Proceed?') THEN
          ERROR('The period has not been closed');

        //  PayrollRun.RUN;
         DeducePayPeriod;

          ClosePeriodTrans;
          CreateNewEntries(PayperiodStart);
          UpdateSalaryPointers(PayperiodStart);
    end;
}

report 69013 "Close Directors Pay period"
{
    ProcessingOnly = true;
    UseRequestPage = false;
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("Directorsl PeriodX"; "Directorsl PeriodX")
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
                  PayPeriod.MODIFY;
                  MESSAGE('The period has been closed');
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
            LayoutFile = './src/Report/Layouts/CloseDirectorsPayperiod.rdlc';
        }
    }

    var
        Proceed: Boolean;
        CurrentPeriodEnd: Date;
        DaysAdded: Code[10];
        PayPeriod: Record "Directorsl PeriodX";
        StartingDate: Date;
        PayperiodStart: Date;
        LoansUpdate: Boolean;
        PayHistory: Record "Employee Ledger EntryX";
        EmpRec: Record Vendor;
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
        benefits: Record "Directors Earnings";
        deductions: Record "Director Deductions";
        InterestDiff: Decimal;
        Rounding: Boolean;
        PD: Record "Assignment Matrix-X";
        Pay: Record "Directors Earnings";
        Ded: Record "Director Deductions";
        TaxCode: Code[10];
        CfAmount: Decimal;
        TempAmount: Decimal;
        EmpRec1: Record Vendor;
        Emprec2: Record Vendor;
        NewPeriod: Date;
        AssMatrix: Record "Directorsl PeriodX";
        PayrollRun: Report "Directors Payroll Run";
        Schedule: Record "Repayment Schedule";
        Window: Dialog;
        EmployeeName: Text[200];
        GetGroup: Codeunit Payroll3;
        GroupCode: Code[20];
        CUser: Code[20];
        LoanApplicationForm: Record "Loan Application";
        Discontinue: Boolean;
        directorLedger: Record "Director Ledger Entry";

    procedure GetCurrentPeriod(var Payperiod: Record "Directorsl PeriodX")
    begin
        CurrentPeriodEnd:=Payperiod."Starting Date";
        StartingDate:=CurrentPeriodEnd;
        CurrentPeriodEnd:= CALCDATE('1M',CurrentPeriodEnd-1);
    end;

    procedure DeducePayPeriod()
    var
        PayPeriodRec: Record "Directorsl PeriodX";
    begin
        PayPeriodRec.RESET;
        PayPeriodRec.SETRANGE(PayPeriodRec."Close Pay",FALSE);
        IF PayPeriodRec.FIND('-') THEN
        PayperiodStart:=PayPeriodRec."Starting Date";
    end;

    procedure ClosePeriodTrans()
    var
        EarnDeduct: Record "Director Ledger Entry";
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

    procedure Initialize()
    var
        InitEarnDeduct: Record "Director Ledger Entry";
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
        PaymentDeduction: Record "Director Ledger Entry";
        Payrollmonths: Record "Directorsl PeriodX";
        allowances: Record "Directors Earnings";
    begin
        PaymentDeduction.INIT;
        PaymentDeduction."Director No":=Employee;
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

    trigger OnPreReport()
    begin
        IF NOT CONFIRM('Please backup up before closing current period! OK to Proceed?') THEN
        ERROR('The period has not been closed');

        PayrollRun.RUN;

        DeducePayPeriod;
        ClosePeriodTrans;
    end;
}

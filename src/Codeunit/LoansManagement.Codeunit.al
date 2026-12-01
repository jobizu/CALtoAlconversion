codeunit 69004 LoansManagement
{

    trigger OnRun()
    begin
    end;

    var
        RepaymentSchedule: Record "Loan Repayment Schedule";
        NewSchedule: Record "Loan Repayment Schedule";
        RemainingPrincipal: Decimal;
        RepaymentStartDate: Date;
        i: Integer;
        PrevousRepaymentDate: Date;
        MonthlyRate: Decimal;

    procedure GenerateRepaymentSchedule(var LoanDetails: Record "Loan Application")
    begin
        WITH LoanDetails DO BEGIN


        //Reducing Balance Schedule

        IF "Interest Calculation Method"="Interest Calculation Method"::"Reducing Balance" THEN BEGIN
        RemainingPrincipal:=LoanDetails."Approved Amount";

        PrevousRepaymentDate:="Issued Date";
        //RepaymentStartDate:=CALCDATE("Grace Period","Issued Date");
        RepaymentStartDate:="Issued Date";
        FOR i:=1 TO Instalment DO BEGIN

        NewSchedule.INIT;

        NewSchedule."Loan No.":=LoanDetails."Loan No";
        NewSchedule."Employee No.":="Employee No";
        NewSchedule."Loan Product Type":="Loan Product Type";
        NewSchedule."Repayment Date":=RepaymentStartDate;
        NewSchedule."Instalment No":=i;
        NewSchedule."Loan Amount":=LoanDetails."Approved Amount";
        NewSchedule."Interest Rate":="Interest Rate";

        //if "Interest Frequency Period"=1M then
        NewSchedule."Monthly Interest":=((NewSchedule."Interest Rate"/100)/12)*RemainingPrincipal;
        NewSchedule."Monthly Repayment":=Repayment+NewSchedule."Monthly Interest";

        //else
        //NewSchedule."Monthly Interest":=((NewSchedule."Interest Rate"/100))*RemainingPrincipal*((RepaymentStartDate-PrevousRepaymentDate)
        ///365);
        NewSchedule."Principal Repayment":=Repayment;
        NewSchedule."Balance B/F":=RemainingPrincipal;
        NewSchedule."Balance C/F":=RemainingPrincipal-NewSchedule."Principal Repayment";
        IF NewSchedule."Principal Repayment">NewSchedule."Balance B/F" THEN BEGIN
        NewSchedule."Principal Repayment":=NewSchedule."Balance B/F";
        NewSchedule."Balance C/F":=NewSchedule."Balance B/F"-NewSchedule."Principal Repayment";
        NewSchedule."Monthly Repayment":=NewSchedule."Principal Repayment"+NewSchedule."Monthly Interest";
        END;


        //IF NOT NewSchedule.GET("Loan No.",RepaymentSchedule."Expected Interest Date") THEN
        NewSchedule.INSERT;
        PrevousRepaymentDate:=RepaymentStartDate;
        RepaymentStartDate:=CALCDATE('1M',RepaymentStartDate);
        RemainingPrincipal:=RemainingPrincipal-NewSchedule."Principal Repayment";
        END;


        END;
        //end reducing balance

        /*

        //Fixed Rate Schedule

        IF "Interest Calculation Method"="Interest Calculation Method"::"Flat Rate" THEN BEGIN
        RemainingPrincipal:="Loan Amount";

        RepaymentStartDate:=CALCDATE("Grace Period","Issued Date");
        FOR i:=1 TO Term DO BEGIN

        NewSchedule.INIT;

        NewSchedule."Loan No.":="Loan  No.";
        NewSchedule."Client No.":="Client Code";
        NewSchedule."Repayment Date":=RepaymentStartDate;
        NewSchedule."Loan Product Type":="Loan product type";
        NewSchedule."Instalment No":=i;
        NewSchedule."Loan Amount":="Loan Amount";
        NewSchedule."Interest Rate":="Interest Rate";
        NewSchedule."Monthly Repayment":="Periodic Repayment";
        NewSchedule."Monthly Interest":=((NewSchedule."Interest Rate"/100)/12)*"Gross Loan Amount";
        NewSchedule."Principal Repayment":="Periodic Repayment"-NewSchedule."Monthly Interest";


        //IF NOT NewSchedule.GET("Loan No.",RepaymentSchedule."Expected Interest Date") THEN
        NewSchedule.INSERT;

        RepaymentStartDate:=CALCDATE("Interest Frequency Period",RepaymentStartDate);
        //RemainingPrincipal:=RemainingPrincipal-NewSchedule."Principal Repayment";
        END;


        END;
        //end Fixed Rate

        */

         END;
    end;

    procedure DeleteRepaymentSchedule(var LoanDetails: Record "Loan Application")
    begin
        WITH LoanDetails DO BEGIN


        IF CONFIRM('Are you sure you want to delete the repayment schedule?')=TRUE THEN BEGIN

        NewSchedule.RESET;
        NewSchedule.SETRANGE(NewSchedule."Loan No.","Loan No");
        NewSchedule.DELETEALL;

        END;
        //END ELSE BEGIN
        //ERROR('Loan Status Must Be Open!');
        //END;


         END;
    end;
}

table 69011 "Loan Application"
{
    LookupPageId = "Loan Applications";
    DrillDownPageId = "Loan Applications";

    fields
    {
        field(1; "Loan No"; Code[20])
        {

            trigger OnValidate()
            begin
                IF "Loan No" <> xRec."Loan No" THEN BEGIN
                  IF LoanType.GET("Loan Product Type") THEN

                  BEGIN
                    NoSeriesMgt.TestManual(LoanType."Loan No Series");
                    "No Series" := '';
                  END;
                END;
            end;
        }
        field(2; "Application Date"; Date)
        {
        }
        field(3; "Loan Product Type"; Code[20])
        {
            TableRelation = "Loan Product Type".Code;

            trigger OnValidate()
            begin
                IF LoanType.GET("Loan Product Type") THEN
                BEGIN
                  "Interest Deduction Code":=LoanType."Interest Deduction Code";
                  "Deduction Code":=LoanType."Deduction Code";
                  Description:=LoanType.Description;
                  "Interest Rate":=LoanType."Interest Rate";
                  "Interest Calculation Method":=LoanType."Interest Calculation Method";

                END;
            end;
        }
        field(4; "Amount Requested"; Decimal)
        {
        }
        field(5; "Approved Amount"; Decimal)
        {

            trigger OnValidate()
            begin
                IF "Interest Calculation Method" = "Interest Calculation Method"::" " THEN
                  ERROR('Interest Calculation method can only be Balance');;


                Installments:=Instalment;
                IF Installments <=0 THEN
                 ERROR('Number of installments must be greater than Zero!');

                IF LoanType.GET("Loan Product Type") THEN BEGIN
                IF "Interest Calculation Method" = "Interest Calculation Method"::"Reducing Balance" THEN BEGIN
                    Repayment := ROUND("Approved Amount"/ Installments,0.0001,'>');

                 /* IF "Interest Rate" = 0 THEN
                    Repayment := ROUND("Approved Amount"/ Installments,0.0001,'>')
                  ELSE
                    Repayment := ROUND(DebtService("Approved Amount","Interest Rate",Installments),0.0001,'>');*/
                END;
                END;
                //"Total Repayment":=Installments*Repayment;

                //Flat Rate
                //

                IF "Interest Calculation Method" ="Interest Calculation Method"::"Flat Rate" THEN

                 BEGIN
                   Repayment:=ROUND(("Approved Amount"/Installments)+FlatRateCalc("Approved Amount",Interest),0.01,'>');
                   "Flat Rate Interest":=ROUND(FlatRateCalc("Approved Amount","Interest Rate"),0.01,'>');
                   "Flat Rate Principal":=Repayment-"Flat Rate Interest";
                 END;


                 "Approved Amount":=ABS("Approved Amount");
            end;
        }
        field(6; "Loan Status"; Option)
        {
            OptionCaption = 'Application,Being Processed,Rejected,Approved,Issued,Being Repaid,Repaid';
            OptionMembers = Application,"Being Processed",Rejected,Approved,Issued,"Being Repaid",Repaid;
        }
        field(7; "Issued Date"; Date)
        {
            TableRelation = "Payroll PeriodX"."Starting Date";
        }
        field(8; Instalment; Integer)
        {
        }
        field(9; Repayment; Decimal)
        {
        }
        field(10; "Flat Rate Principal"; Decimal)
        {
        }
        field(11; "Flat Rate Interest"; Decimal)
        {
        }
        field(12; "Interest Rate"; Decimal)
        {
        }
        field(13; "No Series"; Code[10])
        {
        }
        field(14; "Interest Calculation Method"; Option)
        {
            OptionMembers = " ","Flat Rate","Reducing Balance";
        }
        field(15; "Employee No"; Code[20])
        {
            TableRelation = Employee."No." where(Status = const(Active));
        }
        field(16; "Employee Name"; Text[100])
        {
        }
        field(17; "Payroll Group"; Code[20])
        {
            TableRelation = "Employee Posting GroupX".Code;
        }
        field(18; Description; Text[80])
        {
        }
        field(19; "Opening Loan"; Boolean)
        {
            Editable = true;
        }
        field(20; "Total Repayment"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee No"), Type = const(Deduction), Code = field("Deduction Code"), "Payroll Period" = field(upperlimit("Date filter")), "Reference No" = field("Loan No")));
            Editable = false;
        }
        field(21; "Date filter"; Date)
        {
            FieldClass = FlowFilter;
        }
        field(22; "Period Repayment"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee No"), Type = const(Deduction), Code = field("Deduction Code"), "Payroll Period" = field(upperlimit("Date filter")), "Reference No" = field("Loan No")));
            Editable = false;
        }
        field(23; Interest; Decimal)
        {
        }
        field(24; "Interest Imported"; Decimal)
        {
        }
        field(25; "principal imported"; Decimal)
        {
        }
        field(26; "Interest Rate Per"; Option)
        {
            OptionMembers = " ",Annum,Monthly;
        }
        field(27; "Reference No"; Code[50])
        {
        }
        field(28; "Interest Deduction Code"; Code[10])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Loan Product Type"."Interest Deduction Code" where(Code = field("Loan Product Type")));
            TableRelation = DeductionsX;
        }
        field(29; "Deduction Code"; Code[10])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Loan Product Type"."Deduction Code" where(Code = field("Loan Product Type")));
            TableRelation = DeductionsX;
        }
        field(30; "Debtors Code"; Code[10])
        {
            TableRelation = Customer;
        }
        field(31; "Interest Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Employee No"), Type = const(Deduction), Code = field("Interest Deduction Code"), "Payroll Period" = field(upperlimit("Date filter")), "Reference No" = field("Loan No")));
        }
        field(32; "External Document No"; Code[20])
        {
        }
        field(33; Receipts; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Non Payroll Receipts".Amount where("Loan No" = field("Loan No"), "Receipt Date" = field("Date filter")));
            Editable = false;
        }
        field(34; "HELB No."; Code[50])
        {
        }
        field(35; "University Name"; Code[100])
        {
        }
        field(36; "Stop Loan"; Boolean)
        {
        }
        field(37; "Refinanced From Loan:"; Code[20])
        {
        }
        field(38; Employee2; Text[50])
        {
            FieldClass = Normal;
        }
        field(39; "Employee Name."; Text[50])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Employee."Emp F L" where("No." = field("Employee No")));
        }
        field(40; "Description."; Text[50])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Loan Product Type".Description where(Code = field("Loan Product Type")));
        }
    }
    keys
    {
        key(Key1; "Loan No", "Loan Product Type")
        {
            Clustered = true;
        }
        key(Key2; "Payroll Group", "Loan Product Type")
        {
        }
    }

    var
        NoSeriesMgt: Codeunit "No. Series";
        HRsetup: Record "Human Resources Setup";
        LoanType: Record "Loan Product Type";
        EmpRec: Record Employee;
        PeriodInterest: Decimal;
        Installments: Decimal;
        NewSchedule: Record "Repayment Schedule";
        RunningDate: Date;
        Interest: Decimal;
        FlatPeriodInterest: Decimal;
        FlatRateTotalInterest: Decimal;
        FlatPeriodInterval: Code[10];
        LineNoInt: Integer;
        RemainingPrincipalAmountDec: Decimal;
        AssMatrix: Record "Assignment Matrix-X";

    procedure DebtService(Principal: Decimal; Interest: Decimal; PayPeriods: Integer): Decimal
    var
        PeriodInterest: Decimal;
    begin
        //PeriodInterval:=
        //EVALUATE(PeriodInterval,FORMAT("Instalment Period"));
        //1M
        //IF PeriodInterval='1M' THEN

         PeriodInterest:= Interest / 12 / 100;

        EXIT(PeriodInterest / (1 - POWER((1 + PeriodInterest),- PayPeriods)) * Principal);
        /*
         //1W
        IF PeriodInterval='1W' THEN
         PeriodInterest:= Interest / 52 / 100;
         //2W
        IF PeriodInterval='2W' THEN
         PeriodInterest:= Interest / 26 / 100;
         //1Q
        IF PeriodInterval='1Q' THEN
         PeriodInterest:= Interest / 4 / 100;


        */
    end;

    procedure CreateAnnuityLoan()
    var
        LoanEntryRec: Record "Loan Application";
        LoanTypeRec: Record "Loan Product Type";
        LoopEndBool: Boolean;
        LineNoInt: Integer;
        PeriodCode: Code[10];
        InterestAmountDec: Decimal;
        RemainingPrincipalAmountDec: Decimal;
        RepaymentAmountDec: Decimal;
        RoundPrecisionDec: Decimal;
        RoundDirectionCode: Code[10];
    begin
        //Loan Applic. No.,Group Code,Client Code,Loan no
        Installments:=Instalment;

        IF Installments <= 0 THEN
          ERROR('Instalment Amount must be specified');
        //IF  Repayment> "Approved Amount" THEN
        //  ERROR('Instalment Amount is higher than Principal');
        LoopEndBool := FALSE;

        LineNoInt := 0;

        LoanTypeRec.GET("Loan Product Type");

        CASE LoanTypeRec.Rounding OF
          LoanTypeRec.Rounding::Nearest:
            RoundDirectionCode := '=';
          LoanTypeRec.Rounding::Down:
            RoundDirectionCode := '<';
          LoanTypeRec.Rounding::Up:
            RoundDirectionCode := '>';
        END;

        RoundPrecisionDec := LoanTypeRec."Rounding Precision";
        //
        //EVALUATE(GP,FORMAT("Grace Period"));
        //
        RemainingPrincipalAmountDec :="Approved Amount";
        RunningDate:="Issued Date";

        REPEAT
          InterestAmountDec := ROUND(RemainingPrincipalAmountDec / 100 / 12 *
         LoanTypeRec."Interest Rate",RoundPrecisionDec,RoundDirectionCode);

          IF InterestAmountDec >=Repayment  THEN
            ERROR('This Loan is not possible because\the the instalment Amount must\be higher than %1',InterestAmountDec);
          //
          LineNoInt := LineNoInt + 1;

          NewSchedule."Instalment No":= LineNoInt;
          NewSchedule."Employee No":="Employee No";
          NewSchedule."Loan No" :="Loan No";
          NewSchedule."Repayment Date" := RunningDate;
          NewSchedule."Monthly Interest" := InterestAmountDec;
          NewSchedule."Monthly Repayment":=Repayment;
          NewSchedule."Loan Category":="Loan Product Type";
          NewSchedule."Loan Amount":="Approved Amount";

         // Area to be looked at
          IF LineNoInt=Installments THEN BEGIN
            NewSchedule."Remaining Debt" := 0;
            NewSchedule."Monthly Repayment":=RemainingPrincipalAmountDec+NewSchedule."Monthly Interest";
            NewSchedule."Principal Repayment" := NewSchedule."Monthly Repayment"-NewSchedule."Monthly Interest";

            LoopEndBool := TRUE;
          END;

          IF  (Repayment - InterestAmountDec) >= RemainingPrincipalAmountDec THEN BEGIN
            NewSchedule."Principal Repayment" := RemainingPrincipalAmountDec;
            NewSchedule."Remaining Debt" := 0;
            LoopEndBool := TRUE;
          END ELSE BEGIN
            NewSchedule."Principal Repayment" := Repayment - InterestAmountDec;
            RemainingPrincipalAmountDec := RemainingPrincipalAmountDec - (Repayment - InterestAmountDec);
            NewSchedule."Remaining Debt" := RemainingPrincipalAmountDec;
          END;
           NewSchedule.INSERT;
            RunningDate:=CALCDATE('1M',RunningDate)
            //RunningDate:=CALCDATE("Instalment Period",RunningDate)

          //MODIFY;
        UNTIL LoopEndBool;

        MESSAGE('Schedule Created');
    end;

    procedure FlatRateCalc(var FlatLoanAmount: Decimal; var FlatInterestRate: Decimal) FlatRateCalc: Decimal
    begin
        //FlatPeriodInterval:=
        //EVALUATE(FlatPeriodInterval,FORMAT("Instalment Period"));
        //1M
        //IF FlatPeriodInterval='1M' THEN

        FlatPeriodInterest:= FlatLoanAmount*FlatInterestRate/100*1/12;
        FlatRateCalc:= FlatPeriodInterest;

        /*
         //1W

        IF FlatPeriodInterval='1W' THEN
         FlatPeriodInterest:= FlatLoanAmount*FlatInterestRate/100*1/52;
         //2W
        IF FlatPeriodInterval='2W' THEN
         FlatPeriodInterest:= FlatLoanAmount*FlatInterestRate/100*1/26;
         //1Q
        IF FlatPeriodInterval='1Q' THEN
         FlatPeriodInterest:= FlatLoanAmount*FlatInterestRate/100*1/4;
        */
    end;

    procedure CreateFlatRateSchedule()
    begin
        // Flat Rate
        LineNoInt := 1;
        Installments:=Instalment;
        IF "Interest Calculation Method"="Interest Calculation Method"::"Flat Rate" THEN
        BEGIN
        RunningDate:="Issued Date";

        RemainingPrincipalAmountDec :="Approved Amount";

        IF LineNoInt <Installments+1 THEN BEGIN
         REPEAT
          NewSchedule."Instalment No":= LineNoInt;
          NewSchedule."Employee No" :="Employee No";
          NewSchedule."Loan No" :="Loan No";
          NewSchedule."Repayment Date" := RunningDate;
          NewSchedule."Monthly Interest" := "Flat Rate Interest";
          NewSchedule."Monthly Repayment":=Repayment;
          NewSchedule."Loan Category":="Loan Product Type";
          NewSchedule."Loan Amount":="Approved Amount";
          NewSchedule."Principal Repayment" := "Flat Rate Principal";
          IF LineNoInt=1 THEN
           RemainingPrincipalAmountDec:="Approved Amount"-Repayment
          ELSE
           RemainingPrincipalAmountDec:=RemainingPrincipalAmountDec-Repayment;
          NewSchedule."Remaining Debt" :=RemainingPrincipalAmountDec;
          NewSchedule."Instalment No" := LineNoInt;
          NewSchedule.INSERT;

          LineNoInt:=LineNoInt+1;
          RunningDate:=CALCDATE('CD+1M',RunningDate);

         UNTIL LineNoInt>Installments
         END;

        END;
        MESSAGE('Schedule Created');
    end;

    /*
    // Flat Rate
    LineNoInt := 1;
    //IF LoanTypeRec."Interest Calculation Method"=LoanTypeRec."Interest Calculation Method"::"Flat Rate" THEN
    IF "Interest Calculation Method"="Interest Calculation Method"::"Flat Rate" THEN
    BEGIN

    //
    EVALUATE(GP,FORMAT("Grace Period"));
    //
    RemainingPrincipalAmountDec :="Approved Amount";
    IF "Pays Interest During GP"=FALSE THEN BEGIN
     IF GP<>'' THEN
      RunningDate:=CALCDATE("Grace Period",RunningDate)
     ELSE
      RunningDate:=CALCDATE("Instalment Period",RunningDate);
    END ELSE
      RunningDate:=CALCDATE("Instalment Period",RunningDate);
    IF LineNoInt <Installments+1 THEN BEGIN
     REPEAT
      NewSchedule."Instalment No":= LineNoInt;
      NewSchedule."Member No." :="Client Code";
      NewSchedule."Loan No." :="Loan  No.";
      NewSchedule."Repayment Date" := RunningDate;
      NewSchedule."Monthly Interest" := "Flat rate Interest";
      NewSchedule."Monthly Repayment":=Repayment;
      NewSchedule."Loan Category":="Loan product type";
      NewSchedule."Loan Amount":="Approved Amount";
      NewSchedule."Group Code":="Group Code";
      NewSchedule."Loan Application No":="Loan  No.";
      NewSchedule."Principal Repayment" := "Flat Rate Principal";
      IF Installments=1 THEN
       RemainingPrincipalAmountDec:="Approved Amount"-Repayment
      ELSE
       RemainingPrincipalAmountDec:=RemainingPrincipalAmountDec-Repayment;

      NewSchedule."Remaining Debt" :=RemainingPrincipalAmountDec;

      NewSchedule."Instalment No" := LineNoInt;
      EVALUATE(ScheduleCode, FORMAT(LineNoInt));
      NewSchedule."Repayment Code":=ScheduleCode;

      LineNoInt:=LineNoInt+1;
       IF InstalmentDays<>0 THEN
        RunningDate:=RunningDate+InstalmentDays
       ELSE
        RunningDate:=CALCDATE("Instalment Period",RunningDate);
     NewSchedule.INSERT;
     UNTIL LineNoInt>Installments
     END;

    END;
    */

    trigger OnInsert()
    begin

        IF "Loan No" = '' THEN BEGIN
          IF LoanType.GET("Loan Product Type") THEN BEGIN
           LoanType.TESTFIELD(LoanType."Loan No Series");
           if "Loan No" = '' then begin
               "No Series" := LoanType."Loan No Series";
               if NoSeriesMgt.AreRelated(LoanType."Loan No Series", xRec."No Series") then
                   "No Series" := xRec."No Series";
               "Loan No" := NoSeriesMgt.GetNextNo("No Series", 0D);
           end else
               NoSeriesMgt.TestManual(LoanType."Loan No Series");
          END;
        END
    end;

    trigger OnModify()
    begin
        AssMatrix.RESET;
        AssMatrix.SETRANGE(AssMatrix."Employee No","Loan No",AssMatrix."Reference No");
        AssMatrix.SETRANGE(AssMatrix.Closed,TRUE);
        IF AssMatrix.FIND('-') THEN
        ERROR('Cannot modify a running loan');
    end;

    trigger OnDelete()
    begin
        IF "Loan Status"="Loan Status"::Issued THEN
        BEGIN
        AssMatrix.RESET;
        AssMatrix.SETRANGE(AssMatrix."Employee No","Loan No",AssMatrix."Reference No");
        AssMatrix.SETRANGE(AssMatrix.Closed,TRUE);
        IF AssMatrix.FIND('-') THEN
        ERROR('Cannot delete loan already issued');
        END;
    end;
}

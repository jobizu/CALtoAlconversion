table 69051 "Director Ledger Entry"
{
    DataCaptionFields = "Director No", Description;
    LookupPageId = "Director Ledger Entries";
    DrillDownPageId = "Director Ledger Entries";

    fields
    {
        field(1; "Director No"; Code[30])
        {
            TableRelation = Vendor;
            NotBlank = true;

            trigger OnValidate()
            begin
                IF DirectorRec.GET("Director No") THEN

                  BEGIN
                     DirectorRec.CALCFIELDS("Total Allowances","Total Deductions");

                     "Posting Group Filter":=DirectorRec."Vendor Posting Group";
                     "Department Code":=DirectorRec."Global Dimension 1 Code";
                   IF DirectorRec."Vendor Posting Group"='' THEN
                      ERROR('Assign  %1  %2 a posting group before assigning any earning or deduction',DirectorRec."No.",DirectorRec.Name);
                      "Pay Mode":=DirectorRec."Payroll Pay Mode";

                    // IF DirectorRec.Status<>DirectorRec.Status::Active THEN
                     // ERROR('Can only assign Earnings and deductions to Active DirectorRecoyees Please confirm if '+ //
                     // '%1 %2 is an Active DirectorRecoyee',DirectorRec."First Name",DirectorRec."Last Name");
                 END;
            end;
        }
        field(2; Type; Option)
        {
            OptionCaption = 'Payment,Deduction';
            OptionMembers = Payment,Deduction;
            NotBlank = false;
        }
        field(3; Code; Code[20])
        {
            TableRelation = if (Type = const(Payment)) "Directors Earnings" else if (Type = const(Deduction)) "Director Deductions";
            NotBlank = true;

            trigger OnValidate()
            begin

                  HRSetup.GET;
                 GetPayPeriod;
                 "Payroll Period":=PayStartDate;
                  "Pay Period":=PayPeriodText;

                //*********************Allowances Calculation rules etc***************
                   IF Type=Type::Payment THEN BEGIN
                     IF Payments.GET(Code) THEN
                       BEGIN
                        // check if blocked
                        IF Payments.Block=TRUE THEN
                         ERROR(' Earning Blocked');
                         Description:=Payments.Description;
                         IF Payments."Earning Type"=Payments."Earning Type"::"Tax Relief" THEN
                         "Tax Relief":=TRUE;
                         "Non-Cash Benefit":=Payments."Non-Cash Benefit";
                         Taxable:=Payments.Taxable;
                        "Tax Deductible":=Payments."Reduces Tax";
                         IF Payments."Pay Type"=Payments."Pay Type"::Recurring THEN
                        "Next Period Entry":=TRUE;
                          IF Payments."Calculation Method"=Payments."Calculation Method"::"Flat amount" THEN
                         Amount:=Payments."Flat Amount";


                   IF Payments."Calculation Method"=Payments."Calculation Method"::"% of Gross pay" THEN BEGIN
                   IF DirectorRec.GET("Director No") THEN
                   BEGIN
                   DirectorRec.SETRANGE(DirectorRec."Pay Period Filter","Payroll Period");
                   DirectorRec.CALCFIELDS(DirectorRec."Total Allowances");
                   Amount:=((Payments.Percentage/100)* (DirectorRec."Total Allowances"));
                   Amount:=PayrollRounding(Amount);//round
                   END;
                   END;

                   IF Payments."Calculation Method"=Payments."Calculation Method"::"% of Taxable income" THEN
                     BEGIN
                       IF DirectorRec.GET("Director No") THEN
                     BEGIN
                       DirectorRec.SETRANGE("Pay Period Filter",PayStartDate);
                       DirectorRec.CALCFIELDS(DirectorRec."Taxable Income");
                       Amount:=((Payments.Percentage/100)* (DirectorRec."Taxable Income"));
                       Amount:=PayrollRounding(Amount);//round
                     END;
                     END;
                       IF Payments."Reduces Tax" THEN BEGIN
                         //Amount:=-Amount;
                         Amount:=PayrollRounding(Amount);//round
                       END;

                   END;
                   END;

                   //*********Deductions****************************************
                   IF Type=Type::Deduction THEN BEGIN
                     IF Deductions.GET(Code) THEN
                   BEGIN
                      IF Deductions.Block=TRUE THEN
                       ERROR('Deduction Blocked');
                      Description:=Deductions.Description;
                      "G/L Account":=Deductions."G/L Account";
                      "Tax Deductible":=Deductions."Tax deductible";
                      Paye:=Deductions."PAYE Code";







                   IF Deductions.Type=Deductions.Type::Recurring THEN
                   "Next Period Entry":=TRUE;
                   IF Deductions."Calculation Method"=Deductions."Calculation Method"::"Flat Amount" THEN
                    BEGIN
                      Amount:=Deductions."Flat Amount";
                    END;


                   IF Deductions."Calculation Method"=Deductions."Calculation Method"::"Based on Table" THEN BEGIN
                   IF DirectorRec.GET("Director No") THEN
                   BEGIN
                   DirectorRec.CALCFIELDS(DirectorRec."Total Allowances");
                   Amount:=((Deductions.Percentage/100)* (DirectorRec."Total Allowances"));
                    Amount:=PayrollRounding(Amount);
                   END;
                 END;

                ///remove nega
                   IF Type=Type::Deduction THEN
                      Amount:=-Amount;

                   //*******New Addition*******************
                  IF Deductions."Calculation Method"=Deductions."Calculation Method"::"Based on Table" THEN BEGIN
                   GetPayPeriod;
                   DirectorRec.RESET;
                   DirectorRec.SETRANGE(DirectorRec."No.","Director No");
                   DirectorRec.SETRANGE(DirectorRec."Pay Period Filter",PayStartDate);
                   DirectorRec.CALCFIELDS(DirectorRec."Total Allowances");
                   // used gross pay new requirement for NHIF changed by Linus
                   //GetBracket(Deductions."Deduction Table",DirectorRec."Total Allowances1");

                   //adjusted by kugun to use taxable allawance
                   IF HRSetup."NHIF Code"=Deductions.Code THEN
                   GetBracket(Deductions."Deduction Table",DirectorRec."Total Allowances");



                   Amount:=-TableAmount;
                END;

                END;
                END;
                //**********END**************************************************************************
            end;
        }
        field(4; "Payroll Period"; Date)
        {
            ValidateTableRelation = false;
            TestTableRelation = false;
            NotBlank = false;

            trigger OnValidate()
            begin

                IF PayPeriod.GET("Payroll Period") THEN
                "Pay Period":=PayPeriod.Name;
            end;
        }
        field(5; Amount; Decimal)
        {

            trigger OnValidate()
            begin

                IF (Type=Type::Payment) THEN
                IF Payments.GET(Code) THEN
                IF Payments."Reduces Tax" THEN
                BEGIN
                //Amount:=-Amount;
                END;
                //Amount:=-Amount;

                IF (Type=Type::Payment) THEN
                 IF Amount<0 THEN
                 ERROR('Earning must not be negative');



                IF (Type=Type::Deduction) THEN BEGIN




                END;
                //END;
                 TESTFIELD(Closed,FALSE);

                 Amount:=PayrollRounding(Amount);
                IF "Manual Entry" THEN
                BEGIN
                IF DirectorRec.GET("Director No") THEN
                BEGIN
                DirectorRec.SETRANGE(DirectorRec."Pay Period Filter","Payroll Period");
                DirectorRec.CALCFIELDS(DirectorRec."Total Allowances",DirectorRec."Total Deductions");

                END;
                END;

                IF NOT "Manual Entry" THEN
                BEGIN
                IF DirectorRec.GET("Director No") THEN
                BEGIN
                DirectorRec.SETRANGE(DirectorRec."Pay Period Filter","Payroll Period");
                DirectorRec.CALCFIELDS(DirectorRec."Total Allowances",DirectorRec."Total Deductions");


                END;
                END;
            end;
        }
        field(6; Description; Text[80])
        {

            trigger OnValidate()
            begin
                TESTFIELD(Closed,FALSE);
            end;
        }
        field(7; Taxable; Boolean)
        {

            trigger OnValidate()
            begin
                TESTFIELD(Closed,FALSE);
            end;
        }
        field(8; "Tax Deductible"; Boolean)
        {

            trigger OnValidate()
            begin
                TESTFIELD(Closed,FALSE);
            end;
        }
        field(9; Frequency; Option)
        {
            OptionMembers = Recurring,"Non-recurring";
        }
        field(10; "Pay Period"; Text[30])
        {
        }
        field(11; "G/L Account"; Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(12; "Department Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Dimension Code" = const('DEPARTMENT'));
        }
        field(13; "Next Period Entry"; Boolean)
        {
        }
        field(14; "Posting Group Filter"; Code[20])
        {
            TableRelation = "Vendor Posting Group";

            trigger OnValidate()
            begin

                TESTFIELD(Closed,FALSE);
            end;
        }
        field(15; Closed; Boolean)
        {
            Editable = true;
        }
        field(16; "Tax Relief"; Boolean)
        {
        }
        field(17; "Non-Cash Benefit"; Boolean)
        {

            trigger OnValidate()
            begin
                TESTFIELD(Closed,FALSE);
            end;
        }
        field(18; "Opening Balance"; Decimal)
        {

            trigger OnValidate()
            begin

                TESTFIELD(Closed,FALSE);
            end;
        }
        field(19; "Payroll Group"; Code[20])
        {
            TableRelation = "Vendor Posting Group".Code;
        }
        field(20; Paye; Boolean)
        {
        }
        field(21; "Taxable amount"; Decimal)
        {
        }
        field(22; "Less Tax Exempt"; Decimal)
        {
        }
        field(23; "Monthly Personal Relief"; Decimal)
        {
        }
        field(24; "Manual Entry"; Boolean)
        {
        }
        field(25; "Pay Mode"; Code[20])
        {
            TableRelation = "Payroll Pay Mode";
        }
        field(26; "No of Days"; Integer)
        {
        }
        field(27; "Date of Meeting"; Date)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Director No", Type, Code, "Payroll Period", "Date of Meeting")
        {
            SumIndexFields = Amount;
            Clustered = true;
        }
    }

    var
        Payments: Record "Directors Earnings";
        Deductions: Record "Director Deductions";
        Paydeduct: Decimal;
        DirectorRec: Record Vendor;
        PayPeriod: Record "Payroll PeriodX";
        Loan: Record "Loans transactionsX";
        PayStartDate: Date;
        PayPeriodText: Text[30];
        TableAmount: Decimal;
        Basic: Decimal;
        ReducedBal: Decimal;
        InterestAmt: Decimal;
        HRSetup: Record "Human Resources Setup";
        Maxlimit: Decimal;
        Benefits: Record BracketsX;
        InterestDiff: Decimal;
        SalarySteps: Record "Assignment Matrix-X";
        LoanProductType: Record "Loan Product Type";
        LoanApp: Record "Loan Application";
        "reference no": Record "Assignment Matrix-X";
        Emp: Record Employee;
        EmpPostingGrp: Record "Employee Posting GroupX";
        AssignMatrix: Record "Assignment Matrix-X";

    procedure GetPayPeriod()
    begin
        PayPeriod.SETRANGE(PayPeriod."Close Pay",FALSE);
        IF PayPeriod.FIND('-') THEN
        PayStartDate:=PayPeriod."Starting Date";
        PayPeriodText:=PayPeriod.Name;
    end;

    procedure GetBracket(var TableCode: Code[10]; var BasicPay: Decimal)
    var
        BracketTable: Record BracketsX;
    begin
        BracketTable.SETRANGE(BracketTable."Table Code",TableCode);
        IF BracketTable.FIND('-') THEN
         BEGIN
          REPEAT
           IF ((BasicPay>=BracketTable."Lower Limit") AND (BasicPay<=BracketTable."Upper Limit")) THEN
            TableAmount:=BracketTable.Amount;
          UNTIL BracketTable.NEXT=0;
         END;
        //ELSE
        //MESSAGE('The Brackets have not been defined');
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

    procedure GetBracketNSSF1(var TableCode: Code[10]; var BasicPay: Decimal)
    var
        BracketTable: Record BracketsX;
    begin
        BracketTable.SETRANGE(BracketTable."Table Code",TableCode);
        IF BracketTable.FIND('-') THEN
         BEGIN
          REPEAT
           //IF ((BasicPay>=BracketTable."Lower Limit") AND (BasicPay<=BracketTable."Upper Limit")) THEN
            //TableAmount:=BasicPay*BracketTable.Percentage/100;
           IF (BasicPay>=BracketTable."Upper Limit") THEN
            TableAmount:=BracketTable."Upper Limit"*BracketTable.Percentage/100
           ELSE
            TableAmount:=BasicPay*BracketTable.Percentage/100;

          UNTIL BracketTable.NEXT=0;
         END;

        //MESSAGE('%1',TableAmount);

        //ELSE
        //MESSAGE('The Brackets have not been defined');
    end;

    procedure GetBracketNSSF2(var TableCode: Code[10]; var BasicPay: Decimal)
    var
        BracketTable: Record BracketsX;
    begin


        BracketTable.SETRANGE(BracketTable."Table Code",TableCode);
        IF BracketTable.FIND('-') THEN
         BEGIN
          REPEAT
           IF ((BasicPay>=BracketTable."Lower Limit") AND (BasicPay<BracketTable."Upper Limit")) THEN
            TableAmount:=(BasicPay-BracketTable."Lower Limit"+1)*BracketTable.Percentage/100;
           IF (BasicPay>=BracketTable."Upper Limit") THEN
            TableAmount:=(BracketTable."Upper Limit"-BracketTable."Lower Limit"+1)*BracketTable.Percentage/100;

          UNTIL BracketTable.NEXT=0;
         END;


        //ELSE
        //MESSAGE('The Brackets have not been defined');
    end;

    trigger OnInsert()
    begin
        TESTFIELD(Closed,FALSE);
    end;

    trigger OnModify()
    begin
        TESTFIELD(Closed,FALSE);
        //IF Paye THEN
        //ERROR('You cannot manually edit or change P.A.Y.E');
    end;

    trigger OnDelete()
    begin
        TESTFIELD(Closed,FALSE);
        //IF Paye THEN
        //ERROR('You cannot manually delete P.A.Y.E');
    end;

    trigger OnRename()
    begin
        TESTFIELD(Closed,FALSE);
    end;
}

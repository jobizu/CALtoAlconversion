codeunit 69000 Payroll1
{

    trigger OnRun()
    begin
    end;

    var
        AmountRemaining: Decimal;
        TaxableAmount: Decimal;
        TaxCode: Code[20];
        IncomeTax: Decimal;
        GrossTaxCharged: Decimal;
        relief: Decimal;
        PayPeriod: Record "Payroll PeriodX";
        BeginDate: Date;
        BasicSalary: Decimal;
        CompRec: Record "Human Resources Setup";
        HseLimit: Decimal;
        Emp: Record Employee;
        retirecontribution: Decimal;
        ExcessRetirement: Decimal;
        PAYE: Decimal;
        TaxablePay: Decimal;
        EmpRec: Record Employee;
        BfMpr: Decimal;
        CfMpr: Decimal;
        GrossPay: Decimal;
        TotalBenefits: Decimal;
        RetireCont: Decimal;
        TotalQuarters: Decimal;
        LowInterestBenefits: Decimal;
        Netpay: Decimal;
        Earnings: Record EarningsX;
        TerminalDues: Decimal;
        Earn: Record EarningsX;
        TaxTable: Record BracketsX;
        Ded: Record DeductionsX;
        i: Integer;
        Text000: Label 'Preview is not allowed.';
        Text001: Label 'Last Check No. must be filled in.';
        Text002: Label 'Filters on %1 and %2 are not allowed.';
        Text003: Label 'XXXXXXXXXXXXXXXX';
        Text004: Label 'must be entered.';
        Text005: Label 'The Bank Account and the General Journal Line must have the same currency.';
        Text006: Label 'Salesperson';
        Text007: Label 'Purchaser';
        Text008: Label 'Both Bank Accounts must have the same currency.';
        Text009: Label 'Our Contact';
        Text010: Label 'XXXXXXXXXX';
        Text011: Label 'XXXX';
        Text012: Label 'XX.XXXXXXXXXX.XXXX';
        Text013: Label '%1 already exists.';
        Text014: Label 'Check for %1 %2';
        Text015: Label 'Payment';
        Text016: Label 'In the Check report, One Check per Vendor and Document No.\';
        Text017: Label 'must not be activated when Applies-to ID is specified in the journal lines.';
        Text018: Label 'XXX';
        Text019: Label 'Total';
        Text020: Label 'The total amount of check %1 is %2. The amount must be positive.';
        Text021: Label 'VOID VOID VOID VOID VOID VOID VOID VOID VOID VOID VOID VOID VOID VOID VOID VOID';
        Text022: Label 'NON-NEGOTIABLE';
        Text023: Label 'Test print';
        Text024: Label 'XXXX.XX';
        Text025: Label 'XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX';
        Text026: Label 'ZERO';
        Text027: Label 'HUNDRED';
        Text028: Label 'AND';
        Text029: Label '%1 results in a written number that is too long.';
        Text030: Label ' is already applied to %1 %2 for customer %3.';
        Text031: Label ' is already applied to %1 %2 for vendor %3.';
        Text032: Label 'ONE';
        Text033: Label 'TWO';
        Text034: Label 'THREE';
        Text035: Label 'FOUR';
        Text036: Label 'FIVE';
        Text037: Label 'SIX';
        Text038: Label 'SEVEN';
        Text039: Label 'EIGHT';
        Text040: Label 'NINE';
        Text041: Label 'TEN';
        Text042: Label 'ELEVEN';
        Text043: Label 'TWELVE';
        Text044: Label 'THIRTEEN';
        Text045: Label 'FOURTEEN';
        Text046: Label 'FIFTEEN';
        Text047: Label 'SIXTEEN';
        Text048: Label 'SEVENTEEN';
        Text049: Label 'EIGHTEEN';
        Text050: Label 'NINETEEN';
        Text051: Label 'TWENTY';
        Text052: Label 'THIRTY';
        Text053: Label 'FORTY';
        Text054: Label 'FIFTY';
        Text055: Label 'SIXTY';
        Text056: Label 'SEVENTY';
        Text057: Label 'EIGHTY';
        Text058: Label 'NINETY';
        Text059: Label 'THOUSAND';
        Text060: Label 'MILLION';
        Text061: Label 'BILLION';
        Text062: Label 'G/L Account,Customer,Vendor,Bank Account';
        Text063: Label 'Net Amount %1';
        Text064: Label '%1 must not be %2 for %3 %4.';
        Text065: Label 'AND // text0028 removed the AND';
        OnesText: array[20] of Text[30];
        TensText: array[10] of Text[30];
        ExponentText: array[5] of Text[30];
        mine: Text[30];
        EmployerContrib: Decimal;

    procedure GetPayPeriod()
    begin
        PayPeriod.SETRANGE(PayPeriod."Close Pay",FALSE);
         IF PayPeriod.FIND('-') THEN
         BEGIN
          //PayPeriodtext:=PayPeriod.Name;
          BeginDate:=PayPeriod."Starting Date";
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

    procedure GetUserGroup(var UserIDs: Code[10]; var PGroup: Code[20])
    var
        UserSetup: Record "User Setup";
    begin
        IF UserSetup.GET(UserIDs) THEN BEGIN
        // PGroup:=UserSetup."Payroll Group";
         IF PGroup='' THEN
          ERROR('Dont have payroll permission');
        END;
    end;

    procedure FormatNoText(var NoText: array[2] of Text[80]; No: Decimal; CurrencyCode: Code[10])
    var
        PrintExponent: Boolean;
        Ones: Integer;
        Tens: Integer;
        Hundreds: Integer;
        Exponent: Integer;
        NoTextIndex: Integer;
    begin
        CLEAR(NoText);
        NoTextIndex := 1;
        NoText[1] := '****';

        IF No < 1 THEN
          AddToNoText(NoText,NoTextIndex,PrintExponent,Text026)
        ELSE BEGIN
          FOR Exponent := 4 DOWNTO 1 DO BEGIN
            PrintExponent := FALSE;
            Ones := No DIV POWER(1000,Exponent - 1);
            Hundreds := Ones DIV 100;
            Tens := (Ones MOD 100) DIV 10;
            Ones := Ones MOD 10;
            IF Hundreds > 0 THEN BEGIN
              AddToNoText(NoText,NoTextIndex,PrintExponent,OnesText[Hundreds]);
              AddToNoText(NoText,NoTextIndex,PrintExponent,Text027);
            END;
            IF Tens >= 2 THEN BEGIN
              AddToNoText(NoText,NoTextIndex,PrintExponent,TensText[Tens]);
              IF Ones > 0 THEN
                AddToNoText(NoText,NoTextIndex,PrintExponent,OnesText[Ones]);
            END ELSE
              IF (Tens * 10 + Ones) > 0 THEN
                AddToNoText(NoText,NoTextIndex,PrintExponent,OnesText[Tens * 10 + Ones]);
            IF PrintExponent AND (Exponent > 1) THEN
              AddToNoText(NoText,NoTextIndex,PrintExponent,ExponentText[Exponent]);
            No := No - (Hundreds * 100 + Tens * 10 + Ones) * POWER(1000,Exponent - 1);
          END;
        END;

        AddToNoText(NoText,NoTextIndex,PrintExponent,Text028);
        AddToNoText(NoText,NoTextIndex,PrintExponent,'');
        //FORMAT(No * 100) + '/100');

        IF CurrencyCode <> '' THEN
          AddToNoText(NoText,NoTextIndex,PrintExponent,CurrencyCode);
    end;

    local procedure AddToNoText(var NoText: array[2] of Text[80]; var NoTextIndex: Integer; var PrintExponent: Boolean; AddText: Text[30])
    begin
        PrintExponent := TRUE;

        WHILE STRLEN(NoText[NoTextIndex] + ' ' + AddText) > MAXSTRLEN(NoText[1]) DO BEGIN
          NoTextIndex := NoTextIndex + 1;
          IF NoTextIndex > ARRAYLEN(NoText) THEN
            ERROR(Text029,AddText);
        END;

        NoText[NoTextIndex] := DELCHR(NoText[NoTextIndex] + ' ' + AddText,'<');
    end;

    procedure InitTextVariable()
    begin
        OnesText[1] := Text032;
        OnesText[2] := Text033;
        OnesText[3] := Text034;
        OnesText[4] := Text035;
        OnesText[5] := Text036;
        OnesText[6] := Text037;
        OnesText[7] := Text038;
        OnesText[8] := Text039;
        OnesText[9] := Text040;
        OnesText[10] := Text041;
        OnesText[11] := Text042;
        OnesText[12] := Text043;
        OnesText[13] := Text044;
        OnesText[14] := Text045;
        OnesText[15] := Text046;
        OnesText[16] := Text047;
        OnesText[17] := Text048;
        OnesText[18] := Text049;
        OnesText[19] := Text050;

        TensText[1] := '';
        TensText[2] := Text051;
        TensText[3] := Text052;
        TensText[4] := Text053;
        TensText[5] := Text054;
        TensText[6] := Text055;
        TensText[7] := Text056;
        TensText[8] := Text057;
        TensText[9] := Text058;

        ExponentText[1] := '';
        ExponentText[2] := Text059;
        ExponentText[3] := Text060;
        ExponentText[4] := Text061;
    end;

    procedure GetTaxBracket(var TaxableAmount: Decimal) GetTaxBracket: Decimal
    var
        TaxTable: Record BracketsX;
        TotalTax: Decimal;
        Tax: Decimal;
        EndTax: Boolean;
    begin
         CompRec.GET;
         TaxCode:=CompRec."Tax Table";
         //MESSAGE('%1',TaxCode);

         AmountRemaining:=TaxableAmount;
        // AmountRemaining:=ROUND(AmountRemaining,0.01);
         EndTax:=FALSE;
         TaxTable.RESET;
         TaxTable.SETRANGE("Table Code",TaxCode);


         IF TaxTable.FIND('-') THEN
         BEGIN
           REPEAT


            IF AmountRemaining<=0 THEN
               EndTax:=TRUE


            ELSE
             BEGIN

             // IF ROUND((TaxableAmount),1)>=TaxTable."Upper Limit" THEN
              IF TaxableAmount>=TaxTable."Upper Limit" THEN
              BEGIN

              Tax:=(TaxTable."Taxable Amount"*TaxTable.Percentage/100);
             //  MESSAGE('%1',Tax);
               //Tax:=ROUND((TaxTable."Taxable Amount"*TaxTable.Percentage/100),1);
             // MESSAGE('Percent %1 %2',TaxTable.Percentage,Tax);
              TotalTax:=TotalTax+Tax;
              //
              END
             ELSE
              BEGIN
              //Deducted 1 here and got the xact figures just chek incase this may have issues
              //Only the amount in the last Tax band had issues.
               AmountRemaining:=AmountRemaining-TaxTable."Lower Limit";
              // MESSAGE('last bracket =%1 and Tax amt=%2',AmountRemaining,Tax);
               Tax:=AmountRemaining*(TaxTable.Percentage/100);
             // MESSAGE('%1',Tax);
               //Tax:=AmountRemaining*TaxTable.Percentage/100;
               //MESSAGE('last bracket =%1 and Tax amt=%2',AmountRemaining,Tax);
               EndTax:=TRUE;
               TotalTax:=TotalTax+Tax;
              END;
             END;
           UNTIL (TaxTable.NEXT=0) OR EndTax=TRUE;
         END;
         TotalTax:=TotalTax;
        // MESSAGE('%1',TotalTax);
         TotalTax:=PayrollRounding(TotalTax);
         IncomeTax:=-TotalTax;

         //GetTaxBracket:=ROUND(TotalTax,1,'<');
         GetTaxBracket:=TotalTax;
    end;

    procedure CalculateTaxableAmount(var EmployeeNo: Code[20]; var DateSpecified: Date; var FinalTax: Decimal; var TaxableAmountNew: Decimal; var RetirementCont: Decimal)
    var
        Assignmatrix: Record "Assignment Matrix-X";
        EmpRec: Record Employee;
        EarnRec: Record EarningsX;
        InsuranceRelief: Decimal;
        PersonalRelief: Decimal;
        HRSetup: Record "Human Resources Setup";
    begin
          CfMpr:=0;
          FinalTax:=0;
          i:=0;
          TaxableAmount:=0;
          RetirementCont:=0;
          InsuranceRelief:=0;
          PersonalRelief:=0;
          EmployerContrib:=0;
         //Get payroll period
         GetPayPeriod;
         IF DateSpecified=0D THEN
         ERROR('Pay period must be specified for this report');

         // Taxable Amount
         EmpRec.RESET;
         EmpRec.SETRANGE(EmpRec."No.",EmployeeNo);
         EmpRec.SETRANGE("Pay Period Filter", DateSpecified);
         IF EmpRec.FIND('-') THEN BEGIN
          IF EmpRec."Pays tax?"=TRUE THEN BEGIN

           EmpRec.CALCFIELDS(EmpRec."Taxable Allowance","Tax Deductible Amount","Relief Amount");
           TaxableAmount:=EmpRec."Taxable Allowance"+EmpRec."Relief Amount";
          // mine:=EmpRec."Taxable Allowance";
          //MESSAGE('Show %1',TaxableAmount);


        //add employer potion to be taxed

          Ded.RESET;
          Ded.SETRANGE(Ded."Tax deductible",TRUE);
         // Ded.SETRANGE(Ded.Statutory,FALSE);
          Ded.SETRANGE(Ded."Pension Scheme",TRUE);
          Ded.SETRANGE(Ded."Pay Period Filter",DateSpecified);
          Ded.SETRANGE(Ded."Employee Filter",EmployeeNo);
          IF Ded.FIND('-') THEN BEGIN
          REPEAT
          Ded.CALCFIELDS("Total Amount Employer");
          EmployerContrib:=EmployerContrib+Ded."Total Amount Employer";
          UNTIL Ded.NEXT=0;
          END;
        TaxableAmount:=TaxableAmount+EmployerContrib;




        //end---add employer potion to be taxed


          Ded.RESET;
          Ded.SETRANGE(Ded."Tax deductible",TRUE);
          IF Ded.FIND('-') THEN BEGIN
           REPEAT

               Assignmatrix.RESET;
               Assignmatrix.SETRANGE(Assignmatrix."Payroll Period",DateSpecified);
               Assignmatrix.SETRANGE(Type,Assignmatrix.Type::Deduction);
               Assignmatrix.SETRANGE(Assignmatrix.Code,Ded.Code);
               Assignmatrix.SETRANGE(Assignmatrix."Employee No",EmployeeNo);
               IF Assignmatrix.FIND('-') THEN
               IF Ded."Pension Limit Amount">0 THEN BEGIN


        /*
                IF ABS(Assignmatrix.Amount)>Ded."Pension Limit Amount" THEN
                 RetirementCont:=ABS(RetirementCont)+Ded."Pension Limit Amount"
                ELSE
                 RetirementCont:=ABS(RetirementCont)+ABS(Assignmatrix.Amount);
        */


                IF (ABS(Assignmatrix.Amount)+Assignmatrix."Employer Amount")>Ded."Pension Limit Amount" THEN
                 RetirementCont:=ABS(RetirementCont)+Ded."Pension Limit Amount"
                ELSE
                 RetirementCont:=ABS(RetirementCont)+ABS(Assignmatrix.Amount)+Assignmatrix."Employer Amount";


               END ELSE
                RetirementCont:=ABS(RetirementCont)+ABS(Assignmatrix.Amount)+Assignmatrix."Employer Amount";
                // RetirementCont:=ABS(RetirementCont)+ABS(Assignmatrix.Amount);

               //MESSAGE('Show %1',RetirementCont);
          UNTIL Ded.NEXT=0;
          END;

             HRSetup.GET;
             IF RetirementCont>HRSetup."Pension Limit Amount" THEN
             RetirementCont:=HRSetup."Pension Limit Amount";

             TaxableAmount:=TaxableAmount-RetirementCont;
           // end Taxable Amount
           // added to cater for Owner occupier Specific

           IF EmpRec."Home Ownership Status"=EmpRec."Home Ownership Status"::"Owner Occupier"
            THEN BEGIN
             // Get owner Occuper From Earning Table
             EarnRec.RESET;
             EarnRec.SETCURRENTKEY(EarnRec."Earning Type");
             EarnRec.SETRANGE(EarnRec."Earning Type",EarnRec."Earning Type"::"Owner Occupier");
             IF EarnRec.FIND('-') THEN BEGIN
              REPEAT
               Assignmatrix.RESET;
               Assignmatrix.SETRANGE(Assignmatrix."Payroll Period",DateSpecified);
               Assignmatrix.SETRANGE(Type,Assignmatrix.Type::Payment);
               Assignmatrix.SETRANGE(Assignmatrix.Code,EarnRec.Code);
               Assignmatrix.SETRANGE(Assignmatrix."Employee No",EmployeeNo);
               IF Assignmatrix.FIND('-') THEN
                TaxableAmount:=TaxableAmount-Assignmatrix.Amount;
              UNTIL EarnRec.NEXT=0;
             END;
           END;
           // End ofOwner occupier Specific

        // Low Interest Benefits
             EarnRec.RESET;
             EarnRec.SETCURRENTKEY(EarnRec."Earning Type");
             EarnRec.SETRANGE(EarnRec."Earning Type",EarnRec."Earning Type"::"Low Interest");
             IF EarnRec.FIND('-') THEN BEGIN
              REPEAT
               Assignmatrix.RESET;
               Assignmatrix.SETRANGE(Assignmatrix."Payroll Period",DateSpecified);
               Assignmatrix.SETRANGE(Type,Assignmatrix.Type::Payment);
               Assignmatrix.SETRANGE(Assignmatrix.Code,EarnRec.Code);
               Assignmatrix.SETRANGE(Assignmatrix."Employee No",EmployeeNo);
               IF Assignmatrix.FIND('-') THEN
                TaxableAmount:=TaxableAmount+Assignmatrix.Amount;
              UNTIL EarnRec.NEXT=0;
             END;

         //End of Low Interest benefits

        //round
        // TaxableAmount:=ROUND(TaxableAmount,0.01,'<');


         TaxableAmountNew:= TaxableAmount;

         // Get PAYE
        //MESSAGE('Taxable income=%1',TaxableAmount);
         FinalTax:=GetTaxBracket(TaxableAmount);
        //MESSAGE('tax=%1',FinalTax);

        // Get Reliefs
        InsuranceRelief:=0;
        // Calculate insurance relief;
             EarnRec.RESET;
             EarnRec.SETCURRENTKEY(EarnRec."Earning Type");
             EarnRec.SETRANGE(EarnRec."Earning Type",EarnRec."Earning Type"::"Insurance Relief");
             IF EarnRec.FIND('-') THEN BEGIN
              REPEAT
               Assignmatrix.RESET;
               Assignmatrix.SETRANGE(Assignmatrix."Payroll Period",DateSpecified);
               Assignmatrix.SETRANGE(Type,Assignmatrix.Type::Payment);
               Assignmatrix.SETRANGE(Assignmatrix.Code,EarnRec.Code);
               Assignmatrix.SETRANGE(Assignmatrix."Employee No",EmployeeNo);
               IF Assignmatrix.FIND('-') THEN
                InsuranceRelief:=InsuranceRelief+Assignmatrix.Amount;
              UNTIL EarnRec.NEXT=0;
             END;


        // Personal Relief
             PersonalRelief:=0;
             EarnRec.RESET;
             EarnRec.SETCURRENTKEY(EarnRec."Earning Type");
             EarnRec.SETRANGE(EarnRec."Earning Type",EarnRec."Earning Type"::"Tax Relief");
             IF EarnRec.FIND('-') THEN BEGIN
              REPEAT
               Assignmatrix.RESET;
               Assignmatrix.SETRANGE(Assignmatrix."Payroll Period",DateSpecified);
               Assignmatrix.SETRANGE(Type,Assignmatrix.Type::Payment);
               Assignmatrix.SETRANGE(Assignmatrix.Code,EarnRec.Code);
               Assignmatrix.SETRANGE(Assignmatrix."Employee No",EmployeeNo);
               IF Assignmatrix.FIND('-') THEN
                PersonalRelief:=PersonalRelief+Assignmatrix.Amount;
              UNTIL EarnRec.NEXT=0;
             END;


         FinalTax:=FinalTax-(PersonalRelief+InsuranceRelief);

        //Kugun--add tax releif carry foward.

        //MESSAGE('%1', FinalTax);

        //END Kugun--add tax releif carry foward

        IF FinalTax<0 THEN BEGIN


        //carry foward relief
             EarnRec.RESET;
             EarnRec.SETCURRENTKEY(EarnRec."Earning Type");
             EarnRec.SETRANGE(EarnRec."Earning Type",EarnRec."Earning Type"::"Tax Relief");
             IF EarnRec.FIND('-') THEN BEGIN
              REPEAT
               Assignmatrix.RESET;
               Assignmatrix.SETRANGE(Assignmatrix."Payroll Period",DateSpecified);
               Assignmatrix.SETRANGE(Type,Assignmatrix.Type::Payment);
               Assignmatrix.SETRANGE(Assignmatrix.Code,EarnRec.Code);
               Assignmatrix.SETRANGE(Assignmatrix."Employee No",EmployeeNo);
               IF Assignmatrix.FIND('-') THEN
                //PersonalRelief:=PersonalRelief+Assignmatrix.Amount;
                 Assignmatrix."Closing Balance":=ABS(FinalTax);
                 Assignmatrix.MODIFY;

              UNTIL EarnRec.NEXT=0;
             END;

        //Make final tax zero.
        FinalTax:=0;

        END;

        END ELSE
         FinalTax:=0;

        END;
        // MESSAGE('Runs this code');
    end;
}

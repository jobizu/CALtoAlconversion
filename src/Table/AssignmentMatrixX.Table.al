table 69009 "Assignment Matrix-X"
{
    DataCaptionFields = "Employee No", Description;
    LookupPageId = Payments_Deductions;
    DrillDownPageId = Payments_Deductions;

    fields
    {
        field(1; "Employee No"; Code[30])
        {
            TableRelation = Employee;
            NotBlank = true;

            trigger OnValidate()
            begin
                IF Empl.GET("Employee No") THEN

                  BEGIN
                     Empl.CALCFIELDS(Branch,Paypoint,"Staffing Group",Department);

                     "Posting Group Filter":=Empl."Posting Group";
                     "Profit Centre":=Empl."Global Dimension 2 Code";
                     Branch:=Empl.Branch;
                     "Department Code":=Empl.Department;
                     "Pay Point":=Empl.Paypoint;
                     "Staffing Group":=Empl."Staffing Group";
                     //"Salary Grade":=Empl."Salary Scheme Category";
                     //"Salary Pointer":=Empl.Present;
                     "Basic Pay":=Empl."Basic Pay";
                   IF Empl."Posting Group"='' THEN
                      ERROR('Assign  %1  %2 a posting group before assigning any earning or deduction',Empl."First Name",Empl."Last Name");
                      "Pay Mode":=Empl."Payroll Pay Mode";

                    // IF Empl.Status<>Empl.Status::Active THEN
                     // ERROR('Can only assign Earnings and deductions to Active Employees Please confirm if '+ //
                     // '%1 %2 is an Active Employee',Empl."First Name",Empl."Last Name");
                 END;
            end;
        }
        field(2; Type; Option)
        {
            OptionMembers = Payment,Deduction,"Saving Scheme",Loan;
            NotBlank = false;
        }
        field(3; Code; Code[20])
        {
            TableRelation = if (Type = const(Payment)) EarningsX else if (Type = const(Deduction)) DeductionsX else if (Type = const(Loan)) "Loan Application"."Loan No" where("Employee No" = field("Employee No"));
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
                         "Time Sheet":=Payments."Time Sheet";
                         Description:=Payments.Description;
                         IF Payments."Earning Type"=Payments."Earning Type"::"Tax Relief" THEN
                         "Tax Relief":=TRUE;

                         "Non-Cash Benefit":=Payments."Non-Cash Benefit";
                         Quarters:=Payments.Quarters;
                         //Paydeduct:=Payments."End Date";
                         Taxable:=Payments.Taxable;
                        "Tax Deductible":=Payments."Reduces Tax";
                         IF Payments."Pay Type"=Payments."Pay Type"::Recurring THEN
                        "Next Period Entry":=TRUE;

                        IF Payments."Fluctuation Type"=Payments."Fluctuation Type"::"Non-Fluctuating" THEN
                        "Non-Fluctuating":=TRUE;
                        "Basic Salary Code":=Payments."Basic Salary Code";
                        "Basic Pay Arrears":=Payments."Basic Pay Arrears";
                        "Negative Earning":=Payments."Negative Earning";
                         IF Payments."Earning Type"=Payments."Earning Type"::"Normal Earning" THEN
                          "Normal Earnings":=TRUE
                         ELSE
                          "Normal Earnings":=FALSE;

                          IF Payments."Calculation Method"=Payments."Calculation Method"::"Flat amount" THEN
                         Amount:=Payments."Flat Amount";

                         IF Payments."Calculation Method"=Payments."Calculation Method"::"% of Basic pay" THEN BEGIN
                         IF Empl.GET("Employee No") THEN BEGIN
                         Empl.SETRANGE(Empl."Pay Period Filter","Payroll Period");
                         Empl.CALCFIELDS(Basic,Empl."Basic Arrears");
                         //Amount:=Payments.Percentage/100* (Empl.Basic-Empl."Basic Arrears");

                         Amount:=(Payments.Percentage/100* (Empl.Basic-Empl."Basic Arrears"))-Payments."Deduct From Pension";
                         "Employer Amount":=(Payments."Percentage Employer"/100* (Empl.Basic-Empl."Basic Arrears"))-Payments."Deduct From Pension";
                          IF Payments."Maximum Limit" < Amount THEN
                            BEGIN
                              Amount:=Payments."Maximum Limit";
                            END;

                         Amount:=PayrollRounding(Amount);//round

                          IF Payments."Negative Earning"=TRUE THEN
                          Amount:=Amount*-1;

                          /*//added 08/08/19 for excess pension
                          IF Payments."Calculate Excess Pension" = TRUE THEN
                          BEGIN
                            AssignMatrix.INIT;
                            AssignMatrix.Code := HRSetup."Excess Pension Code";
                            AssignMatrix.VALIDATE( AssignMatrix.Code);
                            AssignMatrix."Employee No" := Empl."No.";
                            AssignMatrix.VALIDATE( AssignMatrix."Employee No");
                            AssignMatrix.Amount := (((Payments.Percentage/100* (Empl.Basic-Empl."Basic Arrears"))-Payments."Deduct From Pension")+
                            ((Payments."Percentage Employer"/100* (Empl.Basic-Empl."Basic Arrears"))-Payments."Deduct From Pension")) - HRSetup."Pension Limit Amount";
                            //MESSAGE('%1 pensin%2',AssignMatrix.Amount,HRSetup."Pension Limit Amount");
                            IF  (AssignMatrix.Amount + HRSetup."Pension Limit Amount") > HRSetup."Pension Limit Amount" THEN
                            BEGIN

                              AssignMatrix.INSERT(TRUE);
                            END;
                          END; */

                         END;
                         END;

                         IF Payments."Calculation Method"=Payments."Calculation Method"::"% of Basic after tax" THEN BEGIN
                         IF Empl.GET("Employee No") THEN BEGIN
                         HRSetup.GET;
                         IF HRSetup."Company overtime hours"<>0 THEN
                         Amount:=("No. of Units"* Empl."Hourly Rate" *Payments."Overtime Factor");//HRSetup."Company overtime hours";
                         Amount:=PayrollRounding(Amount);//round
                         END;
                         END;

                         IF Payments."Calculation Method"=Payments."Calculation Method"::"Based on Hourly Rate" THEN BEGIN
                           IF Empl.GET("Employee No") THEN BEGIN
                            Amount:="No. of Units"* Empl."Daily Rate";//*Payments."Overtime Factor";
                            IF Payments."Overtime Factor"<>0 THEN
                            Amount:="No. of Units"* Empl."Daily Rate"*Payments."Overtime Factor";

                            Amount:=PayrollRounding(Amount);//round
                           END;
                   END;

                //kugun
                //insurance relief

                   IF Payments."Calculation Method"=Payments."Calculation Method"::"% of Insurance Amount" THEN BEGIN
                   IF Empl.GET("Employee No") THEN
                   BEGIN
                   Empl.SETRANGE(Empl."Pay Period Filter","Payroll Period");
                   Empl.CALCFIELDS(Empl.Insurance);
                   //MESSAGE('%1',Empl.Insurance);

                   Amount:=ABS((Payments.Percentage/100)* (Empl.Insurance));

                    IF Payments."Maximum Limit"< Amount THEN
                    Amount:=Payments."Maximum Limit";

                  // MESSAGE('%1',Amount);
                   Amount:=PayrollRounding(Amount);//round
                  // MESSAGE('%1',Amount);
                   END;
                   END;


                //end


                   IF Payments."Calculation Method"=Payments."Calculation Method"::"% of Gross pay" THEN BEGIN
                   IF Empl.GET("Employee No") THEN
                   BEGIN
                   Empl.SETRANGE(Empl."Pay Period Filter","Payroll Period");
                   Empl.CALCFIELDS(Basic,Empl."Total Allowances1");
                   Amount:=((Payments.Percentage/100)* (Empl.Basic+Empl."Total Allowances1"));
                   Amount:=PayrollRounding(Amount);//round
                   END;
                   END;
                   IF Payments."Calculation Method"=Payments."Calculation Method"::"% of Taxable income" THEN
                     BEGIN
                       IF Empl.GET("Employee No") THEN
                     BEGIN
                       Empl.SETRANGE("Pay Period Filter",PayStartDate);
                       Empl.CALCFIELDS(Empl."Taxable Allowance");
                       Amount:=((Payments.Percentage/100)* (Empl."Basic Pay"+Empl."Taxable Allowance"));
                       Amount:=PayrollRounding(Amount);//round
                     //IF "Value of Quarters">Amount THEN
                     // Amount:="Value of Quarters";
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
                       Retirement:=Deductions."Pension Scheme";
                      Shares:=Deductions.Shares;
                      Paye:=Deductions."PAYE Code";
                      "Insurance Code":=Deductions."Insurance Code";
                      "Main Deduction Code":=Deductions."Main Deduction Code";
                      "Company Advance":=Deductions."Company Advance";
                      "Advance Interest":=Deductions."Advance Interest";






                   IF Deductions.Type=Deductions.Type::Recurring THEN
                   "Next Period Entry":=TRUE;
                   IF Deductions."Calculation Method"=Deductions."Calculation Method"::"Flat Amount" THEN
                    BEGIN
                      IF Deductions."Flat Amount"<>0 THEN
                      Amount:=Deductions."Flat Amount";
                      IF Deductions."Flat Amount Employer"<>0 THEN
                      "Employer Amount":=Deductions."Flat Amount Employer";
                    END;
                   IF Deductions."Calculation Method"=Deductions."Calculation Method"::"% of Basic Pay" THEN BEGIN
                   IF Empl.GET("Employee No") THEN BEGIN
                   Empl.SETRANGE(Empl."Pay Period Filter","Payroll Period");
                   Empl.CALCFIELDS(Empl.Basic,"Retirement Contribution","SSF Employer to Date");
                     Amount:=Deductions.Percentage/100 *Empl.Basic;
                     Amount:=PayrollRounding(Amount);//round
                      "Employer Amount":=Deductions."Percentage Employer"/100*Empl.Basic;
                     "Employer Amount":=PayrollRounding("Employer Amount");//round
                     "Gratuity Amount":=PayrollRounding("Gratuity Amount");

                    //added 08/08/19 for excess pension
                          IF Deductions."Calculate Excess Pension" = TRUE THEN
                          BEGIN
                            AssignMatrix.INIT;
                            AssignMatrix.Code := HRSetup."Excess Pension Code";
                            AssignMatrix.VALIDATE( AssignMatrix.Code);
                            AssignMatrix."Employee No" := Empl."No.";
                            AssignMatrix.VALIDATE( AssignMatrix."Employee No");
                //CCC
                    AssignMatrix2.RESET;
                   AssignMatrix2.SETRANGE(AssignMatrix2.Type,AssignMatrix2.Type::Deduction);
                  AssignMatrix2.SETRANGE(AssignMatrix2."Employee No",Empl."No.");
                  AssignMatrix2.SETRANGE(AssignMatrix2."Payroll Period",PayStartDate);
                  AssignMatrix2.SETRANGE(AssignMatrix2.Code,'D87','D88');
                IF AssignMatrix2.FINDSET THEN BEGIN
                REPEAT
                 NSSFAmount:= NSSFAmount + ABS(AssignMatrix2.Amount)+ AssignMatrix2."Employer Amount" ;
                UNTIL AssignMatrix2.NEXT=0;
                END;
                            AssignMatrix.Amount := (((Deductions.Percentage/100* (Empl.Basic-Empl."Basic Arrears"))-Deductions."Deduct From Pension")+ NSSFAmount +
                            ((Deductions."Percentage Employer"/100* (Empl.Basic-Empl."Basic Arrears"))-Deductions."Deduct From Pension")) - HRSetup."Pension Limit Amount";
                            //CC
                            NSSFAmount:=0;

                      //    MESSAGE(' NSSFAmount %1',NSSFAmount);
                            IF  (AssignMatrix.Amount + HRSetup."Pension Limit Amount" +NSSFAmount ) > HRSetup."Pension Limit Amount" THEN
                            BEGIN
                              IF NOT AssignMatrix.INSERT(TRUE) THEN
                                AssignMatrix.MODIFY;
                            END;
                          END;

                     //pension amount may exceed the maximum limit but the additional amount is tax
                     //MESSAGE('%1',Empl.Basic);
                     /*
                     IF Deductions."Maximum Amount"<> 0 THEN BEGIN
                     IF ABS(Amount) > Deductions."Maximum Amount" THEN
                      Amount:=Deductions."Maximum Amount";
                      "Employer Amount":=Deductions."Percentage Employer"/100*Empl.Basic;
                      //Employer amount should not have maximum pension deduction
                      {
                        IF "Employer Amount">Deductions."Maximum Amount" THEN
                   "Employer Amount":=Deductions."Maximum Amount";
                      }
                      */
                      //end of Employer pension
                   "Employer Amount":=PayrollRounding("Employer Amount");//round
                   // Added by Lob

                   END;
                   END;
                   //End of addition

                // Addition +++Muraya+++++% of Gross
                    IF Deductions."Calculation Method"=Deductions."Calculation Method"::"% of Gross Pay" THEN BEGIN
                      IF Empl.GET("Employee No") THEN
                        BEGIN
                         Empl.SETRANGE(Empl."Pay Period Filter",PayStartDate);
                         Empl.CALCFIELDS(Basic,Empl."Total Allowance(AHL)");
                         Amount:=((Deductions.Percentage/100)* Empl."Total Allowance(AHL)");
                          Amount:=PayrollRounding(Amount);//round
                          "Employer Amount":=Deductions."Percentage Employer"/100*(Empl."Total Allowance(AHL)");
                          "Employer Amount":=PayrollRounding("Employer Amount");//round
                         END;
                     END;
                   //END Muraya
                   // Addition of Gross
                    IF Deductions."Calculation Method"=Deductions."Calculation Method"::"% of Gross Pay" THEN BEGIN
                    IF Deductions.Code = 'D86' THEN BEGIN
                      IF Empl.GET("Employee No") THEN
                        BEGIN
                         Empl.SETRANGE(Empl."Pay Period Filter",PayStartDate);
                         Empl.CALCFIELDS(Basic,Empl."Total Allowance(SHIF)");
                         Amount:=((Deductions.Percentage/100)* Empl."Total Allowance(SHIF)");
                          Amount:=PayrollRounding(Amount);//round
                          "Employer Amount":=Deductions."Percentage Employer"/100*(Empl."Total Allowance(SHIF)");
                          "Employer Amount":=PayrollRounding("Employer Amount");//round
                         END;
                         END;
                     END;
                   //END



                   IF Deductions.CoinageRounding=TRUE THEN
                     BEGIN
                  //     HRSetup.GET();
                  //     Maxlimit:=HRSetup."Pension Limit Amount";
                       Retirement:=Deductions.CoinageRounding;
                       IF Deductions."Calculation Method"=Deductions."Calculation Method"::"% of Basic Pay" THEN
                        "Employer Amount":=Deductions.Percentage/100*Empl."Basic Pay"
                       ELSE
                        "Employer Amount":=Deductions."Flat Amount";
                        "Employer Amount":=PayrollRounding("Employer Amount");//round
                     END;

                 //end of uganda requirement addition

                 //  IF "Employer Amount" > Deductions."Maximum Amount" THEN
                 //     "Employer Amount":=Deductions."Maximum Amount";
                   Amount:=PayrollRounding(Amount);//round
                   "Employer Amount":=PayrollRounding("Employer Amount");//round
                   END;

                   //added for Uganda requirements
                   // added by Lob vega
                   IF Deductions."Calculation Method"=Deductions."Calculation Method"::"Based on Table" THEN BEGIN
                   IF Empl.GET("Employee No") THEN
                   BEGIN
                   Empl.CALCFIELDS(Empl."Total Allowances1");
                   Amount:=((Deductions.Percentage/100)* (Empl."Basic Pay"+Empl."Total Allowances1"));
                   "Employer Amount":=((Deductions.Percentage/100)*(Empl."Basic Pay"+Empl."Total Allowances1"));
                    Amount:=PayrollRounding(Amount);
                   "Employer Amount":=PayrollRounding("Employer Amount");
                   END;
                   END;
                     // added by Lob Larry
                   /*IF Deductions."Calculation Method"=Deductions."Calculation Method"::"% of Basic Pay" THEN BEGIN
                     IF Empl.GET("Employee No") THEN BEGIN
                       Empl.CALCFIELDS(Empl."Total Allowances1",Empl.Basic);
                       Amount:=((Deductions.Percentage/100)* Empl.Basic);
                       "Employer Amount":=((Deductions.Percentage/100)*Empl.Basic);
                        Amount:=PayrollRounding(Amount);
                       "Employer Amount":=PayrollRounding("Employer Amount");
                     END;
                   END;*/
                   //added for BM requirements
                   IF Deductions."Calculation Method"=Deductions."Calculation Method"::"% of Basic Pay+Hse Allowance" THEN BEGIN
                   IF Empl.GET("Employee No") THEN
                   BEGIN
                   //SalarySteps.GET(Empl."Salary Steps",SalarySteps.Level::"Level 1",Empl."Salary Scheme Category");
                   //Amount:=((Deductions.Percentage/100)* (Empl."Basic Pay"+SalarySteps."House allowance"));
                   //"Employer Amount":=((Deductions.Percentage/100)*(Empl."Working Days Per Year"+SalarySteps."House allowance"));
                    Amount:=PayrollRounding(Amount);
                   "Employer Amount":=PayrollRounding("Employer Amount");
                   END;
                   END;
                   //

                ///remove nega
                   IF Type=Type::Deduction THEN
                      Amount:=-Amount;

                   //*******New Addition*******************
                  IF Deductions."Calculation Method"=Deductions."Calculation Method"::"Based on Table" THEN BEGIN
                   GetPayPeriod;
                   Empl.RESET;
                   Empl.SETRANGE(Empl."No.","Employee No");
                   Empl.SETRANGE(Empl."Pay Period Filter",PayStartDate);
                   Empl.CALCFIELDS(Empl."Total Allowances1",Empl.Basic,"Non-Fluctuating Allowance",Empl."Taxable Allowance");
                   // used gross pay new requirement for NHIF changed by Linus
                   //GetBracket(Deductions."Deduction Table",Empl."Total Allowances1");

                   //adjusted by kugun to use taxable allawance
                   IF HRSetup."NHIF Code"=Deductions.Code THEN
                   GetBracket(Deductions."Deduction Table",Empl."Total Allowances1");

                   //NSSF Tier I
                   IF HRSetup."NSSF Tier I Code"= Deductions.Code THEN
                   GetBracketNSSF1(Deductions."Deduction Table",Empl."Taxable Allowance");

                   //NSSF Tier II
                   IF HRSetup."NSSF Tier II Code"=Deductions.Code THEN
                   GetBracketNSSF2(Deductions."Deduction Table",Empl."Taxable Allowance");

                  // END;

                   Amount:=-TableAmount;

                //nssf emp
                   IF Deductions."Pension Scheme" THEN
                   "Employer Amount":=TableAmount
                   ELSE
                   "Employer Amount":=0;

                   END;


                  //*******Upto here

                   //END;
                   END;
                   /*
                 //*********Special Deductions.....Loans,Staff welfare,Union Dues etc....Keep track*****
                  IF (Type=Type::Deduction) THEN BEGIN
                   IF Deductions.GET(Code) THEN
                   BEGIN
                   IF Deductions.Loan=TRUE THEN BEGIN
                   IF Loan.GET(Rec.Code,Rec."Employee No") THEN BEGIN
                        Description:=Deductions.Description;
                        "G/L Account":=Deductions."G/L Account";
                       "Tax Deductible":=Deductions."Tax deductible";
                       "Effective Start Date":=Loan."Repayment Begin Date";
                       "Effective End Date":=Loan."Repayment End Date";
                        {****New addition to take care of compound interest***}
                        Loan.CALCFIELDS(Loan."Cumm. Period Repayments1");
                        ReducedBal:=Loan."Loan Amount"-Loan."Cumm. Period Repayments1";
                        InterestAmt:=Loan."Interest Rate"/(100);
                        InterestAmt:=-ReducedBal*InterestAmt;
                        Amount:=-Loan."Period Repayments"+InterestAmt;
                        "Interest Amount":=InterestAmt;
                        "Period Repayment":=Loan."Period Repayments";
                        {****ENDS HERE*****}
                        "Initial Amount":=Loan."Loan Amount";
                        "Outstanding Amount":=Loan."Loan Amount"+Loan."Amount Paid"+Rec.Amount;
                        "Loan Repay":=TRUE;
                        InterestDiff:=((Loan."External Interest Rate"-Loan."Interest Rate")/(12*100));
                     //**LOW INTEREST RATE CALCULATION
                        IF Deductions."Loan Type"=Deductions."Loan Type"::"Low Interest Benefit" THEN
                        BEGIN
                        Benefits.RESET;
                        //Benefits.SETRANGE(Benefits."Low Interest Benefit",TRUE);
                        IF Benefits.FIND('-') THEN
                                   CreateLIBenefit("Employee No",Benefits."Tax Band",ReducedBal)
                         ELSE
                         ERROR('Low Interest Rate Benefit has not been defined in the Earnings Setup please');
                      END;

                      END
                    ELSE
                    ERROR('EMPLOYEE %1  HAS NOT TAKEN THIS TYPE OF LOAN -Loan Code-- %2',"Employee No",Deductions.Code );


                   END;

                   VALIDATE(Amount);
                   END;

                   END;
                  */

                  // Added for Loan deductions

                  IF (Type=Type::Loan) THEN BEGIN
                     LoanApp.RESET;
                     LoanApp.SETRANGE(LoanApp."Loan No",Code);
                     LoanApp.SETRANGE(LoanApp."Employee No","Employee No");
                     IF LoanApp.FIND('-') THEN BEGIN
                      IF LoanProductType.GET(LoanApp."Loan Product Type") THEN
                       Description:=LoanProductType.Description;
                        Amount:=-LoanApp.Repayment;
                        VALIDATE(Amount);
                     END;

                  END;











                //**********END**************************************************************************
            end;
        }
        field(5; "Effective Start Date"; Date)
        {
        }
        field(6; "Effective End Date"; Date)
        {
        }
        field(7; "Payroll Period"; Date)
        {
            TableRelation = "Payroll PeriodX"."Starting Date";
            ValidateTableRelation = true;
            TestTableRelation = true;
            NotBlank = false;

            trigger OnValidate()
            begin

                IF PayPeriod.GET("Payroll Period") THEN
                "Pay Period":=PayPeriod.Name;
            end;
        }
        field(8; Amount; Decimal)
        {
            DecimalPlaces = 0 : 4;

            trigger OnValidate()
            begin

                IF (Type=Type::Payment) THEN
                IF Payments.GET(Code) THEN
                IF Payments."Reduces Tax" THEN
                BEGIN
                //Amount:=-Amount;
                END;
                //Amount:=-Amount;
                IF "Negative Earning"=TRUE THEN BEGIN
                 IF Amount>0 THEN

                   ERROR('Earning must not be positive');

                END ELSE BEGIN
                IF (Type=Type::Payment) THEN
                 IF Amount<0 THEN
                 ERROR('Earning must not be negative');

                END;

                IF (Type=Type::Deduction) THEN BEGIN
                //IF Empl.GET("Employee No") THEN
                //BEGIN
                //IF Empl."Pays tax?"=TRUE THEN

                IF Deductions.GET(Code) THEN BEGIN

                IF Deductions."Both Signs"=FALSE THEN BEGIN
                IF Amount>0 THEN
                Amount:=-Amount;


                //update closing Balance;

                IF Deductions."Balance Type"=Deductions."Balance Type"::Decreasing THEN
                "Closing Balance":="Opening Balance"+Amount;
                IF Deductions."Balance Type"=Deductions."Balance Type"::Increasing THEN
                "Closing Balance":="Opening Balance"-Amount;
                //END;

                //end update closing balance

                END;
                END;

                END;
                //END;
                 //TESTFIELD(Closed,FALSE);
                //Added
                IF "Loan Repay"=TRUE THEN
                BEGIN
                 IF Loan.GET(Rec.Code,Rec."Employee No") THEN BEGIN
                  Loan.CALCFIELDS(Loan."Cumm. Period Repayments");
                  "Period Repayment":=ABS(Amount)+"Interest Amount";
                  "Initial Amount":=Loan."Loan Amount";
                 // MESSAGE('amount %1  Cul repayment %2',Amount,Loan."Cumm. Period Repayments1");
                  "Outstanding Amount":=Loan."Loan Amount"-Loan."Cumm. Period Repayments";
                 END;
                END;
                 Amount:=PayrollRounding(Amount);
                IF "Manual Entry" THEN
                BEGIN
                IF Empl.GET("Employee No") THEN
                BEGIN
                Empl.SETRANGE(Empl."Pay Period Filter","Payroll Period");
                Empl.CALCFIELDS(Empl."Total Allowances1",Empl."Total Deductions");
                /*
                IF ((Empl."Total Allowances"+Empl."Total Deductions")+Amount)<0 THEN
                ERROR('Assigning this deduction for Employee %1 will result in a negative pay, Total allowances=%2 Total deductions=%3'
                ,"Employee No",Empl."Total Allowances",Empl."Total Deductions");
                 */
                END;
                END;

                IF NOT "Manual Entry" THEN
                BEGIN
                IF Empl.GET("Employee No") THEN
                BEGIN
                Empl.SETRANGE(Empl."Pay Period Filter","Payroll Period");
                Empl.CALCFIELDS(Empl."Total Allowances1",Empl."Total Deductions");

                /*IF ((Empl."Total Allowances1"+Empl."Total Deductions"))<0 THEN
                MESSAGE('Assigning this deduction for Employee %1 will result in a negative pay, Total allowances=%2 Total deductions=%3'
                ,"Employee No",Empl."Total Allowances1",Empl."Total Deductions");
                */
                END;
                END;
                //Validate Amounts
                IF Code = 'E0001' THEN BEGIN
                  AssignMatrix.RESET;
                  AssignMatrix.SETRANGE(AssignMatrix."Employee No","Employee No");
                  AssignMatrix.SETRANGE(AssignMatrix."Payroll Period","Payroll Period");
                  IF AssignMatrix.FIND('-') THEN BEGIN
                    REPEAT
                      AssignMatrix1.RESET;
                      AssignMatrix1.SETRANGE(AssignMatrix1.Code,AssignMatrix.Code);
                      AssignMatrix1.SETRANGE(AssignMatrix1."Employee No",AssignMatrix."Employee No");
                      AssignMatrix1.SETRANGE(AssignMatrix1."Payroll Period",AssignMatrix."Payroll Period");
                      IF AssignMatrix1.FINDFIRST THEN BEGIN

                      END;
                    UNTIL AssignMatrix.NEXT=0;
                  END;
                END;
            end;
        }
        field(9; Description; Text[80])
        {

            trigger OnValidate()
            begin
                //TESTFIELD(Closed,FALSE);
            end;
        }
        field(10; Taxable; Boolean)
        {

            trigger OnValidate()
            begin
                TESTFIELD(Closed,FALSE);
            end;
        }
        field(11; "Tax Deductible"; Boolean)
        {

            trigger OnValidate()
            begin
                TESTFIELD(Closed,FALSE);
            end;
        }
        field(12; Frequency; Option)
        {
            OptionMembers = Recurring,"Non-recurring";
        }
        field(13; "Pay Period"; Text[30])
        {
        }
        field(14; "G/L Account"; Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(15; "Basic Pay"; Decimal)
        {
        }
        field(16; "Employer Amount"; Decimal)
        {
            DecimalPlaces = 2 : 2;

            trigger OnValidate()
            begin
                //TESTFIELD(Closed,FALSE);
            end;
        }
        field(17; "Department Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Dimension Code" = const('DEPARTMENT'));
        }
        field(18; "Next Period Entry"; Boolean)
        {
        }
        field(19; "Posting Group Filter"; Code[20])
        {
            TableRelation = "Employee Posting GroupX";

            trigger OnValidate()
            begin

                 IF EmpPostingGrp.GET("Posting Group Filter") THEN BEGIN
                "Payroll Grouping":=EmpPostingGrp."Payroll Group";
                 END;
                TESTFIELD(Closed,FALSE);
            end;
        }
        field(20; "Initial Amount"; Decimal)
        {
        }
        field(21; "Outstanding Amount"; Decimal)
        {
        }
        field(22; "Loan Repay"; Boolean)
        {

            trigger OnValidate()
            begin
                TESTFIELD(Closed,FALSE);
            end;
        }
        field(23; Closed; Boolean)
        {
            Editable = true;
        }
        field(24; "Salary Grade"; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Employee."Salary Scale" where("No." = field("Employee No")));
        }
        field(25; "Tax Relief"; Boolean)
        {
        }
        field(26; "Interest Amount"; Decimal)
        {

            trigger OnValidate()
            begin
                TESTFIELD(Closed,FALSE);
            end;
        }
        field(27; "Period Repayment"; Decimal)
        {

            trigger OnValidate()
            begin
                TESTFIELD(Closed,FALSE);
            end;
        }
        field(28; "Non-Cash Benefit"; Boolean)
        {

            trigger OnValidate()
            begin
                TESTFIELD(Closed,FALSE);
            end;
        }
        field(29; Quarters; Boolean)
        {
        }
        field(30; "No. of Units"; Decimal)
        {

            trigger OnValidate()
            begin
                   HRSetup.GET;
                   IF Type=Type::Payment THEN BEGIN
                   IF Payments.GET(Code) THEN
                   BEGIN
                   IF Payments."Calculation Method"=Payments."Calculation Method"::"% of Basic after tax" THEN BEGIN
                   IF Empl.GET("Employee No") THEN
                   IF HRSetup."Company overtime hours"<>0 THEN
                   Amount:=(Empl."Hourly Rate" *"No. of Units"* Payments."Overtime Factor");///HRSetup."Company overtime hours"
                   END;

                   IF Payments."Calculation Method"=Payments."Calculation Method"::"Based on Hourly Rate" THEN BEGIN
                   IF Empl.GET("Employee No") THEN
                   Amount:="No. of Units"* Empl."Daily Rate";
                   IF Payments."Overtime Factor"<>0 THEN
                   Amount:="No. of Units"* Empl."Daily Rate" *Payments."Overtime Factor"

                   END;

                   IF Payments."Calculation Method"=Payments."Calculation Method"::"Flat amount" THEN BEGIN
                   IF Empl.GET("Employee No") THEN
                   Amount:="No. of Units"*Payments."Total Amount";
                   END;


                 END;
                 END;

                //*****Deductions
                   IF Type=Type::Deduction THEN BEGIN
                   IF Deductions.GET(Code) THEN
                   BEGIN
                   IF Deductions."Calculation Method"=Deductions."Calculation Method"::"Based on Hourly Rate" THEN BEGIN
                   IF Empl.GET("Employee No") THEN
                   Amount:=-"No. of Units"* Empl."Hourly Rate"
                   END;

                   IF Deductions."Calculation Method"=Deductions."Calculation Method"::"Based on Daily Rate " THEN BEGIN
                   IF Empl.GET("Employee No") THEN
                   Amount:=-"No. of Units"* Empl."Daily Rate"
                   END;

                   IF Deductions."Calculation Method"=Deductions."Calculation Method"::"Flat Amount" THEN BEGIN
                   IF Empl.GET("Employee No") THEN
                   Amount:=-"No. of Units"*Deductions."Flat Amount";
                   END;

                 END;
                 END;
                 TESTFIELD(Closed,FALSE);
            end;
        }
        field(31; Section; Code[20])
        {
        }
        field(33; Retirement; Boolean)
        {

            trigger OnValidate()
            begin
                TESTFIELD(Closed,FALSE);
            end;
        }
        field(34; CFPay; Boolean)
        {

            trigger OnValidate()
            begin
                TESTFIELD(Closed,FALSE);
            end;
        }
        field(35; BFPay; Boolean)
        {

            trigger OnValidate()
            begin
                TESTFIELD(Closed,FALSE);
            end;
        }
        field(36; "Opening Balance"; Decimal)
        {

            trigger OnValidate()
            begin

                IF (Type=Type::Deduction) THEN
                //IF "Opening Balance">0 THEN
                //"Opening Balance":=-"Opening Balance";

                IF Deductions."Balance Type"=Deductions."Balance Type"::Decreasing THEN BEGIN

                "Closing Balance":="Opening Balance"+Amount;
                 //AssignMatrix.MODIFY;
                END;
                IF Deductions."Balance Type"=Deductions."Balance Type"::Increasing THEN BEGIN
                "Closing Balance":="Opening Balance"-Amount;
                /*
                 AssignMatrix."Opening Balance":=ABS(AssignMatrix."Opening Balance")+amt;
                 AssignMatrix."Closing Balance":=amt-AssignMatrix.Amount;
                 AssignMatrix.MODIFY;
                 */
                END;

                TESTFIELD(Closed,FALSE);
            end;
        }
        field(37; DebitAcct; Code[20])
        {
        }
        field(38; CreditAcct; Code[20])
        {
        }
        field(39; Shares; Boolean)
        {
        }
        field(40; "Show on Report"; Boolean)
        {
        }
        field(41; "Earning/Deduction Type"; Option)
        {
            OptionMembers = Recurring,"Non-recurring";
        }
        field(42; "Time Sheet"; Boolean)
        {
        }
        field(43; "Basic Salary Code"; Boolean)
        {
        }
        field(44; "Payroll Group"; Code[20])
        {
            TableRelation = "Employee Posting GroupX".Code;
        }
        field(45; Paye; Boolean)
        {
        }
        field(46; "Taxable amount"; Decimal)
        {
        }
        field(47; "Less Pension Contribution"; Decimal)
        {
        }
        field(48; "Monthly Personal Relief"; Decimal)
        {
        }
        field(49; "Normal Earnings"; Boolean)
        {
            Editable = false;
        }
        field(50; "Monthly Self Contribution"; Decimal)
        {
        }
        field(51; "Monthly Self Cummulative"; Decimal)
        {
        }
        field(52; "Company Monthly Contribution"; Decimal)
        {
        }
        field(53; "Company Cummulative"; Decimal)
        {
        }
        field(54; "Main Deduction Code"; Code[20])
        {
        }
        field(55; "Opening Balance Company"; Decimal)
        {
        }
        field(56; "Insurance Code"; Boolean)
        {
        }
        field(57; "Reference No"; Code[50])
        {
        }
        field(58; "Manual Entry"; Boolean)
        {
        }
        field(59; "Salary Pointer"; Code[20])
        {
        }
        field(60; "Employee Voluntary"; Decimal)
        {

            trigger OnValidate()
            begin
                Amount:=-(ABS(Amount)+"Employee Voluntary");
            end;
        }
        field(61; "Employer Voluntary"; Decimal)
        {
        }
        field(62; "Loan Product Type"; Code[20])
        {
            TableRelation = "Loan Product Type".Code;
        }
        field(63; "June Paye"; Decimal)
        {
        }
        field(64; "June Taxable Amount"; Decimal)
        {
        }
        field(65; "June Paye Diff"; Decimal)
        {
        }
        field(66; "Gratuity PAYE"; Decimal)
        {

            trigger OnValidate()
            begin
                IF Paye= TRUE THEN
                MODIFY;
            end;
        }
        field(67; "Basic Pay Arrears"; Boolean)
        {
        }
        field(68; "Negative Earning"; Boolean)
        {
        }
        field(69; "No. Of Hours"; Decimal)
        {

            trigger OnValidate()
            begin
                /*Emp.GET("Employee No");

                Emp.TESTFIELD(Emp."Posting Group");

                EmpPostingGrp.GET(Emp."Posting Group");

                HRSetup.GET;
                HRSetup.TESTFIELD(HRSetup."Overtime @1.5 Code");
                HRSetup.TESTFIELD(HRSetup."Overtime @2.0 Code");
                //HRSetup.TESTFIELD(HRSetup."Absence Code");

                if Code=HRSetup."Overtime @1.5 Code" then begin
                HRSetup.TESTFIELD(HRSetup."Basic Salary Code");
                IF AssignMatrix.GET(."Employee No","Assignment Matrix-X".Type::Payment,HRSetup."Basic Salary Code",
                "Assignment Matrix-X"."Payroll Period") THEN BEGIN

                //AssignMatrix2.INIT;
                VALIDATE("Assignment Matrix-X"."Employee No");
                Type:="Assignment Matrix-X".Type::Payment;
                //"Assignment Matrix-X".Code:=HRSetup."Overtime @1.5 Code";
                //"Assignment Matrix-X".VALIDATE(Code);

                //"Assignment Matrix-X".Amount:=ROUND(("Assignment Matrix-X"."No. Of Hours"/225*AssignMatrix.Amount*1.5),1);
                Amount:=ROUND(("Assignment Matrix-X"."No. Of Hours"/EmpPostingGrp."Overtime Base Hrs"
                *AssignMatrix.Amount*1.5),1);
                "Assignment Matrix-X".VALIDATE(Amount);
                "Assignment Matrix-X".INSERT;

                END;

                end;
                */
            end;
        }
        field(70; "Profit Centre"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Dimension Code" = const('PROFITCTR'));
        }
        field(71; Branch; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Dimension Code" = const('BRANCH'));
        }
        field(72; "Pay Point"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Dimension Code" = const('PAYPOINT'));
        }
        field(73; "Staffing Group"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Dimension Code" = const('STAFFINGGRP'));
        }
        field(74; "Days Worked/Lost"; Decimal)
        {
        }
        field(75; "Closing Balance"; Decimal)
        {
        }
        field(76; "Closing Balance Company"; Decimal)
        {
        }
        field(77; "Company Advance"; Boolean)
        {
        }
        field(78; "Advance Interest"; Decimal)
        {
            MinValue = 0;
            MaxValue = 100;
        }
        field(79; "Payroll Grouping"; Option)
        {
            FieldClass = Normal;
            OptionCaption = ' ,Guards,Admin,Management';
            OptionMembers = " ",Guards,Admin,Management;
            Editable = false;
        }
        field(80; Rank; Option)
        {
            OptionCaption = 'ADMIN';
            OptionMembers = ADMIN;
        }
        field(81; "First Name"; Text[30])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Employee."First Name" where("No." = field("Employee No")));
            Caption = 'First Name';
        }
        field(82; "Middle Name"; Text[30])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Employee."Middle Name" where("No." = field("Employee No")));
            Caption = 'Middle Name';
        }
        field(83; "Last Name"; Text[30])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Employee."Last Name" where("No." = field("Employee No")));
            Caption = 'Last Name';
        }
        field(84; "KRA Classification"; Option)
        {
            OptionCaption = ' ,Basic,HouseAllowance,TransportAllowance,Leave,OT,DirectorsFees,LumpSum,Others,NonCashBenefit,MPR,InsuranceRelief';
            OptionMembers = " ",Basic,HouseAllowance,TransportAllowance,Leave,OT,DirectorsFees,LumpSum,Others,NonCashBenefit,MPR,InsuranceRelief;
        }
        field(85; "Non-Fluctuating"; Boolean)
        {
            Editable = false;
        }
        field(86; "Loan No"; Code[20])
        {
        }
        field(87; Interest; Boolean)
        {
        }
        field(88; "Pay Mode"; Code[20])
        {
            TableRelation = "Payroll Pay Mode";
        }
        field(89; "Gratuity Amount"; Decimal)
        {
        }
        field(50000; "Hours 1.5"; Integer)
        {
        }
        field(50001; "Hours 2.0"; Integer)
        {
        }
        field(50002; "Leave Days"; Integer)
        {
        }
        field(50003; "Employee Name"; Text[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Employee.Initials where("No." = field("Employee No")));
        }
        field(50004; interest2; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Assignment Matrix-X".Amount where("Payroll Period" = field("Payroll Period"), "Employee No" = field("Employee No"), "Loan No" = field("Loan No"), Type = filter(Deduction), Interest = filter(true)));
        }
        field(50005; MainLoanCode; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Loan Product Type"."Deduction Code" where("Interest Deduction Code" = field(Code)));
        }
        field(50006; Lostdays; Integer)
        {
        }
        field(50007; Status; Option)
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Employee.Status where("No." = field("Employee No")));
            OptionMembers = Active,Inactive," Terminated";
        }
        field(50008; "OP Deduction"; Boolean)
        {
            FieldClass = FlowField;
            CalcFormula = lookup(DeductionsX."OP Deduction" where(Code = field(Code)));
        }
        field(65000; "Job No"; Code[10])
        {
            TableRelation = Job."No.";
            DataClassification = ToBeClassified;
        }
        field(65001; "Job Task No"; Code[10])
        {
            TableRelation = "Job Task"."Job Task No." where("Job No." = field("Job No"));
            DataClassification = ToBeClassified;
        }
        field(65002; Honoraria; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(65003; "Total Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(65004; SACCO; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(65005; "Exclude Housing Levy"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Employee No", Type, Code, "Payroll Period", "Reference No")
        {
            SumIndexFields = "Employer Amount", "Interest Amount", "Period Repayment", "No. of Units", "Opening Balance", Amount, "Closing Balance";
            Clustered = true;
        }
        key(Key2; "Employee No", Taxable, "Tax Deductible", Retirement, "Non-Cash Benefit", "Tax Relief", "Non-Fluctuating")
        {
            SumIndexFields = "Employer Amount", "Interest Amount", "Period Repayment", "No. of Units", "Opening Balance", Amount;
        }
        key(Key3; Type, Code, "Posting Group Filter")
        {
            SumIndexFields = "Employer Amount", "Interest Amount", "Period Repayment", "No. of Units", "Opening Balance", Amount;
        }
        key(Key4; "Non-Cash Benefit")
        {
            SumIndexFields = "Employer Amount", "Interest Amount", "Period Repayment", "No. of Units", "Opening Balance", Amount;
        }
        key(Key5; Quarters)
        {
            SumIndexFields = "Employer Amount", "Interest Amount", "Period Repayment", "No. of Units", "Opening Balance", Amount;
        }
        key(Key6; "Non-Cash Benefit", Taxable)
        {
            SumIndexFields = "Employer Amount", "Interest Amount", "Period Repayment", "No. of Units", "Opening Balance", Amount;
        }
        key(Key7; Type, Retirement)
        {
            SumIndexFields = "Employer Amount", "Interest Amount", "Period Repayment", "No. of Units", "Opening Balance", Amount;
        }
        key(Key8; "Department Code", "Payroll Period", Code)
        {
            SumIndexFields = "Employer Amount", "Interest Amount", "Period Repayment", "No. of Units", "Opening Balance", Amount;
        }
        key(Key9; "Employee No", Shares)
        {
            SumIndexFields = "Employer Amount", "Interest Amount", "Period Repayment", "No. of Units", "Opening Balance", Amount;
        }
        key(Key10; Closed, Code, Type, "Employee No")
        {
            SumIndexFields = "Employer Amount", "Interest Amount", "Period Repayment", "No. of Units", "Opening Balance", Amount;
        }
        key(Key11; "Show on Report")
        {
            SumIndexFields = "Employer Amount", "Interest Amount", "Period Repayment", "No. of Units", "Opening Balance", Amount;
        }
        key(Key12; "Employee No", Code, "Payroll Period", "Next Period Entry")
        {
            SumIndexFields = "Employer Amount", "Interest Amount", "Period Repayment", "No. of Units", "Opening Balance", Amount;
        }
        key(Key13; "Opening Balance")
        {
        }
        key(Key14; "Department Code", "Payroll Period", Type, Code)
        {
            SumIndexFields = "Employer Amount", "Interest Amount", "Period Repayment", "No. of Units", "Opening Balance", Amount;
        }
        key(Key15; "Basic Salary Code", "Basic Pay Arrears")
        {
            SumIndexFields = "Employer Amount", "Interest Amount", "Period Repayment", "No. of Units", "Opening Balance", Amount;
        }
        key(Key16; Paye)
        {
            SumIndexFields = "Employer Amount", "Interest Amount", "Period Repayment", "No. of Units", "Opening Balance", Amount, "Taxable amount";
        }
        key(Key17; "Employee No", "Payroll Period", Type, "Non-Cash Benefit", "Normal Earnings")
        {
            SumIndexFields = "Employer Amount", "Interest Amount", "Period Repayment", "No. of Units", "Opening Balance", Amount, "Taxable amount";
        }
        key(Key18; "Posting Group Filter")
        {
            SumIndexFields = "Employer Amount", "Interest Amount", "Period Repayment", "No. of Units", "Opening Balance", Amount, "Taxable amount";
        }
        key(Key19; "Payroll Period", Type, Code, "Payroll Grouping", "Department Code", Branch, "Profit Centre", Rank, "Posting Group Filter")
        {
            SumIndexFields = Amount;
        }
        key(Key20; Type, "Employee No", "Payroll Period", "Insurance Code")
        {
            SumIndexFields = Amount;
        }
        key(Key21; Description)
        {
            SumIndexFields = Amount;
        }
        key(Key22; "KRA Classification")
        {
            SumIndexFields = Amount;
        }
        key(Key23; "Tax Relief", "Employee No", "KRA Classification", Amount, "Non-Cash Benefit")
        {
            SumIndexFields = Amount;
        }
        key(Key24; "Payroll Period")
        {
            SumIndexFields = Amount;
        }
        key(Key25; "Employee No", "Payroll Period")
        {
            SumIndexFields = "Closing Balance";
        }
        key(Key26; Interest, Type, "Employee No", "Loan Product Type")
        {
            SumIndexFields = Amount;
        }
        key(Key27; "Department Code", "Posting Group Filter", "Payroll Period", Type)
        {
            SumIndexFields = "Employer Amount";
        }
    }

    var
        Payments: Record EarningsX;
        Deductions: Record DeductionsX;
        Paydeduct: Decimal;
        Empl: Record Employee;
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
        AssignMatrix1: Record "Assignment Matrix-X";
        AssignMatrix2: Record "Assignment Matrix-X";
        NSSFAmount: Decimal;

    procedure GetPayPeriod()
    begin
        PayPeriod.SETRANGE(PayPeriod.Closed,FALSE);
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
        PaymentDeduction."Payroll Period":=PayStartDate;
        PaymentDeduction.Amount:=ReducedBalance*InterestDiff;
        PaymentDeduction."Non-Cash Benefit":=TRUE;
        PaymentDeduction.Taxable:=TRUE;
        //PaymentDeduction."Next Period Entry":=TRUE;
        IF allowances.GET(BenefitCode) THEN
        PaymentDeduction.Description:=allowances.Description;
        PaymentDeduction.INSERT;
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

    procedure FullName(): Text[100]
    begin
        CALCFIELDS("First Name","Middle Name","Last Name");
        IF "Middle Name" = '' THEN
          EXIT("First Name" + ' ' + "Last Name")
        ELSE
          EXIT("First Name" + ' ' + "Middle Name" + ' ' + "Last Name");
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
        // TESTFIELD(Closed,FALSE);
    end;

    trigger OnModify()
    begin
        // TESTFIELD(Closed,FALSE);
        //
        // IF Paye THEN
        // ERROR('You cannot manually edit or change P.A.Y.E');
        // IF CFPay THEN
        // ERROR('You cannot manually edit or change Carry Forward pay');
        //
        // IF BFPay THEN
        // ERROR('You cannot manually edit or change Brought Forward pay');
    end;

    trigger OnDelete()
    begin
        // TESTFIELD(Closed,FALSE);
        //
        // IF Paye THEN
        // ERROR('You cannot manually delete P.A.Y.E');
    end;

    trigger OnRename()
    begin
        TESTFIELD(Closed,FALSE);
    end;
}

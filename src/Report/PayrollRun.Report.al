report 69004 "Payroll Run"
{
    ProcessingOnly = true;
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Employee; Employee)
        {
            DataItemTableView = sorting("No.") where(Status = const(Active));
            RequestFilterFields = "No.", "Posting Group", Status;

            trigger OnPreDataItem()
            begin
                Window.OPEN('Calculating Payroll To ##############################1',EmployeeName);
                PayrollPeriod.SETRANGE(Closed,FALSE);
                IF PayrollPeriod.FIND('-') THEN
                 Month:=PayrollPeriod."Starting Date";
                LastMonth:=CALCDATE('-1M',Month);
            end;

            trigger OnAfterGetRecord()
            begin
                  IF Employee."Incremental Month" <> 0D THEN BEGIN
                    IF Employee."Incremental Month"=DateSpecified THEN BEGIN
                      SalaryPointers.RESET;
                      SalaryPointers.SETRANGE(SalaryPointers."Salary Scale",Employee."Salary Scale");
                      SalaryPointers.SETRANGE(SalaryPointers."Salary Pointer",Employee.Present);
                      IF SalaryPointers.FINDFIRST THEN BEGIN
                        //MESSAGE('Here %1',Employee.Present);
                        NextInt := SalaryPointers."Pointer Int" + 1;
                        SalaryPointers1.RESET;
                        SalaryPointers1.SETRANGE(SalaryPointers1."Pointer Int",NextInt);
                        SalaryPointers1.SETRANGE(SalaryPointers1."Salary Scale",SalaryPointers."Salary Scale");
                        IF SalaryPointers1.FINDSET THEN BEGIN
                          Employee.Present := SalaryPointers1."Salary Pointer";
                          Employee.VALIDATE(Employee.Present);
                          Employee.Previous := SalaryPointers."Salary Pointer";
                          Employee."Incremental Month":=CALCDATE('<+1Y>',Employee."Incremental Month");
                          Employee.MODIFY;
                        END;
                      END;
                    END;
                  END;
                  NETPAY3:=0;
                  CompRec.GET;
                  CompRec.TESTFIELD(CompRec."Tax Relief Code");
                  Employee.SETRANGE("Pay Period Filter",Month);
                 Employee.CALCFIELDS(Employee.Branch,Basic,Employee.Paypoint,Employee."Staffing Group",Employee.Department,Insurance);
                 /*
                  IF Deductions."Calculation Method"=Deductions."Calculation Method"::"% of Basic Pay" THEN BEGIN

                       //Empl.CALCFIELDS(Empl."Total Allowances1",Employee.Basic);
                       Amount:=((Deductions.Percentage/100)* Employee.Basic);
                       "Employer Amount":=((Deductions.Percentage/100)*Employee.Basic);
                        Amount:=PayrollRounding(Amount);
                       "Employer Amount":=PayrollRounding("Employer Amount");

                   END;*/

                //NSSF 2 Deduction
                // Zerorize all passed effective date
                  Assignmatrix.RESET;
                  Assignmatrix.SETRANGE(Assignmatrix."Employee No",Employee."No.");
                  Assignmatrix.SETRANGE(Assignmatrix.Closed,FALSE);
                  Assignmatrix.SETFILTER(Assignmatrix."Effective End Date",'<>%1 & <%2',0D,Month);
                  IF Assignmatrix.FIND('-') THEN BEGIN
                    REPEAT
                      Assignmatrix.Amount := 0;
                      Assignmatrix.MODIFY;
                    UNTIL Assignmatrix.NEXT=0;
                  END;
                 //CC

                  IF Employee."Employement Terms" = Employee."Employement Terms"::"Permanent " THEN BEGIN
                 Deductions.RESET;
                 Deductions.SETRANGE(Deductions.Code,CompRec."NSSF Tier II Code");

                 IF Deductions.FIND('-') THEN BEGIN

                  Assignmatrix.RESET;
                  Assignmatrix.SETRANGE(Assignmatrix.Code,Deductions.Code);
                  Assignmatrix.SETRANGE(Assignmatrix.Type,Assignmatrix.Type::Deduction);
                  Assignmatrix.SETRANGE(Assignmatrix."Employee No",Employee."No.");
                  Assignmatrix.SETRANGE(Assignmatrix."Payroll Period",Month);

                IF Assignmatrix.FIND('-') THEN BEGIN
                //MESSAGE('%1',Assignmatrix.Code);
                REPEAT

                //IF Employee."Skip NHIF Update"=FALSE THEN BEGIN
                  Assignmatrix.VALIDATE(Assignmatrix.Code);
                  Assignmatrix.MODIFY;

                //END;
                UNTIL Assignmatrix.NEXT=0;

                END ELSE BEGIN

                  Assignmatrix.INIT;
                  Assignmatrix."Employee No":=Employee."No.";
                  Assignmatrix.Type:=Assignmatrix.Type::Deduction;
                  Assignmatrix.Code:=Deductions.Code;
                  Assignmatrix.VALIDATE(Code);
                  Assignmatrix."Payroll Period":=Month;
                  Assignmatrix."Department Code":=Employee."Global Dimension 1 Code";
                  //Assignmatrix.Amount:=0;
                  //MESSAGE('Incometax=%1',IncomeTax);
                  //Assignmatrix.Paye:=TRUE;
                  //Assignmatrix."Taxable amount":=TaxableAmount;
                  //Assignmatrix."Less Pension Contribution":=RetireCont;
                  //Assignmatrix.Paye:=TRUE;
                  Assignmatrix."Posting Group Filter":=Employee."Posting Group";
                  Assignmatrix."Profit Centre":=Employee."Global Dimension 2 Code";
                  Assignmatrix."Salary Pointer":=Employee."Salary Scale";
                  Assignmatrix.Branch:=Employee.Branch;
                  Assignmatrix."Pay Point":=Employee.Paypoint;
                  Assignmatrix."Staffing Group":=Employee."Staffing Group";
                  Assignmatrix."Department Code":=Employee.Department;
                  Assignmatrix.VALIDATE(Amount);
                  IF Assignmatrix.Amount<>0 THEN
                   Assignmatrix.INSERT;


                END;
                  // end of deletion
                END;
                END;

                IF Assignmatrix2.GET(Employee."No.",Assignmatrix2.Type::Payment
                ,CompRec."Tax Relief Code",Month)=TRUE THEN BEGIN
                Assignmatrix2.VALIDATE(Assignmatrix2.Code);
                Assignmatrix2.MODIFY
                END ELSE BEGIN

                Assignmatrix.INIT;
                Assignmatrix.SETRANGE(Assignmatrix.Status,Employee.Status::Active);
                Assignmatrix."Employee No":=Employee."No.";
                Assignmatrix.VALIDATE("Employee No");
                Assignmatrix."Payroll Period":=Month;
                Assignmatrix.VALIDATE("Payroll Period");
                Assignmatrix.Type:=Assignmatrix.Type::Payment;
                Assignmatrix.Code:=CompRec."Tax Relief Code";
                Assignmatrix.VALIDATE(Code);
                //Assignmatrix.Amount:=-NETPAY3;
                Assignmatrix.VALIDATE(Amount);
                  Assignmatrix."Posting Group Filter":=Employee."Posting Group";
                  Assignmatrix."Profit Centre":=Employee."Global Dimension 2 Code";
                  Assignmatrix.Branch:=Employee.Branch;
                  Assignmatrix."Pay Point":=Employee.Paypoint;
                  Assignmatrix."Staffing Group":=Employee."Staffing Group";
                  Assignmatrix."Department Code":=Employee."Department Name";
                  Assignmatrix."Salary Pointer":=Employee."Salary Scale";
                  Assignmatrix.INSERT;

                END;



                 Deductions.RESET;
                 Deductions.SETRANGE(Deductions."PAYE Code",TRUE);
                 IF Deductions.FIND('-') THEN BEGIN
                 // Delete all Previous PAYE
                  Assignmatrix.RESET;
                  Assignmatrix.SETRANGE(Assignmatrix.Code,Deductions.Code);
                  Assignmatrix.SETRANGE(Assignmatrix.Type,Assignmatrix.Type::Deduction);
                  Assignmatrix.SETRANGE(Assignmatrix."Employee No",Employee."No.");
                  Assignmatrix.SETRANGE(Assignmatrix."Payroll Period",Month);
                  Assignmatrix.DELETEALL;
                  // end of deletion
                END;

                // validate assigment matrix code incase basic salary change and update calculation based on basic salary
                Assignmatrix.RESET;
                Assignmatrix.SETRANGE(Assignmatrix."Employee No",Employee."No.");
                Assignmatrix.SETRANGE(Assignmatrix."Payroll Period",Month);
                IF Assignmatrix.FIND('-') THEN BEGIN
                 REPEAT
                   IF Assignmatrix.Type=Assignmatrix.Type::Payment THEN BEGIN
                    IF Earnings.GET(Assignmatrix.Code) THEN BEGIN
                     ///IF (Earnings."Calculation Method"=Earnings."Calculation Method"::"% of Basic pay") OR AULERIAH
                     IF   (Earnings."Calculation Method"=Earnings."Calculation Method"::"% of Basic after tax") OR
                        (Earnings."Calculation Method"=Earnings."Calculation Method"::"Based on Hourly Rate") THEN BEGIN

                         Assignmatrix.VALIDATE(Code);
                         Assignmatrix.VALIDATE(Assignmatrix."Employee Voluntary");
                         //Assignmatrix.Amount:=ROUND(Assignmatrix.Amount,1);

                        Assignmatrix.MODIFY;
                      END;
                    END;
                   END;
                   IF Assignmatrix.Retirement=FALSE THEN BEGIN
                   IF Assignmatrix.Type=Assignmatrix.Type::Deduction THEN BEGIN
                    IF Deductions.GET(Assignmatrix.Code) THEN BEGIN
                     IF (Deductions."Calculation Method"=Deductions."Calculation Method"::"% of Basic Pay") OR
                        (Deductions."Calculation Method"=Deductions."Calculation Method"::"Based on Hourly Rate") OR
                        (Deductions."Calculation Method"=Deductions."Calculation Method"::"Based on Daily Rate ") THEN BEGIN

                         Assignmatrix.VALIDATE(Code);
                         Assignmatrix.VALIDATE(Assignmatrix."Employee Voluntary");
                        // Assignmatrix.Amount:=ROUND(Assignmatrix.Amount,1);

                        Assignmatrix.MODIFY;
                      END;
                    END;
                   END;
                   END;
                   IF Assignmatrix.Type=Assignmatrix.Type::Deduction THEN BEGIN
                    IF Deductions.GET(Assignmatrix.Code) THEN BEGIN
                     IF (Deductions."Calculation Method"=Deductions."Calculation Method"::"Based on Table") THEN BEGIN

                         Assignmatrix.VALIDATE(Code);
                         Assignmatrix.Amount:=ROUND(Assignmatrix.Amount,1);

                        Assignmatrix.MODIFY;
                      END;
                    END;
                   END;
                 UNTIL Assignmatrix.NEXT=0;
                END;



                //Assign Insurance Relief Daudi
                IF Employee.Insurance<>0 THEN
                 BEGIN
                  Earnings.RESET;
                  Earnings.SETCURRENTKEY("Earning Type");
                  Earnings.SETRANGE("Earning Type",Earnings."Earning Type"::"Insurance Relief");
                   IF Earnings.FIND('-') THEN
                   BEGIN
                   InsuranceAmount:=0;
                    InsuranceAmount:=ABS(Employee.Insurance*(Earnings.Percentage/100));
                    IF InsuranceAmount>5000 THEN
                    InsuranceAmount:=Earnings."Maximum Limit";
                    Assignmatrix.INIT;
                    Assignmatrix."Employee No":=Employee."No.";
                    Assignmatrix.Type:=Assignmatrix.Type::Payment;
                    Assignmatrix.Code:=Earnings.Code;
                    Assignmatrix.VALIDATE(Code);
                    Assignmatrix."Payroll Period":=Month;
                    Assignmatrix."Department Code":=Employee."Global Dimension 1 Code";
                    Assignmatrix.Amount:=InsuranceAmount;
                    Assignmatrix."Posting Group Filter":=Employee."Posting Group";
                    Assignmatrix."Profit Centre":=Employee."Global Dimension 2 Code";
                    Assignmatrix.Branch:=Employee.Branch;
                    Assignmatrix."Salary Pointer":=Employee."Salary Scale";
                    Assignmatrix."Pay Point":=Employee.Paypoint;
                    Assignmatrix."Staffing Group":=Employee."Staffing Group";
                    Assignmatrix."Department Code":=Employee.Department;
                    Assignmatrix.VALIDATE(Amount);
                    IF (Assignmatrix.Amount<>0) AND
                       (NOT Assignmatrix.GET(Assignmatrix."Employee No",Assignmatrix.Type,
                            Assignmatrix.Code,Assignmatrix."Payroll Period",Assignmatrix."Reference No")) THEN
                     Assignmatrix.INSERT
                    ELSE BEGIN
                    InsuranceAmount:=ABS(Employee.Insurance*(Earnings.Percentage/100));
                    IF InsuranceAmount>5000 THEN
                    InsuranceAmount:=Earnings."Maximum Limit";
                    Assignmatrix.INIT;
                    Assignmatrix."Employee No":=Employee."No.";
                    Assignmatrix.Type:=Assignmatrix.Type::Payment;
                    Assignmatrix.Code:=Earnings.Code;
                    Assignmatrix.VALIDATE(Code);
                    Assignmatrix."Payroll Period":=Month;
                    Assignmatrix."Department Code":=Employee."Global Dimension 1 Code";
                    Assignmatrix.Amount:=InsuranceAmount;
                    Assignmatrix."Posting Group Filter":=Employee."Posting Group";
                    Assignmatrix."Profit Centre":=Employee."Global Dimension 2 Code";
                    Assignmatrix."Salary Pointer":=Employee."Salary Scale";
                    Assignmatrix.Branch:=Employee.Branch;
                    Assignmatrix."Pay Point":=Employee.Paypoint;
                    Assignmatrix."Staffing Group":=Employee."Staffing Group";
                    Assignmatrix."Department Code":=Employee.Department;
                    Assignmatrix.VALIDATE(Amount);
                    IF NOT Assignmatrix.INSERT(TRUE) THEN
                    Assignmatrix.MODIFY;
                    END;
                   END;
                 END;
                //
                //Delete Tax Relief for Project Employees
                  IF Employee."Employee Type"= Employee."Employee Type"::Project THEN BEGIN
                           Assignmatrix.RESET;
                      Assignmatrix.SETRANGE(Assignmatrix.Code,'E0011');
                      Assignmatrix.SETRANGE(Assignmatrix.Type,Assignmatrix.Type::Payment);
                      Assignmatrix.SETRANGE(Assignmatrix."Employee No",Employee."No.");
                      Assignmatrix.SETRANGE(Assignmatrix."Payroll Period",Month);
                      Assignmatrix.DELETEALL;

                  END;
                //End Delete Tax Relief for Project Employees

                Deductions.RESET;
                Deductions.SETRANGE(Deductions."PAYE Code",TRUE);
                //filter based on employee type..Normal,Project

                IF Deductions.FIND('-') THEN BEGIN

                IF (Employee."Employee Type" = Employee."Employee Type"::Normal) OR (Employee."Employee Type" = Employee."Employee Type"::Project) THEN
                  GetPaye.CalculateTaxableAmount(Employee."No.", Month, IncomeTax, TaxableAmount, RetireCont)
                     ELSE
                      GetPaye.CalculateTaxableAmountPro(Employee."No.", Month,IncomeTax,TaxableAmount,RetireCont);

                  // Create PAYE
                  Assignmatrix.INIT;
                  Assignmatrix."Employee No":=Employee."No.";
                  Assignmatrix.Type:=Assignmatrix.Type::Deduction;
                  Assignmatrix.Code:=Deductions.Code;
                  Assignmatrix.VALIDATE(Code);
                  Assignmatrix."Payroll Period":=Month;
                  Assignmatrix."Department Code":=Employee."Global Dimension 1 Code";
                  IF IncomeTax>0 THEN
                  IncomeTax:=-IncomeTax;
                  Assignmatrix.Amount:=IncomeTax;
                  //MESSAGE('Incometax=%1',IncomeTax);
                  Assignmatrix.Paye:=TRUE;
                  //MESSAGE('TaxableAmount=%1',TaxableAmount);
                  Assignmatrix."Taxable amount":=TaxableAmount;
                  Assignmatrix."Less Pension Contribution":=RetireCont;
                  Assignmatrix.Paye:=TRUE;
                  Assignmatrix."Posting Group Filter":=Employee."Posting Group";
                  Assignmatrix."Profit Centre":=Employee."Global Dimension 2 Code";
                  Assignmatrix.Branch:=Employee.Branch;
                  Assignmatrix."Pay Point":=Employee.Paypoint;
                  Assignmatrix."Staffing Group":=Employee."Staffing Group";
                  Assignmatrix."Department Code":=Employee.Department;
                  Assignmatrix."Salary Pointer":=Employee."Salary Scale";
                  Assignmatrix.VALIDATE(Amount);
                  IF Assignmatrix.Amount<>0 THEN
                   Assignmatrix.INSERT;
                 END ELSE
                 ERROR('Must specify Paye Code under deductions');

                //Update Pay Mode
                Assignmatrix.RESET;
                Assignmatrix.SETRANGE(Assignmatrix."Employee No",Employee."No.");
                Assignmatrix.SETRANGE(Assignmatrix."Payroll Period",Month);
                 IF Assignmatrix.FIND('-') THEN
                     REPEAT
                       IF Employee."Payroll Pay Mode"<>Assignmatrix."Pay Mode" THEN
                         BEGIN
                          Assignmatrix."Pay Mode":=Employee."Payroll Pay Mode";
                          Assignmatrix.MODIFY;
                         END;
                     UNTIL Assignmatrix.NEXT=0;
                //

                IF ((Employee."Terminal Dues"=TRUE) AND (Employee."Pays tax?"=TRUE)) THEN BEGIN
                Employee.SETRANGE(Employee."Pay Period Filter",Month);
                Employee.CALCFIELDS(Employee."Total Allowances",Employee."Total Deductions");

                //NHIF deduction
                 Deductions.RESET;
                 Deductions.SETRANGE(Deductions.Code,CompRec."NHIF Code");

                 IF Deductions.FIND('-') THEN BEGIN

                  Assignmatrix.RESET;
                  Assignmatrix.SETRANGE(Assignmatrix.Code,Deductions.Code);
                  Assignmatrix.SETRANGE(Assignmatrix.Type,Assignmatrix.Type::Deduction);
                  Assignmatrix.SETRANGE(Assignmatrix."Employee No",Employee."No.");
                  Assignmatrix.SETRANGE(Assignmatrix."Payroll Period",Month);

                IF Assignmatrix.FIND('-') THEN BEGIN
                REPEAT
                  Assignmatrix.VALIDATE(Assignmatrix.Code);
                  Assignmatrix.MODIFY;
                UNTIL Assignmatrix.NEXT=0;

                END;
                  // end of deletion
                END;

                NETPAY3:=Employee."Total Allowances"+Employee."Total Deductions";

                IF  NETPAY3<>0 THEN BEGIN


                Assignmatrix.INIT;
                Assignmatrix."Employee No":=Employee."No.";
                Assignmatrix.VALIDATE("Employee No");
                Assignmatrix."Payroll Period":=Month;
                Assignmatrix.VALIDATE("Payroll Period");
                Assignmatrix.Type:=Assignmatrix.Type::Deduction;
                Assignmatrix.Code:=CompRec."Net Pay Advance Code";
                Assignmatrix.VALIDATE(Code);
                Assignmatrix.Amount:=-NETPAY3;
                Assignmatrix.VALIDATE(Amount);
                  Assignmatrix."Posting Group Filter":=Employee."Posting Group";
                  Assignmatrix."Profit Centre":=Employee."Global Dimension 2 Code";
                  Assignmatrix.Branch:=Employee.Branch;
                  Assignmatrix."Pay Point":=Employee.Paypoint;
                  Assignmatrix."Salary Pointer":=Employee."Salary Scale";
                  Assignmatrix."Staffing Group":=Employee."Staffing Group";
                  Assignmatrix."Department Code":=Employee.Department;


                IF Assignmatrix2.GET(Assignmatrix."Employee No",Assignmatrix.Type::Deduction
                ,Assignmatrix.Code,Assignmatrix."Payroll Period")=TRUE THEN
                Assignmatrix.MODIFY
                ELSE
                Assignmatrix.INSERT;
                END;

                //MESSAGE('%1',NETPAY3);
                //CurrReport.SKIP;
                END;

                  Assignmatrix.RESET;
                  Assignmatrix.SETRANGE(Assignmatrix.Code,'869');
                  Assignmatrix.SETRANGE(Assignmatrix.Type,Assignmatrix.Type::Deduction);
                  Assignmatrix.SETRANGE(Assignmatrix."Employee No",Employee."No.");
                  Assignmatrix.SETRANGE(Assignmatrix."Payroll Period",Month);
                  Assignmatrix.DELETEALL;


                 LoanBalance:=0;
                 LoanApplication.RESET;
                 LoanApplication.SETRANGE(LoanApplication."Employee No",Employee."No.");
                 IF LoanApplication.FIND('-') THEN
                 REPEAT
                 IF LoanType.GET(LoanApplication."Loan Product Type") THEN
                 BEGIN
                 LoanApplication.SETRANGE(LoanApplication."Date filter",0D,LastMonth);
                 LoanApplication.CALCFIELDS(LoanApplication."Total Repayment");
                 LoanBalance:=LoanApplication."Approved Amount"+LoanApplication."Total Repayment";
                 //MESSAGE('%1 Balance =%2',LoanApplication."Loan No",LoanBalance);


                 IF LoanBalance<LoanApplication.Repayment THEN
                 BEGIN
                  Assignmatrix.RESET;
                  Assignmatrix.SETRANGE(Assignmatrix."Payroll Period",DateSpecified);
                  Assignmatrix.SETRANGE(Assignmatrix.Type,Assignmatrix.Type::Deduction);
                  Assignmatrix.SETRANGE(Assignmatrix."Employee No",Employee."No.");
                  Assignmatrix.SETRANGE(Assignmatrix.Code,LoanType."Deduction Code");
                  Assignmatrix.SETRANGE("Reference No",LoanApplication."Loan No");
                  IF Assignmatrix.FIND('+') THEN
                  BEGIN
                  IF LoanBalance>0 THEN
                  Assignmatrix.Amount:=-LoanBalance
                  ELSE
                  BEGIN
                  Assignmatrix.Amount:=0;

                  END;
                  Assignmatrix."Next Period Entry":=FALSE;

                  Assignmatrix.MODIFY;
                  END;


                 END;


                 IF LoanType."Calculate Interest" THEN
                 BEGIN

                 LoanApplication.SETRANGE(LoanApplication."Date filter",0D,LastMonth);
                 LoanApplication.CALCFIELDS(LoanApplication."Total Repayment");
                 LoanBalance:=LoanApplication."Approved Amount"+LoanApplication."Total Repayment";
                 InterestAmt:=(LoanType."Interest Rate"/100)*LoanBalance;



                 IF InterestAmt<>0 THEN
                 BEGIN
                   Assignmatrix.INIT;
                  Assignmatrix."Employee No":=Employee."No.";
                  Assignmatrix.Type:=Assignmatrix.Type::Deduction;
                  Assignmatrix.Code:=LoanType."Interest Deduction Code";
                  Assignmatrix.VALIDATE(Code);
                  Assignmatrix."Payroll Period":=Month;
                  Assignmatrix."Department Code":=Employee."Global Dimension 1 Code";
                  Assignmatrix.Amount:=-InterestAmt;

                  Assignmatrix."Reference No":=LoanApplication."Loan No";
                  Assignmatrix."Posting Group Filter":=Employee."Posting Group";

                  IF NOT Assignmatrix.GET(Assignmatrix."Employee No",Assignmatrix.Type,Assignmatrix.Code,Assignmatrix."Payroll Period",
                  Assignmatrix."Reference No") THEN

                  Assignmatrix.INSERT
                  ELSE
                  BEGIN
                  Assignmatrix.RESET;
                  Assignmatrix.SETRANGE(Assignmatrix."Payroll Period",DateSpecified);
                  Assignmatrix.SETRANGE(Assignmatrix.Type,Assignmatrix.Type::Deduction);
                  Assignmatrix.SETRANGE(Assignmatrix."Employee No",Employee."No.");
                  Assignmatrix.SETRANGE(Assignmatrix.Code,LoanType."Interest Deduction Code");
                  Assignmatrix.SETRANGE(Assignmatrix."Reference No",LoanApplication."Loan No");
                  IF Assignmatrix.FIND('-') THEN
                   BEGIN
                   Assignmatrix.Amount:=-InterestAmt;
                   Assignmatrix.MODIFY;
                   END;
                  END;


                 END;
                 END;

                 IF LoanApplication."Stop Loan" THEN
                 BEGIN
                  Assignmatrix.RESET;
                  Assignmatrix.SETRANGE(Assignmatrix."Payroll Period",DateSpecified);
                  Assignmatrix.SETRANGE(Assignmatrix.Type,Assignmatrix.Type::Deduction);
                  Assignmatrix.SETRANGE(Assignmatrix."Employee No",Employee."No.");
                  Assignmatrix.SETRANGE(Assignmatrix.Code,LoanType."Deduction Code");
                  Assignmatrix.SETRANGE(Assignmatrix."Reference No",LoanApplication."Loan No");
                  Assignmatrix.DELETEALL;

                  Assignmatrix.RESET;
                  Assignmatrix.SETRANGE(Assignmatrix."Payroll Period",DateSpecified);
                  Assignmatrix.SETRANGE(Assignmatrix.Type,Assignmatrix.Type::Deduction);
                  Assignmatrix.SETRANGE(Assignmatrix."Employee No",Employee."No.");
                  Assignmatrix.SETRANGE(Assignmatrix.Code,LoanType."Interest Deduction Code");
                  Assignmatrix.SETRANGE(Assignmatrix."Reference No",LoanApplication."Loan No");
                  Assignmatrix.DELETEALL;


                 END;


                 END;



                 UNTIL LoanApplication.NEXT=0;

                //calculate Gratuity for contract employees

                IF Employee."Employement Terms"=Employee."Employement Terms"::Contract THEN BEGIN

                  Assignmatrix.RESET;
                  Assignmatrix.SETRANGE(Assignmatrix."Basic Salary Code",TRUE);
                  Assignmatrix.SETRANGE(Assignmatrix.Type,Assignmatrix.Type::Payment);
                  Assignmatrix.SETRANGE(Assignmatrix."Employee No",Employee."No.");
                  Assignmatrix.SETRANGE(Assignmatrix."Payroll Period",Month);

                IF Assignmatrix.FIND('-') THEN BEGIN
                //MESSAGE('%1',Assignmatrix.Code);
                REPEAT

                //IF Employee."Skip NHIF Update"=FALSE THEN BEGIN
                CompRec.GET;
                 Assignmatrix."Gratuity Amount":=CompRec."Gratuity Percentage"/100*Assignmatrix.Amount;
                  //Assignmatrix.VALIDATE(Assignmatrix.Code);
                  Assignmatrix.MODIFY;

                //END;
                UNTIL Assignmatrix.NEXT=0;

                  END;
                  END;


                 Window.UPDATE(1,Employee."First Name"+' '+Employee."Middle Name"+ ' '+Employee."Last Name");
            end;

            trigger OnPostDataItem()
            begin
                Window.CLOSE;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/PayrollRun.rdlc';
        }
    }

    var
        Assignmatrix: Record "Assignment Matrix-X";
        BeginDate: Date;
        DateSpecified: Date;
        BasicSalary: Decimal;
        TaxableAmount: Decimal;
        CompRec: Record "Human Resources Setup";
        HseLimit: Decimal;
        TaxCode: Code[10];
        retirecontribution: Decimal;
        ExcessRetirement: Decimal;
        GrossPay: Decimal;
        TotalBenefits: Decimal;
        TaxablePay: Decimal;
        RetireCont: Decimal;
        TotalQuarters: Decimal;
        IncomeTax: Decimal;
        relief: Decimal;
        EmpRec: Record Employee;
        NetPay: Decimal;
        NetPay1: Decimal;
        Index: Integer;
        Intex: Integer;
        AmountRemaining: Decimal;
        PayPeriod: Record "Payroll PeriodX";
        DenomArray: array[1,12] of Text[50];
        NoOfUnitsArray: array[1,12] of Integer;
        AmountArray: array[1,60] of Decimal;
        PayMode: Text[30];
        PayPeriodtext: Text[30];
        EndDate: Date;
        DaysinAmonth: Decimal;
        HoursInamonth: Decimal;
        Earnings: Record EarningsX;
        CfMpr: Decimal;
        Deductions: Record DeductionsX;
        NormalOvertimeHours: Decimal;
        WeekendOvertime: Decimal;
        PayrollPeriod: Record "Payroll PeriodX";
        Window: Dialog;
        EmployeeName: Text[230];
        NoOfDays: Integer;
        Month: Date;
        GetPaye: Codeunit Payroll3;
        GetGroup: Codeunit Payroll3;
        GroupCode: Code[20];
        CUser: Code[20];
        ScalePointer: Record "Salary Pointers2";
        SalaryScale: Record "Salary Scales2";
        CurrentMonth: Integer;
        CurrentMonthtext: Text[30];
        HseAllow: Record "House Allowance Matrix2";
        Ded: Record DeductionsX;
        Assmatrix: Record "Assignment Matrix-X";
        LoanType: Record "Loan Product Type";
        LoanApplication: Record "Loan Application";
        LoanBalance: Decimal;
        InterestAmt: Decimal;
        RefNo: Code[20];
        LastMonth: Date;
        NextPointer: Code[10];
        UserRole: Record "Access Control";
        NETPAY3: Decimal;
        Assignmatrix2: Record "Assignment Matrix-X";
        InsuranceAmount: Decimal;
        SalaryPointers: Record "Salary Pointers";
        NextInt: Integer;
        ScaleBenefits: Record "Scale Benefits";
        SalaryPointers1: Record "Salary Pointers";

    procedure GetTaxBracket(var TaxableAmount: Decimal)
    var
        TaxTable: Record BracketsX;
        TotalTax: Decimal;
        Tax: Decimal;
        EndTax: Boolean;
    begin
        AmountRemaining:=TaxableAmount;
        //AmountRemaining:=ROUND(AmountRemaining,0.01);
        EndTax:=FALSE;
        TaxTable.SETRANGE("Table Code",TaxCode);


        IF TaxTable.FIND('-') THEN
        BEGIN
          REPEAT

           IF AmountRemaining<=0 THEN
              EndTax:=TRUE
           ELSE
            BEGIN
             //IF ROUND((TaxableAmount),0.01)>TaxTable."Upper Limit" THEN
              IF TaxableAmount>TaxTable."Upper Limit" THEN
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

    procedure DefaultAssignment(EmployeeRec: Record Employee)
    var
        ScaleBenefits: Record "Scale Benefits";
    begin
        GetPayPeriod;
         IF BeginDate<>0D THEN
         BEGIN
           Assmatrix.INIT;
           Assmatrix."Employee No":=EmployeeRec."No.";
           Assmatrix.Type:=Assmatrix.Type::Payment;
           Assmatrix."Payroll Period":=BeginDate;
           Assmatrix."Department Code":=EmployeeRec."Global Dimension 1 Code";
           ScaleBenefits.RESET;
           ScaleBenefits.SETRANGE("Salary Scale",EmployeeRec."Salary Scale");
           ScaleBenefits.SETRANGE("Salary Pointer",EmployeeRec.Present);
           IF ScaleBenefits.FIND('-') THEN
           BEGIN
            REPEAT
             Assmatrix.Code:=ScaleBenefits."ED Code";
             Assmatrix.VALIDATE(Code);
             Assmatrix.Amount:=ScaleBenefits.Amount;
             Assmatrix.VALIDATE(Amount);
             IF NOT Assmatrix.GET(Assmatrix."Employee No",Assmatrix.Type,Assmatrix.Code,Assmatrix."Payroll Period") THEN
              Assmatrix.INSERT
             ELSE BEGIN
             Assmatrix.Code:=ScaleBenefits."ED Code";
             Assmatrix.VALIDATE(Code);
             Assmatrix.Amount:=ScaleBenefits.Amount;
             Assmatrix.VALIDATE(Amount);
             Assmatrix.MODIFY;
             END;
            UNTIL ScaleBenefits.NEXT=0;
           END;


          // Insert Deductions assigned to every employee
         Ded.RESET;
         Ded.SETRANGE("Applies to All",TRUE);
         IF Ded.FIND('-') THEN
         BEGIN
          REPEAT
           Assmatrix.INIT;
           Assmatrix."Employee No":=EmployeeRec."No.";
           Assmatrix.Type:=Assmatrix.Type::Deduction;
           Assmatrix."Payroll Period":=BeginDate;
           Assmatrix."Department Code":=EmployeeRec."Global Dimension 1 Code";
           Assmatrix.Code:=Ded.Code;
           Assmatrix.VALIDATE(Code);
           IF NOT Assmatrix.GET(Assmatrix."Employee No",Assmatrix.Type,Assmatrix.Code,Assmatrix."Payroll Period") THEN
            Assmatrix.INSERT
           ELSE BEGIN
            Assmatrix.Code:=Ded.Code;
            Assmatrix.VALIDATE(Code);
           END;
          UNTIL Ded.NEXT=0;
          END;

        END;
    end;

    trigger OnPreReport()
    begin
         GetPayPeriod;
         //PayPeriodtext:="Employee PayrollX".GETFILTER("Pay Period Filter");
        // IF PayPeriodtext='' THEN
        // ERROR('Pay period must be specified for this report');

         //DateSpecified:="Employee PayrollX".GETRANGEMIN("Employee PayrollX"."Pay Period Filter");
         DateSpecified:=BeginDate;
         IF PayPeriod.GET(DateSpecified) THEN
         PayPeriodtext:=PayPeriod.Name;
         EndDate:=CALCDATE('1M',DateSpecified-1);
          CompRec.GET;
          TaxCode:=CompRec."Tax Table";
    end;
}

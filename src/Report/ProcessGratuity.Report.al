report 69050 "Process Gratuity"
{
    ProcessingOnly = true;
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Employee; Employee)
        {
            DataItemTableView = sorting("No.") where(Status = const(Active));
            RequestFilterFields = "No.", "Posting Group", "Pay Period Filter";

            trigger OnPreDataItem()
            begin
                Window.OPEN('Calculating Gratuity For ##############################1',EmployeeName);
                PayrollPeriod.SETRANGE(Closed,FALSE);
                IF PayrollPeriod.FIND('-') THEN
                 Month:=PayrollPeriod."Starting Date";
                LastMonth:=CALCDATE('-1M',Month);
            end;

            trigger OnAfterGetRecord()
            var
                GratuityTax: Decimal;
            begin
                //GET gratuity payable from hrsetup CompRec
                CompRec.GET;
                IF CompRec."Graduity Paid Code"='' THEN
                  ERROR(TXT001);
                Earnings.RESET;
                Earnings.SETRANGE("Earning Type",Earnings."Earning Type"::Gratuity);
                IF Earnings.FINDFIRST THEN BEGIN
                  TotalGratuity:=0.0;
                    Assignmatrix.RESET;
                  Assignmatrix.SETRANGE("Employee No",Employee."No.");
                  Assignmatrix.SETRANGE(Code,Earnings.Code);
                  IF Assignmatrix.FINDSET THEN BEGIN
                    REPEAT
                      TotalGratuity:=TotalGratuity+Assignmatrix.Amount;
                    UNTIL Assignmatrix.NEXT=0;
                    END;
                Employee.CALCFIELDS(Employee.Branch,Employee.Paypoint,Employee."Staffing Group",Employee.Department,Insurance);
                  Assignmatrix.INIT;
                  Assignmatrix."Employee No":=Employee."No.";
                  Assignmatrix.Type:=Assignmatrix.Type::Payment;
                  Assignmatrix.Code:=CompRec."Graduity Paid Code";
                  Assignmatrix.VALIDATE(Code);
                  Assignmatrix."Payroll Period":=Month;
                  Assignmatrix."Department Code":=Employee."Global Dimension 1 Code";
                  Assignmatrix."Posting Group Filter":=Employee."Posting Group";
                  Assignmatrix."Profit Centre":=Employee."Global Dimension 2 Code";
                  Assignmatrix."Salary Pointer":=Employee."Salary Scale";
                  Assignmatrix.Branch:=Employee.Branch;
                  Assignmatrix."Pay Point":=Employee.Paypoint;
                  Assignmatrix."Staffing Group":=Employee."Staffing Group";
                  Assignmatrix."Department Code":=Employee.Department;
                  Assignmatrix.Amount:=TotalGratuity;
                  IF Assignmatrix.Amount<>0 THEN
                   Assignmatrix.INSERT;
                   END;
                    MESSAGE(TXT002,TotalGratuity);

                 IF CompRec."Gratuity PAYE graduated"=FALSE THEN BEGIN
                   //calculate tax for gatuity
                 BasicSalary:=0;
                 IncomeTax:=GetTaxBracket(TotalGratuity,CompRec."Tax Table");
                 //INSERT THE PAYE Amountto the total PAYE for the emaployee
                 MESSAGE('%1',IncomeTax);
                  Assignmatrix.RESET;
                  Assignmatrix.SETRANGE("Employee No",Employee."No.");
                  Assignmatrix.SETRANGE(Closed,FALSE);
                  Assignmatrix.SETRANGE(Type,Assignmatrix.Type::Deduction);
                  Assignmatrix.SETRANGE(Paye,TRUE);
                  IF Assignmatrix.FINDFIRST THEN BEGIN
                    Assignmatrix.Amount:=Assignmatrix.Amount-IncomeTax;
                    Assignmatrix.MODIFY(TRUE);

                 END;
                  END
                   ELSE BEGIN
                      //calculate tax for gatuity
                 BasicSalary:=0;
                 //find the brackets table active
                        BracketsX.RESET;
                        BracketsX.SETRANGE(Gratuity,TRUE);
                        IF BracketsX.FINDSET THEN BEGIN
                        REPEAT
                             Earnings.RESET;
                              Earnings.SETRANGE("Earning Type",Earnings."Earning Type"::Gratuity);
                              IF Earnings.FINDSET THEN BEGIN
                              TotalGratuity:=0.0;

                                  Assignmatrix.RESET;
                                  Assignmatrix.SETRANGE("Employee No",Employee."No.");
                                  Assignmatrix.SETRANGE(Code,Earnings.Code);
                                  Assignmatrix.SETFILTER("Payroll Period",'%1..%2',BracketsX."Effective Starting Date",BracketsX."Effective End Date");
                                 IF Assignmatrix.FINDSET THEN BEGIN
                                   REPEAT
                                      TotalGratuity:=TotalGratuity+Assignmatrix.Amount;
                                   UNTIL Assignmatrix.NEXT=0;
                                  END;
                                   MESSAGE('Tax for the period %1 to %2,-is,:%3',BracketsX."Effective Starting Date",BracketsX."Effective End Date",GetTaxBracket(TotalGratuity,BracketsX."Bracket Code"));
                                 GratuityTax:=GratuityTax+GetTaxBracket(TotalGratuity,BracketsX."Bracket Code");


                              END;

                        UNTIL BracketsX.NEXT=0;
                        Assignmatrix.RESET;
                  Assignmatrix.SETRANGE("Employee No",Employee."No.");
                  Assignmatrix.SETRANGE(Closed,FALSE);
                  Assignmatrix.SETRANGE(Type,Assignmatrix.Type::Deduction);
                  Assignmatrix.SETRANGE(Paye,TRUE);
                  IF Assignmatrix.FINDFIRST THEN BEGIN
                    Assignmatrix.Amount:=Assignmatrix.Amount-GratuityTax;
                    Assignmatrix.MODIFY(TRUE);

                    END
                   END;

                    END
                 //Window.UPDATE(1,Employee."First Name"+' '+Employee."Middle Name"+ ' '+Employee."Last Name");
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
            LayoutFile = './src/Report/Layouts/ProcessGratuity.rdlc';
        }
    }

    var
        NextInt: Integer;
        ScaleBenefits: Record "Scale Benefits";
        SalaryPointers: Record "Salary Pointers";
        SalaryPointers1: Record "Salary Pointers";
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
        TotalGratuity: Decimal;
        TXT001: Label 'The gratuity paid code should be set up under Human Resource setup';
        TXT002: Label 'Gratuity Kshs. %1,has been assigned';
        BracketsX: Record "Bracket Tablesx";
        TaxTableDate: Date;
        AssignmatrixTAX: Record "Assignment Matrix-X";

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

    procedure GetTaxBracket(var TaxableAmount: Decimal; var BracketTaxCode: Code[30]) GratuityTax: Decimal
    var
        TaxTable: Record BracketsX;
        TotalTax: Decimal;
        Tax: Decimal;
        EndTax: Boolean;
    begin
         CompRec.GET;
         TaxCode:=BracketTaxCode;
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
         GratuityTax:=TotalTax;
         EXIT(GratuityTax);
    end;

    trigger OnPreReport()
    begin
        GetPayPeriod;
        DateSpecified:=BeginDate;
        IF PayPeriod.GET(DateSpecified) THEN
        PayPeriodtext:=PayPeriod.Name;
        EndDate:=CALCDATE('1M',DateSpecified-1);
         CompRec.GET;
         TaxCode:=CompRec."Tax Table";
    end;
}

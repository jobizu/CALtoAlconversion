report 89032 "Directors Payroll Run"
{
    ProcessingOnly = true;
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Vendor; Vendor)
        {
            DataItemTableView = sorting("No.") where("Vendor Type" = const(Director));
            RequestFilterFields = "No.", "Vendor Posting Group";

            trigger OnPreDataItem()
            begin
                Window.OPEN('Calculating Payroll For ##############################1',EmployeeName);
                PayrollPeriod.SETRANGE(Closed,FALSE);
                IF PayrollPeriod.FIND('-') THEN
                 Month:=PayrollPeriod."Starting Date";
                LastMonth:=CALCDATE('-1M',Month);
            end;

            trigger OnAfterGetRecord()
            begin
                   NETPAY3:=0;
                  CompRec.GET;
                  Vendor.CALCFIELDS(Vendor."Total Allowances",Vendor."Taxable Income",Vendor."Total Deductions");
                  //NSSF 1 Deduction
                 Deductions.RESET;
                 Deductions.SETRANGE(Deductions.Code,CompRec."NSSF Tier I Code");
                  IF Deductions.FIND('-') THEN BEGIN
                      DirectorLedgerEntry.RESET;
                      DirectorLedgerEntry.SETRANGE(Code,Deductions.Code);
                      DirectorLedgerEntry.SETRANGE(Type,DirectorLedgerEntry.Type::Deduction);
                      DirectorLedgerEntry.SETRANGE("Director No",Vendor."No.");
                      DirectorLedgerEntry.SETRANGE("Payroll Period",Month);
                      DirectorLedgerEntry.SETRANGE(Closed,FALSE);
                      IF DirectorLedgerEntry.FINDSET THEN BEGIN
                        REPEAT
                           DirectorLedgerEntry.VALIDATE(DirectorLedgerEntry.Code);
                           DirectorLedgerEntry.MODIFY;
                        UNTIL DirectorLedgerEntry.NEXT=0;

                      END;
                  // end of deletion
                  END;

                //NSSF 2 Deduction
                 Deductions.RESET;
                 Deductions.SETRANGE(Deductions.Code,CompRec."NSSF Tier II Code");
                 IF Deductions.FIND('-') THEN BEGIN
                      DirectorLedgerEntry.RESET;
                      DirectorLedgerEntry.SETRANGE(Code,Deductions.Code);
                      DirectorLedgerEntry.SETRANGE(Type,DirectorLedgerEntry.Type::Deduction);
                      DirectorLedgerEntry.SETRANGE("Director No",Vendor."No.");
                      DirectorLedgerEntry.SETRANGE("Payroll Period",Month);
                      DirectorLedgerEntry.SETRANGE(Closed,FALSE);
                      IF DirectorLedgerEntry.FIND('-') THEN BEGIN
                         REPEAT
                            DirectorLedgerEntry.VALIDATE(DirectorLedgerEntry.Code);
                            DirectorLedgerEntry.MODIFY;
                         UNTIL DirectorLedgerEntry.NEXT=0;

                      END ELSE BEGIN
                          DirectorLedgerEntry.INIT;
                          DirectorLedgerEntry."Director No":=Vendor."No.";
                          DirectorLedgerEntry.Type:=DirectorLedgerEntry.Type::Deduction;
                          DirectorLedgerEntry.Code:=Deductions.Code;
                          DirectorLedgerEntry.VALIDATE(Code);
                          DirectorLedgerEntry."Payroll Period":=Month;
                          DirectorLedgerEntry."Department Code":=Vendor."Global Dimension 1 Code";
                          DirectorLedgerEntry."Posting Group Filter":=Vendor."Vendor Posting Group";
                          DirectorLedgerEntry."Department Code":=Vendor."Global Dimension 1 Code";
                          DirectorLedgerEntry.VALIDATE(Amount);
                          IF DirectorLedgerEntry.Amount<>0 THEN
                           DirectorLedgerEntry.INSERT;
                          END;
                        // end of deletion
                      END;


                 Deductions.RESET;
                 Deductions.SETRANGE(Deductions."PAYE Code",TRUE);
                 IF Deductions.FIND('-') THEN BEGIN
                 // Delete all Previous PAYE
                  DirectorLedgerEntry.RESET;
                  DirectorLedgerEntry.SETRANGE(Code,Deductions.Code);
                  DirectorLedgerEntry.SETRANGE(Type,DirectorLedgerEntry.Type::Deduction);
                  DirectorLedgerEntry.SETRANGE("Director No",Vendor."No.");
                  DirectorLedgerEntry.SETRANGE("Payroll Period",Month);
                  DirectorLedgerEntry.SETRANGE(Closed,FALSE);
                  DirectorLedgerEntry.DELETEALL;
                  // end of deletion
                END;

                // validate assigment matrix code incase basic salary change and update calculation based on basic salary
                DirectorLedgerEntry.RESET;
                DirectorLedgerEntry.SETRANGE(DirectorLedgerEntry."Director No",Vendor."No.");
                DirectorLedgerEntry.SETRANGE(DirectorLedgerEntry."Payroll Period",Month);
                IF DirectorLedgerEntry.FIND('-') THEN BEGIN
                 REPEAT
                   IF DirectorLedgerEntry.Type=DirectorLedgerEntry.Type::Payment THEN BEGIN
                    IF Earnings.GET(DirectorLedgerEntry.Code) THEN BEGIN
                     IF (Earnings."Calculation Method"=Earnings."Calculation Method"::"% of Basic pay") OR
                        (Earnings."Calculation Method"=Earnings."Calculation Method"::"% of Basic after tax") OR
                        (Earnings."Calculation Method"=Earnings."Calculation Method"::"Based on Hourly Rate") THEN BEGIN

                         DirectorLedgerEntry.VALIDATE(Code);

                         //DirectorLedgerEntry.Amount:=ROUND(DirectorLedgerEntry.Amount,1);

                        DirectorLedgerEntry.MODIFY;
                      END;
                    END;
                   END;


                 UNTIL DirectorLedgerEntry.NEXT=0;
                END;


                Deductions.RESET;
                Deductions.SETRANGE(Deductions."PAYE Code",TRUE);
                IF Deductions.FIND('-') THEN BEGIN
                  GetPaye.CalculateTaxableAmount(Vendor."No.", Month,IncomeTax,TaxableAmount,RetireCont,MeetingDate);
                // Create PAYE
                  DirectorLedgerEntry.INIT;
                  DirectorLedgerEntry."Director No":=Vendor."No.";
                  DirectorLedgerEntry.Type:=DirectorLedgerEntry.Type::Deduction;
                  DirectorLedgerEntry.Code:=Deductions.Code;
                  DirectorLedgerEntry.VALIDATE(Code);
                  DirectorLedgerEntry."Payroll Period":=Month;
                  DirectorLedgerEntry."Department Code":=Vendor."Global Dimension 1 Code";
                  IF IncomeTax>0 THEN
                  IncomeTax:=-IncomeTax;
                  DirectorLedgerEntry.Amount:=IncomeTax;
                  //MESSAGE('Incometax=%1',IncomeTax);
                  DirectorLedgerEntry.Paye:=TRUE;
                  DirectorLedgerEntry."Taxable amount":=TaxableAmount;
                  DirectorLedgerEntry."Less Tax Exempt":=RetireCont;
                  DirectorLedgerEntry.Paye:=TRUE;
                    DirectorLedgerEntry."Posting Group Filter":=Vendor."Vendor Posting Group";
                  DirectorLedgerEntry."Department Code":=Vendor."Global Dimension 1 Code";
                  DirectorLedgerEntry.VALIDATE(Amount);
                  IF DirectorLedgerEntry.Amount<>0 THEN
                   DirectorLedgerEntry.INSERT;
                 END ELSE
                 ERROR('Must specify Paye Code under deductions');

                //Update Pay Mode
                DirectorLedgerEntry.RESET;
                DirectorLedgerEntry.SETRANGE(DirectorLedgerEntry."Director No",Vendor."No.");
                DirectorLedgerEntry.SETRANGE(DirectorLedgerEntry."Payroll Period",Month);
                 IF DirectorLedgerEntry.FIND('-') THEN
                     REPEAT
                       IF Vendor."Payroll Pay Mode"<>DirectorLedgerEntry."Pay Mode" THEN
                         BEGIN
                          DirectorLedgerEntry."Pay Mode":=Vendor."Payroll Pay Mode";
                          DirectorLedgerEntry.MODIFY;
                         END;
                     UNTIL DirectorLedgerEntry.NEXT=0;
                //





                 Window.UPDATE(1,Vendor.Name);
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
            LayoutFile = './src/Report/Layouts/DirectorsPayrollRun.rdlc';
        }
    }

    var
        DirectorLedgerEntry: Record "Director Ledger Entry";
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
        DirectorRec: Record Vendor;
        NetPay: Decimal;
        NetPay1: Decimal;
        Index: Integer;
        Intex: Integer;
        AmountRemaining: Decimal;
        PayPeriod: Record "Directorsl PeriodX";
        DenomArray: array[1,12] of Text[50];
        NoOfUnitsArray: array[1,12] of Integer;
        AmountArray: array[1,60] of Decimal;
        PayMode: Text[30];
        PayPeriodtext: Text[30];
        EndDate: Date;
        DaysinAmonth: Decimal;
        HoursInamonth: Decimal;
        Earnings: Record "Directors Earnings";
        CfMpr: Decimal;
        Deductions: Record "Director Deductions";
        NormalOvertimeHours: Decimal;
        WeekendOvertime: Decimal;
        PayrollPeriod: Record "Directorsl PeriodX";
        Window: Dialog;
        EmployeeName: Text[230];
        NoOfDays: Integer;
        Month: Date;
        GetPaye: Codeunit "Director Payroll";
        GetGroup: Codeunit "Director Payroll";
        GroupCode: Code[20];
        CUser: Code[20];
        CurrentMonth: Integer;
        CurrentMonthtext: Text[30];
        Ded: Record "Director Deductions";
        InterestAmt: Decimal;
        RefNo: Code[20];
        LastMonth: Date;
        NextPointer: Code[10];
        UserRole: Record "Access Control";
        NETPAY3: Decimal;
        MeetingDate: Text;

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
        IF NOT Vendor."Pays tax" THEN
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
        /*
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
        */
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
          MeetingDate:=Vendor.GETFILTER("Date Filter");

        /*
        IF UserRole.GET(USERID,'PAYROLLVIEW',' ')=FALSE THEN
        ERROR('You do not have permissions to view this form');

        */
    end;
}

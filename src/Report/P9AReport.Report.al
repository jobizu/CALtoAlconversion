report 69019 "P9A Report"
{
    PreviewMode = PrintLayout;
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Employee; Employee)
        {
            RequestFilterFields = "No.", "Posting Group", "Job No", "Date Filter";
            column(No_Employee; Employee."No.")
            {
            }
            column(FirstName_Employee; Employee."First Name")
            {
            }
            column(MiddleName_Employee; Employee."Middle Name")
            {
            }
            column(LastName_Employee; Employee."Last Name")
            {
            }
            column(CompanyPIN; CoPin)
            {
            }
            column(CompanyName; Company.Name)
            {
            }
            column(EmpPIN; Employee."P.I.N")
            {
            }
            column(TheYear; TheYear)
            {
            }
            column(RubberStamp; CompanyInfo.RubberStamp)
            {
            }
            dataitem("Payroll PeriodX"; "Payroll PeriodX")
            {
                DataItemTableView = sorting("Starting Date") order(ascending);
                column(Name_PayrollPeriodX; "Payroll PeriodX".Name)
                {
                }
                column(TotalAllowances; Employee."Total Allowances"+DirectorGross)
                {
                }
                column(BenefitsVar; ABS(BenefitsVar))
                {
                }
                column(QuartersVar; QuartersVar)
                {
                }
                column(ThirtyPerPension; "30PerPension")
                {
                }
                column(RetirementVar; ABS(RetirementVar))
                {
                }
                column(PensionLimit; PensionLimit)
                {
                }
                column(OccupierVar; ABS(OccupierVar))
                {
                }
                column(TaxableAmount; TaxableAmount)
                {
                }
                column(DefinedContrMin; (ABS(DefinedContrMin)))
                {
                }
                column(PAYE; ABS(Employee."Cumm. PAYE")+ABS(DirectorPaye))
                {
                }
                column(Relief; Relief)
                {
                }
                column(InsuranceRelief; InsuranceRelief)
                {
                }

                trigger OnPreDataItem()
                begin

                      "Payroll PeriodX".SETRANGE("Payroll PeriodX"."Starting Date",StringDate,EndDate);
                    CurrReport.CREATETOTALS(Employee."Total Allowances",BenefitsVar,QuartersVar,"30PerPension",PensionLimit,RetirementVar,OccupierVar)
                    ;
                    CurrReport.CREATETOTALS(TaxableAmount,Employee."Cumm. PAYE",InsuranceRelief,Relief);
                end;

                trigger OnAfterGetRecord()
                begin

                     TaxableAmount:=0;
                     "30PerPension":=0;
                     PensionLimit:=0;
                     RetirementVar:=0;
                     OccupierVar:=0;
                     TaxableAmount:=0;
                     InsuranceRelief:=0;
                     RetiremntConEmployer:=0;
                     Relief:=0;



                     IF Employee."Pays tax?" THEN
                     BEGIN
                      Employee.SETRANGE("Pay Period Filter","Payroll PeriodX"."Starting Date");
                      Employee.CALCFIELDS("Taxable Allowance","Tax Deductible Amount","Total Allowances",Employee."Cumm. PAYE");
                      Employee.CALCFIELDS(Employee."Taxable Allowance","Tax Deductible Amount",Employee."Taxable Income");
                     Employee.CALCFIELDS("Total Allowances","Total Deductions",Employee."Retirement Contribution");
                     Employee.CALCFIELDS("Total Savings",BfMpr);
                      Employee.CALCFIELDS(Basic,"Home Savings");
                     Employee.CALCFIELDS("Cumulative Quarters","Benefits-Non Cash","Owner Occupier","Non Cash Benefit");


                     END;
                     /*
                    //DIRECTORS PAYROLL
                    Directors.RESET;
                    Directors.SETRANGE("PIN Number",Employee."P.I.N");
                    //Directors.SETRANGE("Pay Period Filter",010720D,"Payroll PeriodX"."Starting Date");
                    Directors.SETRANGE("Pay Period Filter","Payroll PeriodX"."Starting Date");
                    IF Directors.FINDSET THEN BEGIN
                      IF "Payroll PeriodX"."Starting Date" >=  070120D THEN BEGIN
                       DirectorGross:=0;
                     DirectorPaye:=0;
                     DirectorTaxableAMount:=0;
                      Directors.CALCFIELDS("Total Allowances","Total Deductions","Taxable Income","Cumm. PAYE");
                      DirectorGross:=Directors."Total Allowances";
                      DirectorPaye:=Directors."Cumm. PAYE";
                      DirectorTaxableAMount:=Directors."Taxable Income";
                      //MESSAGE('%1,%2 ',DirectorGross,"Payroll PeriodX"."Starting Date");
                      END;
                      END;
                      */

                    BenefitsVar:=Employee."Benefits-Non Cash";
                     "30PerPension":=30/100* Employee.Basic;
                     //"30PerPension":=30/100* (Employee."Total Allowances"+BenefitsVar+DirectorGross);
                     PensionLimit:=20000;

                      AssMatrix.RESET;
                      AssMatrix.SETRANGE(AssMatrix.Type,AssMatrix.Type::Deduction);
                      AssMatrix.SETRANGE(AssMatrix."Employee No",Employee."No.");
                      AssMatrix.SETRANGE(AssMatrix."Payroll Period","Starting Date");
                      AssMatrix.SETRANGE(AssMatrix.Retirement,TRUE);
                      IF AssMatrix.FIND('-') THEN BEGIN
                        REPEAT
                          RetiremntConEmployer:=RetiremntConEmployer+ABS(AssMatrix."Employer Amount");
                          RetirementVar:=ABS(Employee."Retirement Contribution") + RetiremntConEmployer - 200;
                        UNTIL AssMatrix.NEXT=0;
                      END;


                     TaxableAmount:=Employee."Taxable Income"+DirectorTaxableAMount;
                      IF TaxableAmount<=0 THEN
                       PensionLimit:=0;




                    //MESSAGE('%1',Employee."Total Deductions");
                    // Get Owner Occupier

                    Earn.RESET;
                    Earn.SETCURRENTKEY(Earn."Earning Type");
                    Earn.SETRANGE(Earn."Earning Type",Earn."Earning Type"::"Owner Occupier");
                    IF Earn.FIND('-') THEN BEGIN
                      AssMatrix.RESET;
                      AssMatrix.SETRANGE(AssMatrix.Type,AssMatrix.Type::Payment);
                      AssMatrix.SETRANGE(AssMatrix."Employee No",Employee."No.");
                      AssMatrix.SETRANGE(AssMatrix."Payroll Period","Starting Date");
                      AssMatrix.SETRANGE(Code,Earn.Code);
                      IF AssMatrix.FIND('-') THEN
                       OccupierVar:=AssMatrix.Amount;
                    END;

                    // Get Personal Relief

                    Earn.RESET;
                    Earn.SETCURRENTKEY(Earn."Earning Type");
                    Earn.SETRANGE(Earn."Earning Type",Earn."Earning Type"::"Tax Relief");
                    IF Earn.FIND('-') THEN BEGIN
                      AssMatrix.RESET;
                      AssMatrix.SETRANGE(AssMatrix.Type,AssMatrix.Type::Payment);
                      AssMatrix.SETRANGE(AssMatrix."Employee No",Employee."No.");
                      AssMatrix.SETRANGE(AssMatrix."Payroll Period","Starting Date");
                      AssMatrix.SETRANGE(Code,Earn.Code);
                      IF AssMatrix.FIND('-') THEN
                       Relief:=AssMatrix.Amount;
                    END;

                    // Get Insurance Relief

                    Earn.RESET;
                    Earn.SETCURRENTKEY(Earn."Earning Type");
                    Earn.SETRANGE(Earn."Earning Type",Earn."Earning Type"::"Insurance Relief");
                    //Earn.SETRANGE(Earn.Code,'SP15');
                    IF Earn.FIND('-') THEN BEGIN
                      AssMatrix.RESET;
                      AssMatrix.SETRANGE(AssMatrix.Type,AssMatrix.Type::Payment);
                      AssMatrix.SETRANGE(AssMatrix."Employee No",Employee."No.");
                      AssMatrix.SETRANGE(AssMatrix."Payroll Period","Starting Date");
                      AssMatrix.SETRANGE(Code,Earn.Code);
                      IF AssMatrix.FIND('-') THEN
                        InsuranceRelief:=AssMatrix.Amount;
                    END;
                    //Ushindi...Get Non-Cash Benefits


                    Earn.RESET;
                    Earn.SETCURRENTKEY(Earn."Earning Type");
                    //Earn.SETRANGE(Earn."Earning Type",Earn."Earning Type"::"Insurance Relief");
                    Earn.SETRANGE(Earn.Code,'E009');
                    IF Earn.FIND('-') THEN BEGIN
                      AssMatrix.RESET;
                      AssMatrix.SETRANGE(AssMatrix.Type,AssMatrix.Type::Payment);
                      AssMatrix.SETRANGE(AssMatrix."Employee No",Employee."No.");
                      AssMatrix.SETRANGE(AssMatrix."Payroll Period","Starting Date");
                      AssMatrix.SETRANGE(Code,Earn.Code);
                      IF AssMatrix.FIND('-') THEN
                       BenefitsVar:=AssMatrix.Amount;
                    END;


                    /*****Calculate the totals*******************************/
                     TotBasic:=TotBasic+Employee."Total Allowances";
                     //TotNonQuarter:=TotQuarter+Employee."Total Allowances";
                     //TotQuarter:=TotQuarter+QuartersVar;
                    // TotGross:=TotGross+Employee."Cumm. Basic Pay"+Employee."Taxable Allowance"+QuartersVar+BenefitsVar;
                     TotPercentage:=TotPercentage + ((30/100)* (Employee."Cumm. Basic Pay"+Employee."Total Allowances"+
                    QuartersVar
                       +BenefitsVar));
                     TotActual:=TotActual+RetirementVar;
                     TotFixed:=TotFixed+PensionLimit;
                     TotTaxable:=TotTaxable+TaxableAmount;
                     TotTax:=TotTax+IncomeTax;
                     TotRelief:=TotRelief+Relief;
                     TotPAYE:=TotPAYE+PAYE;
                     grandPAYE:=grandPAYE+PAYE;
                     TotOcc:=TotOcc+ABS(OccupierVar);
                     //TotRet:=TotRet+ABS(DefinedContrMin)+ABS(OccupierVar);
                     TaxablePound:=TaxableAmount/20;
                     TaxablePound:=ROUND(TaxablePound,1,'<');
                     TotPound:=TotPound+TaxablePound;
                     TotalBenefits:=TotalBenefits+BenefitsVar;
                     DefinedContrMin:=RetirementVar;

                      //Ushindi.....If minimum exceeds 20k, then lowest should be 20k
                      IF  ABS(DefinedContrMin)<PensionLimit
                       THEN  BEGIN

                       DefinedContrMin:=ABS(RetirementVar)+ABS(OccupierVar);
                       /*IF DefinedContrMin >PensionLimit THEN
                       DefinedContrMin:=PensionLimit*/
                       END
                       ELSE
                       DefinedContrMin:=ABS(PensionLimit)+ABS(OccupierVar);


                     NoOfMonths:=NoOfMonths+1;
                    TotRet:=TotRet+ABS(DefinedContrMin)+ABS(OccupierVar);
                end;
            }
            dataitem(EarningsX; EarningsX)
            {
                DataItemTableView = sorting(Code);
                DataItemLink = "Employee Filter" = field("No.");
                dataitem("Company Information"; "Company Information")
                {
                    column(VATRegistrationNo_CompanyInformation; "Company Information"."VAT Registration No.")
                    {
                    }
                    column(PinNo_CompanyInformation; "Company Information"."Pin No")
                    {
                    }
                }

                trigger OnPreDataItem()
                begin

                    EarningsX.SETRANGE(EarningsX."Non-Cash Benefit",TRUE);
                    EarningsX.SETRANGE(EarningsX.Taxable,TRUE);
                    EarningsX.SETRANGE("Pay Period Filter",StringDate,EndDate);
                end;

                trigger OnAfterGetRecord()
                begin

                    EarningsX.CALCFIELDS(EarningsX."Total Amount",EarningsX.Counter,EarningsX.NoOfUnits);
                    EmployeeBenefits:=EmployeeBenefits+EarningsX."Total Amount";

                    IF EarningsX.Counter<>0 THEN
                    Numb:=EarningsX.NoOfUnits/EarningsX.Counter;
                end;

                trigger OnPostDataItem()
                begin
                    EmployeeBenefits:=0;
                end;
            }

            trigger OnPreDataItem()
            begin

                IF StringDate=0D THEN
                  StringDate:=Employee.GETRANGEMIN("Date Filter");
                IF EndDate=0D THEN
                  EndDate:=Employee.GETRANGEMAX("Date Filter");
                  //MESSAGE('startdate %1', StringDate);
                  //MESSAGE('endDatedate %1',EndDate);

                 TheYear:=DATE2DMY(EndDate,3);

                 CompanyInfo.CALCFIELDS(CompanyInfo.RubberStamp);

                   /* IF (StringDate=0D) OR (EndDate=0D) THEN
                  ERROR('Please specify the correct period on the option of the request form');
                  */
                  Employee.SETFILTER("Home Ownership Status",'<>%1', Employee."Home Ownership Status"::"Home Savings");
                CUser:=USERID;
            end;

            trigger OnAfterGetRecord()
            begin

                   TotBasic:=0;
                   TotNonQuarter:=0;
                   TotQuarter:=0;
                   TotGross:=0;
                   TotPercentage:=0;
                   TotActual:=0;
                   TotFixed:=0;
                   TotTaxable:=0;
                   TotTax:=0;
                   TotRelief:=0;
                   TotPAYE:=0;
                   NoOfMonths:=0;
                   TotalBenefits:=0;
                   TotOcc:=0;
                   TotRet:=0;
                   TotPound:=0;
                   grandPAYE:=0;
                   "Total Quarters":=0;
                   Company.GET;
                   CoPin:=Company."VAT Registration No.";

                /*IF StringDate=0D THEN
                  StringDate:=Employee.GETRANGEMAX("Date Filter");
                IF EndDate=0D THEN
                  EndDate:=Employee.GETRANGEMIN("Date Filter");

                TheYear:=DATE2DMY(EndDate,3);
                */
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(Content)
            {
                group(Control1000000003)
                {
                    Caption = 'Options';
                    field(StringDate; StringDate)
                    {
                        Caption = 'Start Date';
                    }
                    field(EndDate; EndDate)
                    {
                        Caption = 'End Date';
                        OptionCaption = 'Due Date,Posting Date,Document Date';
                    }
                }
            }
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/P9AReport.rdlc';
        }
    }

    var
        TaxableAmount: Decimal;
        AmountRemaining: Decimal;
        IncomeTax: Decimal;
        TotBasic: Decimal;
        TotNonQuarter: Decimal;
        TotQuarter: Decimal;
        TotGross: Decimal;
        TotPercentage: Decimal;
        TotActual: Decimal;
        TotFixed: Decimal;
        TotTaxable: Decimal;
        TotTax: Decimal;
        TotRelief: Decimal;
        TotPAYE: Decimal;
        TaxablePound: Decimal;
        TotPound: Decimal;
        TotalBenefits: Decimal;
        EmployeeBenefits: Decimal;
        NoOfMonths: Integer;
        NoOfUnits: Integer;
        Numb: Decimal;
        DefinedContrMin: Decimal;
        HRSetup: Record "Human Resources Setup";
        ExcessRetirement: Decimal;
        HseLimit: Decimal;
        BenefitsVar: Decimal;
        QuartersVar: Decimal;
        OccupierVar: Decimal;
        RetirementVar: Decimal;
        PensionLimit: Decimal;
        Relief: Decimal;
        PAYE: Decimal;
        StringDate: Date;
        EndDate: Date;
        TotOcc: Decimal;
        TotRet: Decimal;
        Company: Record "Company Information";
        CoPin: Text[30];
        grandPAYE: Decimal;
        TaxCode: Code[10];
        retirecontribution: Decimal;
        CompRec: Record "Human Resources Setup";
        "30PerPension": Decimal;
        Earn: Record EarningsX;
        AssMatrix: Record "Assignment Matrix-X";
        InsuranceRelief: Decimal;
        GetGroup: Codeunit Payroll3;
        GroupCode: Code[50];
        CUser: Code[50];
        CompanyInfo: Record "Company Information";
        TheYear: Integer;
        GCOntrib: Decimal;
        Directors: Record Vendor;
        DirectorGross: Decimal;
        DirectorTaxableAMount: Decimal;
        DirectorPaye: Decimal;
        RetiremntConEmployer: Decimal;

    procedure GetTaxBracket(var TaxableAmount: Decimal)
    var
        TaxTable: Record BracketsX;
        TotalTax: Decimal;
        Tax: Decimal;
        EndTax: Boolean;
    begin
        AmountRemaining:=TaxableAmount;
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
        TotalTax:=PayrollRounding(TotalTax);
        IncomeTax:=-TotalTax;
        IF NOT Employee."Pays tax?" THEN
        IncomeTax:=0;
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
}

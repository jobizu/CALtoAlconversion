report 69039 "DIR P9 Report1"
{
    PreviewMode = PrintLayout;
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Vendor; Vendor)
        {
            DataItemTableView = where("Vendor Type" = filter(Director));
            RequestFilterFields = "No.", "Vendor Type";
            column(No_Employee; Vendor."No.")
            {
            }
            column(FirstName_Employee; Vendor.Name)
            {
            }
            column(MiddleName_Employee; Vendor.Name)
            {
            }
            column(LastName_Employee; Vendor.Name)
            {
            }
            column(CompanyPIN; CoPin)
            {
            }
            column(CompanyName; Company.Name)
            {
            }
            column(EmpPIN; Vendor."PIN Number")
            {
            }
            column(TheYear; TheYear)
            {
            }
            column(RubberStamp; CompanyInfo.RubberStamp)
            {
            }
            dataitem("Directorsl PeriodX"; "Directorsl PeriodX")
            {
                DataItemTableView = sorting("Starting Date") order(ascending);
                column(Name_PayrollPeriodX; "Directorsl PeriodX".Name)
                {
                }
                column(TotalAllowances; Vendor."Total Allowances")
                {
                }
                column(BenefitsVar; BenefitsVar)
                {
                }
                column(QuartersVar; QuartersVar)
                {
                }
                column(ThirtyPerPension; "30PerPension")
                {
                }
                column(RetirementVar; RetirementVar)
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
                column(PAYE; ABS(Vendor."Cumm. PAYE"))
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

                      "Directorsl PeriodX".SETRANGE("Directorsl PeriodX"."Starting Date",StringDate,EndDate);
                    CurrReport.CREATETOTALS(Vendor."Total Allowances",BenefitsVar,QuartersVar,"30PerPension",PensionLimit,RetirementVar,OccupierVar)
                    ;
                    CurrReport.CREATETOTALS(TaxableAmount,Vendor."Cumm. PAYE",InsuranceRelief,Relief);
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
                     Relief:=0;

                     IF Vendor."Pays tax" THEN
                     BEGIN
                      Vendor.SETRANGE("Pay Period Filter","Directorsl PeriodX"."Starting Date");
                      Vendor.CALCFIELDS("Taxable Income","Total Allowances",Vendor."Cumm. PAYE","Total Deductions","Director Taxable Income");
                       END;

                     //"30PerPension":=30/100* Vendor."Director Taxable Income";
                    // PensionLimit:=20000;
                     TaxableAmount:=Vendor."Director Taxable Income";






                    /*****Calculate the totals*******************************/
                     TotBasic:=TotBasic+Vendor."Total Allowances";
                     //TotNonQuarter:=TotQuarter+Vendor."Total Allowances";
                     //TotQuarter:=TotQuarter+QuartersVar;
                    // TotGross:=TotGross+Vendor."Cumm. Basic Pay"+Vendor."Taxable Allowance"+QuartersVar+BenefitsVar;
                     TotPercentage:=TotPercentage + ((30/100)* (Vendor."Director Taxable Income"+Vendor."Total Allowances"+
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
                      IF  DefinedContrMin>PensionLimit
                       THEN   DefinedContrMin:=PensionLimit;


                     NoOfMonths:=NoOfMonths+1;
                    TotRet:=TotRet+ABS(DefinedContrMin)+ABS(OccupierVar);
                end;
            }
            dataitem("Directors Earnings"; "Directors Earnings")
            {
                DataItemTableView = sorting(Code);
                DataItemLink = Code = field("No.");

                trigger OnPreDataItem()
                begin

                    "Directors Earnings".SETRANGE("Directors Earnings"."Non-Cash Benefit",TRUE);
                    "Directors Earnings".SETRANGE("Directors Earnings".Taxable,TRUE);
                    "Directors Earnings".SETRANGE("Pay Period Filter",StringDate,EndDate);
                end;

                trigger OnAfterGetRecord()
                begin

                    "Directors Earnings".CALCFIELDS("Directors Earnings"."Total Amount");
                    EmployeeBenefits:=EmployeeBenefits+"Directors Earnings"."Total Amount";
                end;

                trigger OnPostDataItem()
                begin
                    EmployeeBenefits:=0;
                end;
            }

            trigger OnPreDataItem()
            begin
                   CompanyInfo.GET;
                   CompanyInfo.CALCFIELDS(CompanyInfo.RubberStamp);
                   CoPin:=CompanyInfo."VAT Registration No.";


                   /* IF (StringDate=0D) OR (EndDate=0D) THEN
                  ERROR('Please specify the correct period on the option of the request form');
                  */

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
                   //"Total Quarters":=0;
                   Company.GET;


                IF StringDate=0D THEN
                  StringDate:=Vendor.GETRANGEMAX("Date Filter");
                IF EndDate=0D THEN
                  EndDate:=Vendor.GETRANGEMIN("Date Filter");

                TheYear:=DATE2DMY(EndDate,3);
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
            LayoutFile = './src/Report/Layouts/DIRP9Report1.rdlc';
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
        Earn: Record "Directors Earnings";
        AssMatrix: Record "Director Ledger Entry";
        InsuranceRelief: Decimal;
        GetGroup: Codeunit Payroll3;
        GroupCode: Code[50];
        CUser: Code[50];
        CompanyInfo: Record "Company Information";
        TheYear: Integer;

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
        IF NOT Vendor."Pays tax" THEN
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

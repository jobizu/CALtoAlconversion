report 69021 "BoardP9 Report"
{
    PreviewMode = PrintLayout;
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Vendor; Vendor)
        {
            RequestFilterFields = "No.";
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
                    CurrReport.CREATETOTALS(Board."Total Allowances",BenefitsVar,QuartersVar,"30PerPension",PensionLimit,RetirementVar,OccupierVar);
                    CurrReport.CREATETOTALS(TaxableAmount,Board."Cumm. PAYE",InsuranceRelief,Relief);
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
                    Board.SETRANGE("No.",Vendor."No.");
                    IF Board.FINDSET THEN BEGIN
                     IF Board."Pays tax" THEN
                      Board.SETFILTER("Pay Period Filter",'%1..%2',StringDate,EndDate);
                      Board.CALCFIELDS("Taxable Income","Total Allowances",Board."Cumm. PAYE");
                      Board.CALCFIELDS("Total Allowances","Total Deductions");
                      TaxableAmount:=Board."Total Allowances";

                     END;



                      // BC29: The table of AssMatrix is missing
                      // AssMatrix.RESET;
                      // AssMatrix.SETRANGE(AssMatrix.Type,AssMatrix.Type::"1");
                      // AssMatrix.SETRANGE(AssMatrix."Director No",Board."No.");
                      // AssMatrix.SETRANGE(AssMatrix."Payroll Period","Starting Date");

                      // IF AssMatrix.FIND('-') THEN BEGIN
                      // REPEAT
                       // RetirementVar:=RetirementVar+ABS(AssMatrix.Amount);
                    // UNTIL AssMatrix.NEXT=0;
                    // END;



                    /*****Calculate the totals*******************************/
                     TotBasic:=TotBasic+Board."Total Allowances";
                     TotTaxable:=TotTaxable+TaxableAmount;
                     TotTax:=TotTax+IncomeTax;
                     TotRelief:=TotRelief+Relief;
                     Board.CALCFIELDS("Cumm. PAYE");
                     TotPAYE:=Board."Cumm. PAYE";
                     TaxablePound:=ROUND(TaxablePound,1,'<');
                     TotPound:=TotPound+TaxablePound;

                     NoOfMonths:=NoOfMonths+1;
                    TotRet:=TotRet+ABS(DefinedContrMin)+ABS(OccupierVar);
                end;
            }
            dataitem("Directors Earnings"; "Directors Earnings")
            {
                DataItemTableView = sorting(Code);
                DataItemLink = "Director Filter" = field("No.");

                trigger OnAfterGetRecord()
                begin

                    EarningsX.CALCFIELDS(EarningsX."Total Amount",EarningsX.Counter,EarningsX."No of Entries");
                    EmployeeBenefits:=EmployeeBenefits+EarningsX."Total Amount";

                    IF EarningsX.Counter<>0 THEN
                    Numb:=EarningsX."No of Entries"/EarningsX.Counter;
                end;

                trigger OnPostDataItem()
                begin
                    EmployeeBenefits:=0;
                end;
            }

            trigger OnPreDataItem()
            begin

                   CompanyInfo.CALCFIELDS(CompanyInfo.RubberStamp);

                    IF (StringDate=0D) OR (EndDate=0D) THEN
                  ERROR('Please specify the correct period on the option of the request form');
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

                   Company.GET;
                   CoPin:=Company."Giro No.";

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
            LayoutFile = './src/Report/Layouts/BoardP9Report.rdlc';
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
        // BC29: Table 'Missing Table 69055' is missing
        // AssMatrix: Record "Missing Table 69055";
        InsuranceRelief: Decimal;
        GetGroup: Codeunit Payroll3;
        GroupCode: Code[50];
        CUser: Code[50];
        CompanyInfo: Record "Company Information";
        TheYear: Integer;
        Board: Record Vendor;
        EarningsX: Record "Directors Earnings";

    procedure GetTaxBracket(var TaxableAmount: Decimal)
    var
        TaxTable: Record BracketsX;
        TotalTax: Decimal;
        Tax: Decimal;
        EndTax: Boolean;
    begin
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

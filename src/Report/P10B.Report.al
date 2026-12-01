report 69022 P10B
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("Loans transactionsX"; "Loans transactionsX")
        {
            RequestFilterFields = Code;
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY,0,4))
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PAGENO)
            {
            }
            column(USERID; USERID)
            {
            }
            column(Year; Year)
            {
            }
            column(Loans_transactionsX_Code; Code)
            {
            }
            column(Loans_transactionsX_Name; Name)
            {
            }
            column(Loans_transactionsX_Employee; Employee)
            {
            }
            column(Loans_transactionsX__Loan_Amount_; "Loan Amount")
            {
            }
            column(Loans_transactionsX__Interest_Rate_; "Interest Rate")
            {
            }
            column(FRINGE_BENEFIT_TAX_REPORT_P10BCaption; FRINGE_BENEFIT_TAX_REPORT_P10BCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(PERIODCaption; PERIODCaptionLbl)
            {
            }
            column(UserCaption; UserCaptionLbl)
            {
            }
            column(Loans_transactionsX_EmployeeCaption; FIELDCAPTION(Employee))
            {
            }
            column(Loans_transactionsX__Loan_Amount_Caption; FIELDCAPTION("Loan Amount"))
            {
            }
            column(Interest_Rate__Caption; Interest_Rate__CaptionLbl)
            {
            }
            column(Tax_PayableCaption; Tax_PayableCaptionLbl)
            {
            }
            column(Loan_BalanceCaption; Loan_BalanceCaptionLbl)
            {
            }
            column(Loans_transactionsX_CodeCaption; FIELDCAPTION(Code))
            {
            }
            column(Loans_transactionsX_NameCaption; FIELDCAPTION(Name))
            {
            }
            column(Market_Interest_Rate__Caption; Market_Interest_Rate__CaptionLbl)
            {
            }
            dataitem("Payroll PeriodX"; "Payroll PeriodX")
            {
                RequestFilterFields = "Starting Date";
                column(Payroll_PeriodX_Name; Name)
                {
                }
                column(Payroll_PeriodX__Market_Interest_Rate___; "Market Interest Rate %")
                {
                }
                column(Loans_transactionsX___Interest_Rate_; "Loans transactionsX"."Interest Rate")
                {
                }
                column(TaxPayable; TaxPayable)
                {
                }
                column(Outstanding; Outstanding)
                {
                }
                column(TotTaxpayable; TotTaxpayable)
                {
                }
                column(Payroll_PeriodX_Starting_Date; "Starting Date")
                {
                }

                trigger OnPreDataItem()
                begin
                    "Payroll PeriodX".SETRANGE("Payroll PeriodX"."Close Pay",TRUE);
                end;

                trigger OnAfterGetRecord()
                begin
                    "Loans transactionsX".SETRANGE("Loans transactionsX"."Date Filter",0D,"Payroll PeriodX"."Starting Date");
                    "Loans transactionsX".CALCFIELDS("Loans transactionsX"."Amount Paid");
                     Outstanding:="Loans transactionsX"."Loan Amount"+"Loans transactionsX"."Amount Paid";
                     TaxPayable:=Outstanding*(("Payroll PeriodX"."Market Interest Rate %" -"Loans transactionsX"."Interest Rate")*
                     HRSetup."Holiday overtime rate"/12000);
                     TaxPayable:=PayrollRounding(TaxPayable);
                     TotTaxpayable:=TotTaxpayable+TaxPayable;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                TotTaxpayable:=0;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/P10B.rdlc';
        }
    }

    var
        TaxPayable: Decimal;
        Outstanding: Decimal;
        HRSetup: Record "Human Resources Setup";
        TotTaxpayable: Decimal;
        BeginDate: Date;
        Year: Integer;
        FRINGE_BENEFIT_TAX_REPORT_P10BCaptionLbl: Label 'FRINGE BENEFIT TAX REPORT P10B';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        PERIODCaptionLbl: Label 'PERIOD';
        UserCaptionLbl: Label 'User';
        Interest_Rate__CaptionLbl: Label 'Interest Rate %';
        Tax_PayableCaptionLbl: Label 'Tax Payable';
        Loan_BalanceCaptionLbl: Label 'Loan Balance';
        Market_Interest_Rate__CaptionLbl: Label 'Market Interest Rate %';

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

    trigger OnPreReport()
    begin
        BeginDate:="Payroll PeriodX".GETRANGEMIN("Payroll PeriodX"."Starting Date");
        Year:=DATE2DMY(BeginDate,3);
        HRSetup.GET;
    end;
}

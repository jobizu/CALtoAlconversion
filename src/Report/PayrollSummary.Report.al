report 69040 "Payroll Summary"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("Dimension Value"; "Dimension Value")
        {
            DataItemTableView = sorting("Dimension Code", Code) order(ascending) where("Dimension Code" = const('DEPARTMENT'));
            RequestFilterFields = "Pay Period Filter";
            column(Code_DimensionValue; "Dimension Value".Code)
            {
            }
            column(Name_DimensionValue; "Dimension Value".Name)
            {
            }
            column(DepName; DepName)
            {
            }
            column(DepTotals; DepTotals)
            {
            }
            column(GrossPay; GrossPay)
            {
            }
            column(Totalded; Totalded)
            {
            }
            column(NetPay; NetPay)
            {
            }
            column(PayPeriodtext1; PayPeriodtext1)
            {
            }
            dataitem(Integer; Integer)
            {
                DataItemTableView = sorting(Number) order(ascending) where(Number = const(1));
                column(CompanyInfoName; CompanyInfo.Name)
                {
                }
                column(CompanyInfoPicture; CompanyInfo.Picture)
                {
                }
            }

            trigger OnPreDataItem()
            begin
                PayPeriod:="Dimension Value".GETRANGEMIN("Pay Period Filter");
                "Dimension Value".SETRANGE("Dimension Value"."Dimension Code",'DEPARTMENT');
                //MESSAGE('%1',PayPeriod);

                IF PayPeriodX.GET(PayPeriod) THEN
                  PayPeriodtext1:=PayPeriodX.Name;
                 Year:=DATE2DMY(PayPeriod,3);
                 PayPeriodtext1:='PAYROLL SUMMARY '+UPPERCASE(PayPeriodtext1)+'-'+ FORMAT(Year);

                //Net Pay
                ///Calculate Gross pay
                EarnRec.RESET;
                EarnRec.SETRANGE(EarnRec."Earning Type",EarnRec."Earning Type"::"Normal Earning");
                EarnRec.SETRANGE(EarnRec."Non-Cash Benefit",FALSE);
                EarnRec.SETRANGE(EarnRec."Pay Period Filter",PayPeriod);
                //EarnRec.SETRANGE(EarnRec."Payroll Grouping Filter",EarnRec."Payroll Grouping Filter"::Management);

                IF EarnRec.FIND('-') THEN BEGIN
                REPEAT
                EarnRec.CALCFIELDS(EarnRec."Total Amount");
                GrossPay:=GrossPay+EarnRec."Total Amount";
                UNTIL EarnRec.NEXT=0;
                END;

                Ded.RESET;
                Ded.SETRANGE(Ded."Pay Period Filter",PayPeriod);
                //Ded.SETRANGE(Ded."Payroll Grouping Filter",Ded."Payroll Grouping Filter"::Management);
                IF Ded.FIND('-') THEN BEGIN
                REPEAT
                Ded.CALCFIELDS(Ded."Total Amount");
                Totalded:=Totalded+Ded."Total Amount";
                UNTIL Ded.NEXT=0;
                END;

                NetPay:=ABS(GrossPay+Totalded);

                //MESSAGE('%1',GrossPay);
                ///MESSAGE('%1',Totalded);


                //MESSAGE('%1',NetPay);
            end;

            trigger OnAfterGetRecord()
            begin
                DepTotals:=0;
                DepName:="Dimension Value".Code+' GROSS PAY';
                CompanyInfo.GET;
                CompanyInfo.CALCFIELDS(Picture);

                /*
                AssMatrix.RESET
                AssMatrix.SETRANGE(AssMatrix."Payroll Period",PayPeriod);
                AssMatrix.SETRANGE(AssMatrix."Department Code","Dimension Value".Code);
                AssMatrix.

                */


                EarnRec.RESET;
                EarnRec.SETRANGE(EarnRec."Earning Type",EarnRec."Earning Type"::"Normal Earning");
                EarnRec.SETRANGE(EarnRec."Non-Cash Benefit",FALSE);
                EarnRec.SETRANGE(EarnRec."Pay Period Filter",PayPeriod);
                EarnRec.SETRANGE(EarnRec."Department Filter","Dimension Value".Code);

                IF EarnRec.FIND('-') THEN BEGIN
                REPEAT
                EarnRec.CALCFIELDS(EarnRec."Total Amount");
                DepTotals:=DepTotals+EarnRec."Total Amount";
                TotalGross:=TotalGross+EarnRec."Total Amount";
                UNTIL EarnRec.NEXT=0;
                END;

                IF DepTotals=0 THEN
                CurrReport.SKIP;
            end;
        }
        dataitem(DeductionsX; DeductionsX)
        {
            column(Code_DeductionsX; DeductionsX.Code)
            {
            }
            column(Description_DeductionsX; DeductionsX.Description)
            {
            }
            column(DeductionTotals; DeductionTotals)
            {
            }

            trigger OnPreDataItem()
            begin
                DeductionsX.SETRANGE(DeductionsX."Pay Period Filter",PayPeriod);
            end;

            trigger OnAfterGetRecord()
            begin

                DeductionsX.CALCFIELDS(DeductionsX."Total Amount");
                DeductionTotals:=ABS(DeductionsX."Total Amount");
                //Totalded:=Totalded+DeductionsX."Total Amount";
            end;
        }
        dataitem(EarningsX; EarningsX)
        {
            column(Code_Earningsx; EarningsX.Code)
            {
            }
            column(Description_Earningsx; EarningsX.Description)
            {
            }
            column(EarningsTotals; EarningsTotals)
            {
            }

            trigger OnPreDataItem()
            begin
                EarningsX.SETRANGE(EarningsX."Pay Period Filter",PayPeriod);
            end;

            trigger OnAfterGetRecord()
            begin
                EarningsX.CALCFIELDS(EarningsX."Total Amount");
                EarningsTotals:=ABS(EarningsX."Total Amount");
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/PayrollSummary.rdlc';
        }
    }

    var
        DepName: Text[100];
        PayPeriod: Date;
        AssMatrix: Record "Assignment Matrix-X";
        EarnRec: Record EarningsX;
        DepTotals: Decimal;
        TotalGross: Decimal;
        DeductionTotals: Decimal;
        NetPay: Decimal;
        Totalded: Decimal;
        Ded: Record DeductionsX;
        GrossPay: Decimal;
        PayPeriodX: Record "Payroll PeriodX";
        Year: Integer;
        PayPeriodtext1: Text[100];
        HoldDate: Date;
        reportmonth: Integer;
        reportmonth2: Text[100];
        reportdate: Date;
        reportdate2: Integer;
        monthh: Text[100];
        filterr: Text[100];
        CompanyInfo: Record "Company Information";
        EarningsTotals: Decimal;
        Earn: Record EarningsX;
}

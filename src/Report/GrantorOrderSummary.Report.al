report 65005 "Grantor - Order Summary"
{
    Caption = 'Grantor - Order Summary';
    ApplicationArea = Basic, Suite;
    PreviewMode = PrintLayout;
    UsageCategory = ReportsAndAnalysis;
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Customer; Customer)
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "No.", "Search Name", "Customer Posting Group", "Currency Filter";
            column(CompanyName; COMPANYPROPERTY.DISPLAYNAME)
            {
            }
            column(PrintAmountsInLCY; PrintAmountsInLCY)
            {
            }
            column(CustFilter; TABLECAPTION + ': ' + CustFilter)
            {
            }
            column(CustFilter1; CustFilter)
            {
            }
            column(PeriodStartDate1; FORMAT(PeriodStartDate[1]))
            {
            }
            column(PeriodStartDate2; FORMAT(PeriodStartDate[2]))
            {
            }
            column(PeriodStartDate3; FORMAT(PeriodStartDate[3]))
            {
            }
            column(PeriodStartDate21; FORMAT(PeriodStartDate[2] - 1))
            {
            }
            column(PeriodStartDate31; FORMAT(PeriodStartDate[3] - 1))
            {
            }
            column(PeriodStartDate41; FORMAT(PeriodStartDate[4] - 1))
            {
            }
            column(SalesAmtOnOrderLCY1; SalesAmtOnOrderLCY[1])
            {
                AutoFormatType = 1;
            }
            column(SalesAmtOnOrderLCY2; SalesAmtOnOrderLCY[2])
            {
                AutoFormatType = 1;
            }
            column(SalesAmtOnOrderLCY3; SalesAmtOnOrderLCY[3])
            {
                AutoFormatType = 1;
            }
            column(SalesAmtOnOrderLCY4; SalesAmtOnOrderLCY[4])
            {
                AutoFormatType = 1;
            }
            column(SalesAmtOnOrderLCY5; SalesAmtOnOrderLCY[5])
            {
                AutoFormatType = 1;
            }
            column(SalesOrderAmountLCY; SalesOrderAmountLCY)
            {
                AutoFormatType = 1;
            }
            column(No_Cust; "No.")
            {
            }
            column(SalesLineCurrencyFilter; SalesLine."Currency Code")
            {
            }
            column(SalesOrderAmount; SalesOrderAmount)
            {
                AutoFormatType = 1;
                AutoFormatExpression = "Currency Code";
            }
            column(SalesAmtOnOrder5; SalesAmtOnOrder[5])
            {
                AutoFormatType = 1;
                AutoFormatExpression = "Currency Code";
            }
            column(SalesAmtOnOrder4; SalesAmtOnOrder[4])
            {
                AutoFormatType = 1;
                AutoFormatExpression = "Currency Code";
            }
            column(SalesAmtOnOrder3; SalesAmtOnOrder[3])
            {
                AutoFormatType = 1;
                AutoFormatExpression = "Currency Code";
            }
            column(SalesAmtOnOrder2; SalesAmtOnOrder[2])
            {
                AutoFormatType = 1;
                AutoFormatExpression = "Currency Code";
            }
            column(SalesAmtOnOrder1; SalesAmtOnOrder[1])
            {
                AutoFormatType = 1;
                AutoFormatExpression = "Currency Code";
            }
            column(TotalSalesAmtOnOrder; TotalSalesAmtOnOrder)
            {
            }
            column(TotalSalesAmtOnOrderLCY; TotalSalesAmtOnOrderLCY)
            {
            }
            column(Name_Cust; Name)
            {
                IncludeCaption = true;
            }
            column(CustomerOrderSummaryCaption; CustomerOrderSummaryCaptionLbl)
            {
            }
            column(PageNoCaption; PageNoCaptionLbl)
            {
            }
            column(AllamountsareinLCYCaption; AllamountsareinLCYCaptionLbl)
            {
            }
            column(OutstandingOrdersCaption; OutstandingOrdersCaptionLbl)
            {
            }
            column(CustomerNoCaption; CustomerNoCaptionLbl)
            {
            }
            column(CustomerNameCaption; CustomerNameCap)
            {
            }
            column(BeforeCaption; BeforeCaptionLbl)
            {
            }
            column(AfterCaption; AfterCaptionLbl)
            {
            }
            column(TotalCaption; TotalCaptionLbl)
            {
            }
            column(TotalLCYCaption; TotalLCYCaptionLbl)
            {
            }

            trigger OnAfterGetRecord()
            begin
                SalesLine.SETCURRENTKEY("Document Type","Bill-to Customer No.","Currency Code");
                SalesLine.SETRANGE("Document Type",SalesLine."Document Type"::Order);
                SalesLine.SETFILTER("Outstanding Quantity",'<>%1',0);
                SalesLine.SETRANGE("Bill-to Customer No.","No.");
                SalesLine.SETFILTER("Shortcut Dimension 1 Code","Global Dimension 1 Filter");
                SalesLine.SETFILTER("Shortcut Dimension 2 Code","Global Dimension 2 Filter");
                SalesLine.SETFILTER("Currency Code",GETFILTER("Currency Filter"));

                FOR PeriodNo := 1 TO 5 DO BEGIN
                  SalesAmtOnOrder[PeriodNo] := 0;
                  SalesAmtOnOrderLCY[PeriodNo] := 0;
                END;
                TotalSalesAmtOnOrder := 0;
                TotalSalesAmtOnOrderLCY := 0;

                IF SalesLine.FINDSET THEN
                  REPEAT
                    PeriodNo := 1;
                    WHILE SalesLine."Shipment Date" >= PeriodStartDate[PeriodNo] DO
                      PeriodNo := PeriodNo + 1;

                    Currency.InitRoundingPrecision;
                    IF SalesLine."VAT Calculation Type" IN
                       [SalesLine."VAT Calculation Type"::"Normal VAT",SalesLine."VAT Calculation Type"::"Reverse Charge VAT"]
                    THEN
                      SalesOrderAmount :=
                        ROUND(
                          (SalesLine.Amount + SalesLine."VAT Base Amount" * SalesLine."VAT %" / 100) * SalesLine."Outstanding Quantity" /
                          SalesLine.Quantity / (1 + SalesLine."VAT %" / 100),
                          Currency."Amount Rounding Precision")
                    ELSE
                      SalesOrderAmount :=
                        ROUND(
                          SalesLine."Outstanding Amount" / (1 + SalesLine."VAT %" / 100),
                          Currency."Amount Rounding Precision");
                    SalesOrderAmountLCY := SalesOrderAmount;
                    IF SalesLine."Currency Code" <> '' THEN BEGIN
                      SalesHeader.GET(SalesLine."Document Type",SalesLine."Document No.");
                      IF SalesHeader."Currency Factor" <> 0 THEN
                        SalesOrderAmountLCY :=
                          ROUND(
                            CurrExchRate.ExchangeAmtFCYToLCY(
                              WORKDATE,SalesLine."Currency Code",SalesOrderAmount,
                              SalesHeader."Currency Factor"));
                    END;

                    SalesAmtOnOrder[PeriodNo] := SalesAmtOnOrder[PeriodNo] + SalesOrderAmount;
                    SalesAmtOnOrderLCY[PeriodNo] := SalesAmtOnOrderLCY[PeriodNo] + SalesOrderAmountLCY;
                  UNTIL SalesLine.NEXT = 0
                ELSE
                  CurrReport.SKIP;

                FOR PeriodNo := 1 TO 5 DO BEGIN
                  TotalSalesAmtOnOrder += SalesAmtOnOrder[PeriodNo];
                  TotalSalesAmtOnOrderLCY += SalesAmtOnOrderLCY[PeriodNo];
                END;
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(Content)
            {
                group(Control3)
                {
                    Caption = 'Options';
                    field(ShwAmtinLCY; PrintAmountsInLCY)
                    {
                        Caption = 'Show Amounts in LCY';
                        ToolTip = 'Specifies if the reported amounts are shown in the local currency.';
                        ApplicationArea = Basic, Suite;
                    }
                    field(StartingDate; PeriodStartDate[1])
                    {
                        Caption = 'Starting Date';
                        ToolTip = 'Specifies the date from which the report or batch job processes information.';
                        ApplicationArea = Basic, Suite;
                        NotBlank = true;
                    }
                }
            }
        }

        trigger OnOpenPage()
        begin
            IF PeriodStartDate[1] = 0D THEN
              PeriodStartDate[1] := WORKDATE;
        end;
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/GrantorOrderSummary.rdlc';
        }
    }

    var
        FormatDocumentBC29: Codeunit "Format Document";
        CurrExchRate: Record "Currency Exchange Rate";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Currency: Record Currency;
        CustFilter: Text;
        SalesOrderAmount: Decimal;
        SalesOrderAmountLCY: Decimal;
        PeriodStartDate: array[5] of Date;
        SalesAmtOnOrderLCY: array[5] of Decimal;
        PrintAmountsInLCY: Boolean;
        PeriodNo: Integer;
        SalesAmtOnOrder: array[5] of Decimal;
        i: Integer;
        CustomerOrderSummaryCaptionLbl: Label 'Customer - Order Summary';
        PageNoCaptionLbl: Label 'Page';
        AllamountsareinLCYCaptionLbl: Label 'All amounts are in LCY';
        OutstandingOrdersCaptionLbl: Label 'Outstanding Orders';
        CustomerNoCaptionLbl: Label 'Customer No.';
        CustomerNameCap: Label 'Name';
        BeforeCaptionLbl: Label '...before';
        AfterCaptionLbl: Label 'after...';
        TotalCaptionLbl: Label 'Total';
        TotalLCYCaptionLbl: Label 'Total (LCY)';
        TotalSalesAmtOnOrder: Decimal;
        TotalSalesAmtOnOrderLCY: Decimal;

    procedure InitializeRequest(StartingDate: Date; ShowAmountInLCY: Boolean)
    begin
        PeriodStartDate[1] := StartingDate;
        PrintAmountsInLCY := ShowAmountInLCY;
    end;

    trigger OnPreReport()
    var
        CaptionManagement: Codeunit "Caption Class";
    begin
        CustFilter := FormatDocumentBC29.GetRecordFiltersWithCaptions(Customer);
        IF NOT PrintAmountsInLCY THEN BEGIN
          Currency.SETFILTER(Code,Customer.GETFILTER("Currency Filter"));
          IF Currency.COUNT = 1 THEN
            Currency.FINDFIRST;
        END;
        FOR i := 1 TO 3 DO
          PeriodStartDate[i + 1] := CALCDATE('<1M>',PeriodStartDate[i]);
        PeriodStartDate[5] := DMY2DATE(31,12,9999);
    end;
}

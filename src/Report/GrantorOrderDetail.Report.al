report 65006 "Grantor - Order Detail"
{
    Caption = 'Grantor - Order Detail';
    ApplicationArea = Basic, Suite;
    PreviewMode = PrintLayout;
    UsageCategory = ReportsAndAnalysis;
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Customer; Customer)
        {
            PrintOnlyIfDetail = true;
            RequestFilterFields = "No.", "Search Name", Priority;
            column(ShipmentPeriodDate; STRSUBSTNO(Text000,PeriodText))
            {
            }
            column(CompanyName; COMPANYPROPERTY.DISPLAYNAME)
            {
            }
            column(PrintAmountsInLCY; PrintAmountsInLCY)
            {
            }
            column(CustTableCapCustFilter; TABLECAPTION + ': ' + CustFilter)
            {
            }
            column(CustFilter; CustFilter)
            {
            }
            column(SalesOrderLineFilter; STRSUBSTNO(Text001,SalesLineFilter))
            {
            }
            column(SalesLineFilter; SalesLineFilter)
            {
            }
            column(No_Customer; "No.")
            {
                IncludeCaption = true;
            }
            column(Name_Customer; Name)
            {
            }
            column(PageGroupNo; PageGroupNo)
            {
            }
            column(CustOrderDetailCaption; CustOrderDetailCaptionLbl)
            {
            }
            column(PageCaption; PageCaptionLbl)
            {
            }
            column(AllAmtAreInLCYCaption; AllAmtAreInLCYCaptionLbl)
            {
            }
            column(ShipmentDateCaption; ShipmentDateCaptionLbl)
            {
            }
            column(QtyOnBackOrderCaption; QtyOnBackOrderCaptionLbl)
            {
            }
            column(OutstandingOrdersCaption; OutstandingOrdersCaptionLbl)
            {
            }
            dataitem("Sales Line"; "Sales Line")
            {
                DataItemTableView = sorting("Document Type", "Bill-to Customer No.", "Currency Code") where("Document Type" = const("Order"), "Outstanding Quantity" = filter(<> 0));
                RequestFilterHeading = 'Sales Order Line';
                RequestFilterFields = "Shipment Date";
                DataItemLink = "Bill-to Customer No." = field("No."), "Shortcut Dimension 1 Code" = field("Global Dimension 1 Filter"), "Shortcut Dimension 2 Code" = field("Global Dimension 2 Filter");
                column(SalesHeaderNo; SalesHeader."No.")
                {
                }
                column(SalesHeaderOrderDate; SalesHeader."Order Date")
                {
                }
                column(Description_SalesLine; Description)
                {
                    IncludeCaption = true;
                }
                column(No_SalesLine; "No.")
                {
                    IncludeCaption = true;
                }
                column(Type_SalesLine; Type)
                {
                    IncludeCaption = true;
                }
                column(ShipmentDate_SalesLine; FORMAT("Shipment Date"))
                {
                }
                column(Quantity_SalesLine; Quantity)
                {
                    IncludeCaption = true;
                }
                column(OutStandingQty_SalesLine; "Outstanding Quantity")
                {
                    IncludeCaption = true;
                }
                column(BackOrderQty; BackOrderQty)
                {
                    DecimalPlaces = 0 : 5;
                }
                column(UnitPrice_SalesLine; "Unit Price")
                {
                    IncludeCaption = true;
                    AutoFormatType = 2;
                    AutoFormatExpression = "Currency Code";
                }
                column(LineDiscAmt_SalesLine; "Line Discount Amount")
                {
                    IncludeCaption = true;
                }
                column(InvDiscAmt_SalesLine; "Inv. Discount Amount")
                {
                    IncludeCaption = true;
                    AutoFormatType = 2;
                    AutoFormatExpression = "Currency Code";
                }
                column(SalesOrderAmount; SalesOrderAmount)
                {
                    AutoFormatType = 1;
                    AutoFormatExpression = "Currency Code";
                }
                column(SalesHeaderCurrCode; SalesHeader."Currency Code")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    NewOrder := "Document No." <> SalesHeader."No.";
                    IF NewOrder THEN
                      SalesHeader.GET(1,"Document No.");
                    IF "Shipment Date" <= WORKDATE THEN
                      BackOrderQty := "Outstanding Quantity"
                    ELSE
                      BackOrderQty := 0;
                    Currency.InitRoundingPrecision;
                    IF "VAT Calculation Type" IN ["VAT Calculation Type"::"Normal VAT","VAT Calculation Type"::"Reverse Charge VAT"] THEN
                      SalesOrderAmount :=
                        ROUND(
                          (Amount + "VAT Base Amount" * "VAT %" / 100) * "Outstanding Quantity" / Quantity / (1 + "VAT %" / 100),
                          Currency."Amount Rounding Precision")
                    ELSE
                      SalesOrderAmount :=
                        ROUND(
                          "Outstanding Amount" / (1 + "VAT %" / 100),
                          Currency."Amount Rounding Precision");
                    SalesOrderAmountLCY := SalesOrderAmount;
                    IF SalesHeader."Currency Code" <> '' THEN BEGIN
                      IF SalesHeader."Currency Factor" <> 0 THEN
                        SalesOrderAmountLCY :=
                          ROUND(
                            CurrExchRate.ExchangeAmtFCYToLCY(
                              WORKDATE,SalesHeader."Currency Code",
                              SalesOrderAmountLCY,SalesHeader."Currency Factor"));
                      IF PrintAmountsInLCY THEN BEGIN
                        "Unit Price" :=
                          ROUND(
                            CurrExchRate.ExchangeAmtFCYToLCY(
                              WORKDATE,SalesHeader."Currency Code",
                              "Unit Price",SalesHeader."Currency Factor"));
                        SalesOrderAmount := SalesOrderAmountLCY;
                      END;
                    END;
                    IF SalesHeader."Prices Including VAT" THEN BEGIN
                      "Unit Price" := "Unit Price" / (1 + "VAT %" / 100);
                      "Inv. Discount Amount" := "Inv. Discount Amount" / (1 + "VAT %" / 100);
                    END;
                    "Inv. Discount Amount" := "Inv. Discount Amount" * "Outstanding Quantity" / Quantity;
                    CurrencyCode2 := SalesHeader."Currency Code";
                    IF PrintAmountsInLCY THEN
                      CurrencyCode2 := '';
                    CurrencyTotalBuffer.UpdateTotal(
                      CurrencyCode2,
                      SalesOrderAmount,
                      Counter1,
                      Counter1);
                end;
            }
            dataitem(Integer; Integer)
            {
                DataItemTableView = sorting(Number) where(Number = filter(1 ..));
                column(TotalAmt_CurrTotalBuff; CurrencyTotalBuffer."Total Amount")
                {
                    AutoFormatType = 1;
                    AutoFormatExpression = CurrencyTotalBuffer."Currency Code";
                }
                column(CurrCode_CurrTotalBuff; CurrencyTotalBuffer."Currency Code")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    IF Number = 1 THEN
                      OK := CurrencyTotalBuffer.FIND('-')
                    ELSE
                      OK := CurrencyTotalBuffer.NEXT <> 0;
                    IF NOT OK THEN
                      CurrReport.BREAK;

                    CurrencyTotalBuffer2.UpdateTotal(
                      CurrencyTotalBuffer."Currency Code",
                      CurrencyTotalBuffer."Total Amount",
                      Counter1,
                      Counter1);
                end;

                trigger OnPostDataItem()
                begin
                    CurrencyTotalBuffer.DELETEALL;
                end;
            }

            trigger OnPreDataItem()
            begin
                PageGroupNo := 1;
                CurrReport.NEWPAGEPERRECORD := PrintOnlyOnePerPage;
            end;

            trigger OnAfterGetRecord()
            begin
                IF PrintOnlyOnePerPage THEN
                  PageGroupNo := PageGroupNo + 1;
            end;
        }
        dataitem(Integer2; Integer)
        {
            DataItemTableView = sorting(Number) where(Number = filter(1 ..));
            column(TotalAmt_CurrTotalBuff2; CurrencyTotalBuffer2."Total Amount")
            {
                AutoFormatType = 1;
                AutoFormatExpression = CurrencyTotalBuffer2."Currency Code";
            }
            column(CurrCode_CurrTotalBuff2; CurrencyTotalBuffer2."Currency Code")
            {
            }
            column(TotalCaption; TotalCaptionLbl)
            {
            }

            trigger OnAfterGetRecord()
            begin
                IF Number = 1 THEN
                  OK := CurrencyTotalBuffer2.FIND('-')
                ELSE
                  OK := CurrencyTotalBuffer2.NEXT <> 0;
                IF NOT OK THEN
                  CurrReport.BREAK;
            end;

            trigger OnPostDataItem()
            begin
                CurrencyTotalBuffer2.DELETEALL;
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
                group(Control5)
                {
                    Caption = 'Options';
                    field(ShowAmountsInLCY; PrintAmountsInLCY)
                    {
                        Caption = 'Show Amounts in LCY';
                        ToolTip = 'Specifies if the reported amounts are shown in the local currency.';
                        ApplicationArea = Basic, Suite;
                    }
                    field(NewPagePerCustomer; PrintOnlyOnePerPage)
                    {
                        Caption = 'New Page per Customer';
                        ToolTip = 'Specifies if each customer''s information is printed on a new page if you have chosen two or more customers to be included in the report.';
                        ApplicationArea = Basic, Suite;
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
            LayoutFile = './src/Report/Layouts/GrantorOrderDetail.rdlc';
        }
    }

    labels
    {
        OrderNoCaption = 'Order No.';
    }

    var
        FormatDocumentBC29: Codeunit "Format Document";
        Text000: Label 'Shipment Date: %1';
        Text001: Label 'Sales Order Line: %1';
        CurrExchRate: Record "Currency Exchange Rate";
        CurrencyTotalBuffer: Record "Currency Total Buffer" temporary;
        CurrencyTotalBuffer2: Record "Currency Total Buffer" temporary;
        SalesHeader: Record "Sales Header";
        Currency: Record Currency;
        CustFilter: Text;
        SalesLineFilter: Text;
        SalesOrderAmount: Decimal;
        SalesOrderAmountLCY: Decimal;
        PrintAmountsInLCY: Boolean;
        PeriodText: Text;
        PrintOnlyOnePerPage: Boolean;
        BackOrderQty: Decimal;
        NewOrder: Boolean;
        OK: Boolean;
        Counter1: Integer;
        CurrencyCode2: Code[10];
        PageGroupNo: Integer;
        CustOrderDetailCaptionLbl: Label 'Customer - Order Detail';
        PageCaptionLbl: Label 'Page';
        AllAmtAreInLCYCaptionLbl: Label 'All amounts are in LCY';
        ShipmentDateCaptionLbl: Label 'Shipment Date';
        QtyOnBackOrderCaptionLbl: Label 'Quantity on Back Order';
        OutstandingOrdersCaptionLbl: Label 'Outstanding Orders';
        TotalCaptionLbl: Label 'Total';

    procedure InitializeRequest(ShowAmountInLCY: Boolean; NewPagePerCustomer: Boolean)
    begin
        PrintAmountsInLCY := ShowAmountInLCY;
        PrintOnlyOnePerPage := NewPagePerCustomer;
    end;

    trigger OnPreReport()
    var
        CaptionManagement: Codeunit "Caption Class";
    begin
        CustFilter := FormatDocumentBC29.GetRecordFiltersWithCaptions(Customer);
        SalesLineFilter := "Sales Line".GETFILTERS;
        PeriodText := "Sales Line".GETFILTER("Shipment Date");
    end;
}

page 65075 "Researcher Statistics FactBox"
{
    Caption = 'Resource Statistics';
    SourceTable = Resource;
    PageType = CardPart;

    layout
    {
        area(Content)
        {
            field("No."; "No.")
            {
                Caption = 'Resource No.';
                ToolTip = 'Specifies a number for the resource.';
                ApplicationArea = Jobs;

                trigger OnDrillDown()
                begin
                    ShowDetails;
                end;
            }
            field("No. of Awarded GFO"; "No. of Awarded GFO")
            {
                Caption = 'No. of Awarded Grants';
            }
            field("No. of Lost Grant GFO"; "No. of Lost Grant GFO")
            {
                Caption = 'No. of Lost Grant Grants';
            }
            field("No. of Ongoing RProjects"; "No. of Ongoing RProjects")
            {
                Caption = 'No. of Ongoing Projects';
            }
            field("No. of Completed RProjects"; "No. of Completed RProjects")
            {
                Caption = 'No. of Completed Projects';
            }
            field("No. of Research Outputs"; "No. of Research Outputs")
            {
            }
            field("Total Amount Awarded(LCY)"; "Total Amount Awarded(LCY)")
            {
            }
            field(UnitPrice; UnitPrice)
            {
                Caption = 'Invoiced';
                ToolTip = 'Specifies the unit prices of postings of the type sale. Sales can be posted in the resource group journal and the sales lines.';
                ApplicationArea = Jobs;
                AutoFormatType = 1;
            }
            field(InvoicedPct; InvoicedPct)
            {
                Caption = 'Invoiced %';
                ToolTip = 'Specifies the percentage of invoiced amounts in unit prices. It is calculated as follows: Invoiced % = (Invoiced (LCY) / Usage(Unit Price)) x 100.';
                ApplicationArea = Jobs;
                DecimalPlaces = 1 : 1;
            }
            field(ResUsageCost; ResUsageCost)
            {
                Caption = 'Usage (Cost)';
                ToolTip = 'Specifies values for job usage based on cost. Specifies, based on cost, how much the resources has been used.';
                ApplicationArea = Jobs;
                AutoFormatType = 1;
            }
            field(Profit; Profit)
            {
                Caption = 'Profit';
                ToolTip = 'Specifies the profit amounts.';
                ApplicationArea = Jobs;
                AutoFormatType = 1;
            }
            field(ResProfitPct; ResProfitPct)
            {
                Caption = 'Profit %';
                ToolTip = 'Specifies the profit percentages.';
                ApplicationArea = Jobs;
                DecimalPlaces = 1 : 1;
            }
        }
    }

    var
        DateFilterCalc: Codeunit "DateFilter-Calc";
        CurrentDate: Date;
        ResCapacity: Decimal;
        UnusedCapacity: Decimal;
        UnitPrice: Decimal;
        InvoicedPct: Decimal;
        ResUsageCost: Decimal;
        Profit: Decimal;
        ResProfitPct: Decimal;
        ResDateFilter: Text[30];
        ResDateName: Text[30];
        Chargeable: Boolean;
        TotalUsageUnits: Decimal;
        ResUsagePrice: Decimal;
        j: Integer;

    local procedure ShowDetails()
    begin
        PAGE.RUN(PAGE::"Resource Card",Rec);
    end;

    local procedure CalcPercentage(PartAmount: Decimal; Base: Decimal): Decimal
    begin
        IF Base <> 0 THEN
          EXIT(100 * PartAmount / Base);

        EXIT(0);
    end;

    trigger OnFindRecord(Which: Text): Boolean
    begin
        ResCapacity := 0;
        UnusedCapacity := 0;
        UnitPrice := 0;
        InvoicedPct := 0;
        ResUsageCost := 0;
        Profit := 0;
        ResProfitPct := 0;

        EXIT(FIND(Which));
    end;

    trigger OnAfterGetRecord()
    begin
        IF CurrentDate <> WORKDATE THEN BEGIN
          CurrentDate := WORKDATE;
          DateFilterCalc.CreateFiscalYearFilter(ResDateFilter,ResDateName,CurrentDate,0);
        END;

        CLEAR(TotalUsageUnits);

        SETFILTER("Date Filter",ResDateFilter);
        SETRANGE("Chargeable Filter");
        CALCFIELDS(Capacity,"Usage (Cost)","Sales (Price)");

        ResCapacity := Capacity;
        ResUsageCost := "Usage (Cost)";
        UnitPrice := "Sales (Price)";

        FOR j := 1 TO 2 DO BEGIN
          IF j = 1 THEN
            Chargeable := FALSE
          ELSE
            Chargeable := TRUE;
          SETRANGE("Chargeable Filter",Chargeable);
          CALCFIELDS("Usage (Qty.)","Usage (Price)");
          ResUsagePrice := "Usage (Price)";
          TotalUsageUnits := TotalUsageUnits + "Usage (Qty.)";
        END;

        UnusedCapacity := ResCapacity - TotalUsageUnits;
        InvoicedPct := CalcPercentage(UnitPrice,ResUsagePrice);
        Profit := UnitPrice - ResUsageCost;
        ResProfitPct := CalcPercentage(Profit,UnitPrice);

        SETRANGE("Date Filter");
        SETRANGE("Chargeable Filter");
    end;
}

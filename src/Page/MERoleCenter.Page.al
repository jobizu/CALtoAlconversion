page 59059 "M&E Role Center"
{
    Caption = 'Records Management Role Center';
    PageType = RoleCenter;

    layout
    {
        area(RoleCenter)
        {
            group(Control1900724808)
            {
                part("<Records Management  Activities>"; "M&E  Activities")
                {
                    ApplicationArea = Basic, Suite;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            separator(Action64)
            {
                Caption = 'Tasks';
                // TODO: C/AL property not converted: IsHeader=Yes
            }
            separator(Action67)
            {
            }
            action(Action110)
            {
                RunObject = page "Analysis View List";
                Caption = 'Analysis &Views';
                ToolTip = 'Analyze amounts in your general ledger by their dimensions using analysis views that you have set up.';
                ApplicationArea = Dimensions;
                Image = AnalysisView;
            }
            action(Action98)
            {
                RunObject = page "Analysis by Dimensions";
                Caption = 'Analysis by &Dimensions';
                ToolTip = 'Analyze activities using dimensions information.';
                ApplicationArea = Dimensions;
                Image = AnalysisViewDimension;
            }
            action(Action71)
            {
                RunObject = report "Exch. Rate Adjustment";
                Ellipsis = true;
                Caption = 'Adjust E&xchange Rates';
                ToolTip = 'Adjust general ledger, customer, vendor, and bank account entries to reflect a more updated balance if the exchange rate has changed since the entries were posted.';
                ApplicationArea = Basic, Suite;
                Image = AdjustExchangeRates;
            }
            separator(Action73)
            {
            }
            action(Action82)
            {
                RunObject = report "Calc. and Post VAT Settlement";
                Caption = 'Calc. and Pos&t VAT Settlement';
                ToolTip = 'Close open VAT entries and transfers purchase and sales VAT amounts to the VAT settlement account. For every VAT posting group, the batch job finds all the VAT entries in the VAT Entry table that are included in the filters in the definition window.';
                ApplicationArea = Basic, Suite;
                Image = SettleOpenTransactions;
            }
            separator(Action89)
            {
                Caption = 'History';
                // TODO: C/AL property not converted: IsHeader=Yes
            }
            action(Action90)
            {
                RunObject = page Navigate;
                Caption = 'Navi&gate';
                ToolTip = 'Find all entries and documents that exist for the document number and posting date on the selected entry or document.';
                ApplicationArea = Basic, Suite;
                Image = Navigate;
            }
        }
    }
}

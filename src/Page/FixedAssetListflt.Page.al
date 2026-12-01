page 59002 "Fixed Asset List-flt"
{
    Editable = false;
    Caption = 'Fixed Asset List';
    DeleteAllowed = false;
    SourceTable = "Fixed Asset";
    SourceTableView = where(test = const('1'));
    PageType = List;
    CardPageId = "Fixed Asset Card";

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Serial No."; "Serial No.")
                {
                }
                field("Maintenance Vendor No."; "Maintenance Vendor No.")
                {
                    Visible = true;
                }
                field("Responsible Employee"; "Responsible Employee")
                {
                    Visible = true;
                }
                field("FA Class Code"; "FA Class Code")
                {
                    Visible = false;
                }
                field("FA Subclass Code"; "FA Subclass Code")
                {
                    Visible = false;
                }
                field("FA Location Code"; "FA Location Code")
                {
                    Visible = false;
                }
                field("Budgeted Asset"; "Budgeted Asset")
                {
                    Visible = false;
                }
                field("Search Description"; "Search Description")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action30)
            {
                Caption = 'Fixed &Asset';
                Image = FixedAssets;
                action(Action32)
                {
                    RunObject = page "FA Depreciation Books";
                    Caption = 'Depreciation &Books';
                    RunPageLink = "FA No." = field("No.");
                    Promoted = true;
                    Image = DepreciationBooks;
                    PromotedCategory = Process;
                }
                action(Action46)
                {
                    RunObject = page "Fixed Asset Statistics";
                    ShortcutKey = 'F7';
                    Caption = 'Statistics';
                    RunPageLink = "FA No." = field("No.");
                    Promoted = true;
                    Image = Statistics;
                    PromotedCategory = Process;
                }
                group(Action49)
                {
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    action(Action41)
                    {
                        RunObject = page "Default Dimensions";
                        ShortcutKey = 'Shift+Ctrl+D';
                        Caption = 'Dimensions-Single';
                        RunPageLink = "Table ID" = const(5600), "No." = field("No.");
                        Image = Dimensions;
                    }
                    action(Action50)
                    {
                        Caption = 'Dimensions-&Multiple';
                        Image = DimensionSets;

                        trigger OnAction()
                        var
                            FA: Record "Fixed Asset";
                            DefaultDimMultiple: Page "Default Dimensions-Multiple";
                        begin
                            CurrPage.SETSELECTIONFILTER(FA);
                            DefaultDimMultiple.SetMultiFA(FA);
                            DefaultDimMultiple.RUNMODAL;
                        end;
                    }
                }
                action(Action39)
                {
                    RunObject = page "Maintenance Ledger Entries";
                    Caption = 'Main&tenance Ledger Entries';
                    RunPageView = sorting("FA No.");
                    RunPageLink = "FA No." = field("No.");
                    Promoted = true;
                    Image = MaintenanceLedgerEntries;
                    PromotedCategory = Process;
                }
                action(Action42)
                {
                    RunObject = page "Fixed Asset Picture";
                    Caption = 'Picture';
                    RunPageLink = "No." = field("No.");
                    Image = Picture;
                }
                action(Action13)
                {
                    Ellipsis = true;
                    Caption = 'C&opy Fixed Asset';
                    Promoted = true;
                    Image = CopyFixedAssets;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        CopyFA: Report "Copy Fixed Asset";
                    begin
                        CopyFA.SetFANo("No.");
                        CopyFA.RUNMODAL;
                    end;
                }
                action(Action48)
                {
                    RunObject = page "FA Posting Types Overview";
                    Caption = 'FA Posting Types Overview';
                    Image = ShowMatrix;
                }
                action(Action40)
                {
                    RunObject = page "Comment Sheet";
                    Caption = 'Co&mments';
                    RunPageLink = "Table Name" = const("Fixed Asset"), "No." = field("No.");
                    Image = ViewComments;
                }
            }
            group(Action3)
            {
                Caption = 'Main Asset';
                Image = Components;
                action(Action44)
                {
                    RunObject = page "Main Asset Components";
                    Caption = 'M&ain Asset Components';
                    RunPageLink = "Main Asset No." = field("No.");
                    Image = Components;
                }
                action(Action47)
                {
                    RunObject = page "Main Asset Statistics";
                    Caption = 'Ma&in Asset Statistics';
                    RunPageLink = "FA No." = field("No.");
                    Image = StatisticsDocument;
                }
                separator(Action45)
                {
                    Caption = '';
                }
            }
            group(Action5)
            {
                Caption = 'History';
                Image = History;
                action(Action37)
                {
                    RunObject = page "FA Ledger Entries";
                    ShortcutKey = 'Ctrl+F7';
                    Caption = 'Ledger E&ntries';
                    RunPageView = sorting("FA No.");
                    RunPageLink = "FA No." = field("No.");
                    Promoted = false;
                    Image = FixedAssetLedger;
                    PromotedCategory = Process;
                }
                action(Action38)
                {
                    RunObject = page "FA Error Ledger Entries";
                    Caption = 'Error Ledger Entries';
                    RunPageView = sorting("Canceled from FA No.");
                    RunPageLink = "Canceled from FA No." = field("No.");
                    Image = ErrorFALedgerEntries;
                }
                action(Action43)
                {
                    RunObject = page "Maintenance Registration";
                    Caption = 'Maintenance &Registration';
                    RunPageLink = "FA No." = field("No.");
                    Promoted = true;
                    Image = MaintenanceRegistrations;
                    PromotedCategory = Process;
                }
            }
        }
        area(Reporting)
        {
            action(Action1907091306)
            {
                RunObject = report "Fixed Asset - List";
                Caption = 'Fixed Assets List';
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1903109606)
            {
                RunObject = report "Fixed Asset - Acquisition List";
                Caption = 'Acquisition List';
                Promoted = false;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1901902606)
            {
                RunObject = report "Fixed Asset - Details";
                Caption = 'Details';
                Promoted = true;
                Image = View;
                PromotedCategory = Report;
            }
            action(Action1905598506)
            {
                RunObject = report "Fixed Asset - Book Value 01";
                Caption = 'Book Value 01';
                Promoted = false;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1905598606)
            {
                RunObject = report "Fixed Asset - Book Value 02";
                Caption = 'Book Value 02';
                Promoted = false;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1901105406)
            {
                RunObject = report "Fixed Asset - Analysis";
                Caption = 'Analysis';
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1902048606)
            {
                RunObject = report "Fixed Asset - Projected Value";
                Caption = 'Projected Value';
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1903345906)
            {
                RunObject = report "Fixed Asset - G/L Analysis";
                Caption = 'G/L Analysis';
                Promoted = false;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1903807106)
            {
                RunObject = report "Fixed Asset Register";
                Caption = 'Register';
                Promoted = true;
                Image = Confirm;
                PromotedCategory = Report;
            }
        }
    }
}

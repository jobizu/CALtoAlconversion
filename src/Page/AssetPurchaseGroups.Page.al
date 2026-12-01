page 75193 "Asset Purchase Groups"
{
    Editable = false;
    Caption = 'Asset Purchase Groups(APGs)';
    ApplicationArea = FixedAssets;
    SourceTable = "Fixed Asset";
    SourceTableView = where("Asset Purchase Groups" = const(true));
    PageType = List;
    UsageCategory = Lists;
    AdditionalSearchTerms = 'fa list';
    CardPageId = "Fixed Asset Card";

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field("No."; "No.")
                {
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    ApplicationArea = FixedAssets;
                }
                field(Description; Description)
                {
                    ToolTip = 'Specifies a description of the fixed asset.';
                    ApplicationArea = FixedAssets;
                }
                field("Vendor No."; "Vendor No.")
                {
                    ToolTip = 'Specifies the number of the vendor from which you purchased this fixed asset.';
                    ApplicationArea = FixedAssets;
                    Visible = false;
                }
                field("Maintenance Vendor No."; "Maintenance Vendor No.")
                {
                    ToolTip = 'Specifies the number of the vendor who performs repairs and maintenance on the fixed asset.';
                    ApplicationArea = FixedAssets;
                    Visible = false;
                }
                field("Responsible Employee"; "Responsible Employee")
                {
                    ToolTip = 'Specifies which employee is responsible for the fixed asset.';
                    ApplicationArea = FixedAssets;
                }
                field("FA Class Code"; "FA Class Code")
                {
                    ToolTip = 'Specifies the class that the fixed asset belongs to.';
                    ApplicationArea = FixedAssets;
                }
                field("FA Subclass Code"; "FA Subclass Code")
                {
                    ToolTip = 'Specifies the subclass of the class that the fixed asset belongs to.';
                    ApplicationArea = FixedAssets;
                }
                field("FA Location Code"; "FA Location Code")
                {
                    ToolTip = 'Specifies the location, such as a building, where the fixed asset is located.';
                    ApplicationArea = FixedAssets;
                }
                field("Budgeted Asset"; "Budgeted Asset")
                {
                    ToolTip = 'Specifies if the asset is for budgeting purposes.';
                    ApplicationArea = Suite;
                    Visible = false;
                }
                field("Search Description"; "Search Description")
                {
                    ToolTip = 'Specifies a search description for the fixed asset.';
                    ApplicationArea = Advanced;
                }
                field(Acquired; Acquired)
                {
                    ToolTip = 'Specifies that the fixed asset has been acquired.';
                    ApplicationArea = FixedAssets;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = RecordLinks;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = Notes;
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
                    ToolTip = 'View or edit the depreciation book or books that must be used for each of the fixed assets. Here you also specify the way depreciation must be calculated.';
                    ApplicationArea = FixedAssets;
                    RunPageLink = "FA No." = field("No.");
                    Image = DepreciationBooks;
                }
                action(Action46)
                {
                    RunObject = page "Fixed Asset Statistics";
                    ShortcutKey = 'F7';
                    Caption = 'Statistics';
                    ToolTip = 'View detailed historical information about the fixed asset.';
                    ApplicationArea = FixedAssets;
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
                        ToolTip = 'View or edit the single set of dimensions that are set up for the selected record.';
                        ApplicationArea = Dimensions;
                        RunPageLink = "Table ID" = const(5600), "No." = field("No.");
                        Promoted = true;
                        Image = Dimensions;
                        PromotedCategory = Process;
                    }
                    action(Action50)
                    {
                        AccessByPermission = tabledata Dimension = R;
                        Caption = 'Dimensions-&Multiple';
                        ToolTip = 'View or edit dimensions for a group of records. You can assign dimension codes to transactions to distribute costs and analyze historical information.';
                        ApplicationArea = Dimensions;
                        Promoted = true;
                        Image = DimensionSets;
                        PromotedCategory = Process;

                        trigger OnAction()
                        var
                            FA: Record "Fixed Asset";
                            DefaultDimMultiple: Page "Default Dimensions-Multiple";
                        begin
                            CurrPage.SETSELECTIONFILTER(FA);
                            DefaultDimMultiple.SetMultiRecord(FA,FIELDNO("No."));
                            DefaultDimMultiple.RUNMODAL;
                        end;
                    }
                }
                action(Action39)
                {
                    RunObject = page "Maintenance Ledger Entries";
                    Caption = 'Main&tenance Ledger Entries';
                    ToolTip = 'View all the maintenance ledger entries for a fixed asset. ';
                    ApplicationArea = FixedAssets;
                    RunPageView = sorting("FA No.");
                    RunPageLink = "FA No." = field("No.");
                    Image = MaintenanceLedgerEntries;
                }
                action(Action42)
                {
                    RunObject = page "Fixed Asset Picture";
                    Caption = 'Picture';
                    ToolTip = 'Add or view a picture of the fixed asset.';
                    ApplicationArea = FixedAssets;
                    RunPageLink = "No." = field("No.");
                    Image = Picture;
                }
                action(Action48)
                {
                    RunObject = page "FA Posting Types Overview";
                    Caption = 'FA Posting Types Overview';
                    ToolTip = 'View accumulated amounts for each field, such as book value, acquisition cost, and depreciation, and for each fixed asset. For every fixed asset, a separate line is shown for each depreciation book linked to the asset.';
                    ApplicationArea = FixedAssets;
                    Promoted = true;
                    Image = ShowMatrix;
                    PromotedCategory = Process;
                }
                action(Action40)
                {
                    RunObject = page "Comment Sheet";
                    Caption = 'Co&mments';
                    ToolTip = 'View or add comments for the record.';
                    ApplicationArea = Comments;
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
                    ToolTip = 'View or edit fixed asset components of the main fixed asset that is represented by the fixed asset card.';
                    ApplicationArea = FixedAssets;
                    RunPageLink = "Main Asset No." = field("No.");
                    Image = Components;
                }
                action(Action47)
                {
                    RunObject = page "Main Asset Statistics";
                    Caption = 'Ma&in Asset Statistics';
                    ToolTip = 'View detailed historical information about all the components that make up the main asset.';
                    ApplicationArea = FixedAssets;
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
                    ToolTip = 'View the history of transactions that have been posted for the selected record.';
                    ApplicationArea = FixedAssets;
                    RunPageView = sorting("FA No.") order(descending);
                    RunPageLink = "FA No." = field("No.");
                    Image = FixedAssetLedger;
                }
                action(Action38)
                {
                    RunObject = page "FA Error Ledger Entries";
                    Caption = 'Error Ledger Entries';
                    ToolTip = 'View the entries that have been posted as a result of you using the Cancel function to cancel an entry.';
                    ApplicationArea = FixedAssets;
                    RunPageView = sorting("Canceled from FA No.") order(descending);
                    RunPageLink = "Canceled from FA No." = field("No.");
                    Image = ErrorFALedgerEntries;
                }
                action(Action43)
                {
                    RunObject = page "Maintenance Registration";
                    Caption = 'Maintenance &Registration';
                    ToolTip = 'View or edit maintenance codes for the various types of maintenance, repairs, and services performed on your fixed assets. You can then enter the code in the Maintenance Code field on journals.';
                    ApplicationArea = FixedAssets;
                    RunPageLink = "FA No." = field("No.");
                    Image = MaintenanceRegistrations;
                }
            }
        }
        area(Processing)
        {
            action(Action9)
            {
                RunObject = page "Fixed Asset Journal";
                Caption = 'Fixed Asset Journal';
                ToolTip = 'Post fixed asset transactions with a depreciation book that is not integrated with the general ledger, for internal management. Only fixed asset ledger entries are created. ';
                ApplicationArea = FixedAssets;
                Image = Journal;
            }
            action(Action10)
            {
                RunObject = page "Fixed Asset G/L Journal";
                Caption = 'Fixed Asset G/L Journal';
                ToolTip = 'Post fixed asset transactions with a depreciation book that is integrated with the general ledger, for financial reporting. Both fixed asset ledger entries are general ledger entries are created. ';
                ApplicationArea = FixedAssets;
                Promoted = true;
                PromotedIsBig = true;
                Image = Journal;
                PromotedCategory = Process;
            }
            action(Action61)
            {
                RunObject = page "FA Reclass. Journal";
                Caption = 'Fixed Asset Reclassification Journal';
                ToolTip = 'Transfer, split, or combine fixed assets.';
                ApplicationArea = FixedAssets;
                Image = Journal;
            }
            action(Action60)
            {
                RunObject = page "Recurring Fixed Asset Journal";
                Caption = 'Recurring Fixed Asset Journal';
                ToolTip = 'Post recurring entries to a depreciation book without integration with general ledger.';
                ApplicationArea = FixedAssets;
                Image = Journal;
            }
            action(CalculateDepreciation)
            {
                Ellipsis = true;
                Caption = 'Calculate Depreciation';
                ToolTip = 'Calculate depreciation according to conditions that you specify. If the related depreciation book is set up to integrate with the general ledger, then the calculated entries are transferred to the fixed asset general ledger journal. Otherwise, the calculated entries are transferred to the fixed asset journal. You can then review the entries and post the journal.';
                ApplicationArea = FixedAssets;
                Promoted = true;
                PromotedIsBig = true;
                Image = CalculateDepreciation;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    REPORT.RUNMODAL(REPORT::"Calculate Depreciation",TRUE,FALSE,Rec);
                end;
            }
            action(Action13)
            {
                Ellipsis = true;
                Caption = 'C&opy Fixed Asset';
                ToolTip = 'Create one or more new fixed assets by copying from an existing fixed asset that has similar information.';
                ApplicationArea = FixedAssets;
                Image = CopyFixedAssets;

                trigger OnAction()
                var
                    CopyFA: Report "Copy Fixed Asset";
                begin
                    CopyFA.SetFANo("No.");
                    CopyFA.RUNMODAL;
                end;
            }
        }
        area(Reporting)
        {
            action(Action1907091306)
            {
                RunObject = report "Fixed Asset - List";
                Caption = 'Fixed Assets List';
                ToolTip = 'View the list of fixed assets that exist in the system .';
                ApplicationArea = FixedAssets;
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1903109606)
            {
                RunObject = report "Fixed Asset - Acquisition List";
                Caption = 'Acquisition List';
                ToolTip = 'View the related acquisitions.';
                ApplicationArea = FixedAssets;
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1901902606)
            {
                RunObject = report "Fixed Asset - Details";
                Caption = 'Details';
                ToolTip = 'View detailed information about the fixed asset ledger entries that have been posted to a specified depreciation book for each fixed asset.';
                ApplicationArea = FixedAssets;
                Promoted = true;
                Image = View;
                PromotedCategory = Report;
            }
            action(Action1905598506)
            {
                RunObject = report "Fixed Asset - Book Value 01";
                Caption = 'FA Book Value';
                ToolTip = 'View detailed information about acquisition cost, depreciation and book value for both individual assets and groups of assets. For each of these three amount types, amounts are calculated at the beginning and at the end of a specified period as well as for the period itself.';
                ApplicationArea = FixedAssets;
                Image = Report;
            }
            action(Action1905598606)
            {
                RunObject = report "Fixed Asset - Book Value 02";
                Caption = 'FA Book Val. - Appr. & Write-D';
                ToolTip = 'View detailed information about acquisition cost, depreciation, appreciation, write-down and book value for both individual assets and groups of assets. For each of these categories, amounts are calculated at the beginning and at the end of a specified period, as well as for the period itself.';
                ApplicationArea = FixedAssets;
                Image = Report;
            }
            action(Action1901105406)
            {
                RunObject = report "Fixed Asset - Analysis";
                Caption = 'Analysis';
                ToolTip = 'View an analysis of your fixed assets with various types of data for both individual assets and groups of fixed assets.';
                ApplicationArea = FixedAssets;
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1902048606)
            {
                RunObject = report "Fixed Asset - Projected Value";
                Caption = 'Projected Value';
                ToolTip = 'View the calculated future depreciation and book value. You can print the report for one depreciation book at a time.';
                ApplicationArea = FixedAssets;
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1903345906)
            {
                RunObject = report "Fixed Asset - G/L Analysis";
                Caption = 'G/L Analysis';
                ToolTip = 'View an analysis of your fixed assets with various types of data for individual assets and/or groups of fixed assets.';
                ApplicationArea = FixedAssets;
                Image = Report;
            }
            action(Action1903807106)
            {
                RunObject = report "Fixed Asset Register";
                Caption = 'Register';
                ToolTip = 'View registers containing all the fixed asset entries that are created. Each register shows the first and last entry number of its entries.';
                ApplicationArea = FixedAssets;
                Image = Confirm;
            }
        }
    }

    procedure GetSelectionFilter(): Text
    var
        FixedAsset: Record "Fixed Asset";
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
    begin
        CurrPage.SETSELECTIONFILTER(FixedAsset);
        EXIT(SelectionFilterManagement.GetSelectionFilterForFixedAsset(FixedAsset));
    end;
}

page 75236 "Asset Purchase Group Card"
{
    Permissions = tabledata "FA Depreciation Book" = rim;
    Caption = 'Asset Purchase Group Card';
    SourceTable = "Fixed Asset";
    PageType = Document;
    RefreshOnActivate = true;

    layout
    {
        area(Content)
        {
            group(Control1)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    ApplicationArea = All;
                    Importance = Standard;
                    Visible = NoFieldVisible;

                    trigger OnValidate()
                    begin
                        ShowAcquireNotification
                    end;

                    trigger OnAssistEdit()
                    begin
                        IF AssistEdit(xRec) THEN
                          CurrPage.UPDATE;
                    end;
                }
                field(Description; Description)
                {
                    ToolTip = 'Specifies a description of the fixed asset.';
                    ApplicationArea = FixedAssets;
                    Importance = Promoted;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        ShowAcquireNotification
                    end;
                }
                group(Control34)
                {
                    field("FA Class Code"; "FA Class Code")
                    {
                        Caption = 'Class Code';
                        ToolTip = 'Specifies the class that the fixed asset belongs to.';
                        ApplicationArea = FixedAssets;
                        Importance = Promoted;
                    }
                    field("FA Subclass Code"; "FA Subclass Code")
                    {
                        Caption = 'Subclass Code';
                        ToolTip = 'Specifies the subclass of the class that the fixed asset belongs to.';
                        ApplicationArea = FixedAssets;
                        Importance = Promoted;
                        ShowMandatory = true;

                        trigger OnValidate()
                        begin
                            SetDefaultDepreciationBook;
                            SetDefaultPostingGroup;
                            ShowAcquireNotification;
                        end;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            FASubclass: Record "FA Subclass";
                        begin
                            IF "FA Class Code" <> '' THEN
                              FASubclass.SETFILTER("FA Class Code",'%1|%2','',"FA Class Code");

                            IF FASubclass.GET("FA Subclass Code") THEN;
                            IF PAGE.RUNMODAL(0,FASubclass) = ACTION::LookupOK THEN BEGIN
                              Text := FASubclass.Code;
                              EXIT(TRUE);
                            END;
                        end;
                    }
                }
                field("FA Location Code"; "FA Location Code")
                {
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the location, such as a building, where the fixed asset is located.';
                    ApplicationArea = FixedAssets;
                    Importance = Additional;
                }
                field("Search Description"; "Search Description")
                {
                    ToolTip = 'Specifies a search description for the fixed asset.';
                    ApplicationArea = FixedAssets;
                }
                field("Responsible Employee"; "Responsible Employee")
                {
                    ToolTip = 'Specifies which employee is responsible for the fixed asset.';
                    ApplicationArea = FixedAssets;
                    Importance = Promoted;
                }
                field(Inactive; Inactive)
                {
                    ToolTip = 'Specifies that the fixed asset is inactive (for example, if the asset is not in service or is obsolete).';
                    ApplicationArea = FixedAssets;
                    Importance = Additional;
                }
                field(Blocked; Blocked)
                {
                    ToolTip = 'Specifies that the related record is blocked from being posted in transactions, for example a customer that is declared insolvent or an item that is placed in quarantine.';
                    ApplicationArea = FixedAssets;
                    Importance = Additional;
                }
                field(Acquired; Acquired)
                {
                    ToolTip = 'Specifies if the fixed asset has been acquired.';
                    ApplicationArea = FixedAssets;
                    Importance = Additional;
                    Editable = false;
                }
                field("Last Date Modified"; "Last Date Modified")
                {
                    ToolTip = 'Specifies when the fixed asset card was last modified.';
                    ApplicationArea = FixedAssets;
                    Importance = Additional;
                }
            }
            group("Research Details")
            {
                field("Research Center"; "Research Center")
                {
                    Visible = false;
                }
            }
            group(Control27)
            {
                Caption = 'Depreciation Book';
                Visible = Simple;
                field(DepreciationBookCode; FADepreciationBook."Depreciation Book Code")
                {
                    Caption = 'Depreciation Book Code';
                    ToolTip = 'Specifies the depreciation book that is assigned to the fixed asset.';
                    ApplicationArea = FixedAssets;
                    TableRelation = "Depreciation Book";
                    Importance = Additional;

                    trigger OnValidate()
                    begin
                        LoadDepreciationBooks;
                        FADepreciationBook.VALIDATE("Depreciation Book Code");
                        SaveSimpleDepriciationBook(xRec."No.");
                        ShowAcquireNotification;
                    end;
                }
                field(FAPostingGroup; FADepreciationBook."FA Posting Group")
                {
                    Caption = 'Posting Group';
                    ToolTip = 'Specifies which posting group is used for the depreciation book when posting fixed asset transactions.';
                    ApplicationArea = FixedAssets;
                    TableRelation = "FA Posting Group";
                    Importance = Additional;

                    trigger OnValidate()
                    begin
                        LoadDepreciationBooks;
                        FADepreciationBook.VALIDATE("FA Posting Group");
                        SaveSimpleDepriciationBook(xRec."No.");
                        ShowAcquireNotification;
                    end;
                }
                field(DepreciationMethod; FADepreciationBook."Depreciation Method")
                {
                    Caption = 'Depreciation Method';
                    ToolTip = 'Specifies how depreciation is calculated for the depreciation book.';
                    ApplicationArea = FixedAssets;

                    trigger OnValidate()
                    begin
                        LoadDepreciationBooks;
                        FADepreciationBook.VALIDATE("Depreciation Method");
                        SaveSimpleDepriciationBook(xRec."No.");
                    end;
                }
                group(Control33)
                {
                    field(DepreciationStartingDate; FADepreciationBook."Depreciation Starting Date")
                    {
                        Caption = 'Depreciation Starting Date';
                        ToolTip = 'Specifies the date on which depreciation of the fixed asset starts.';
                        ApplicationArea = FixedAssets;
                        ShowMandatory = true;

                        trigger OnValidate()
                        begin
                            LoadDepreciationBooks;
                            FADepreciationBook.VALIDATE("Depreciation Starting Date");
                            SaveSimpleDepriciationBook(xRec."No.");
                            ShowAcquireNotification;
                        end;
                    }
                    field(NumberOfDepreciationYears; FADepreciationBook."No. of Depreciation Years")
                    {
                        Caption = 'No. of Depreciation Years';
                        ToolTip = 'Specifies the length of the depreciation period, expressed in years.';
                        ApplicationArea = FixedAssets;

                        trigger OnValidate()
                        begin
                            LoadDepreciationBooks;
                            FADepreciationBook.VALIDATE("No. of Depreciation Years");
                            SaveSimpleDepriciationBook(xRec."No.");
                            ShowAcquireNotification;
                        end;
                    }
                    field(DepreciationEndingDate; FADepreciationBook."Depreciation Ending Date")
                    {
                        Caption = 'Depreciation Ending Date';
                        ToolTip = 'Specifies the date on which depreciation of the fixed asset ends.';
                        ApplicationArea = FixedAssets;
                        ShowMandatory = true;

                        trigger OnValidate()
                        begin
                            LoadDepreciationBooks;
                            FADepreciationBook.VALIDATE("Depreciation Ending Date");
                            SaveSimpleDepriciationBook(xRec."No.");
                            ShowAcquireNotification;
                        end;
                    }
                }
                field(BookValue; BookValue)
                {
                    DrillDown = true;
                    Caption = 'Book Value';
                    ToolTip = 'Specifies the book value for the fixed asset.';
                    ApplicationArea = FixedAssets;
                    Editable = false;

                    trigger OnDrillDown()
                    begin
                        FADepreciationBook.DrillDownOnBookValue;
                    end;
                }
                field(DepreciationTableCode; FADepreciationBook."Depreciation Table Code")
                {
                    Caption = 'Depreciation Table Code';
                    ToolTip = 'Specifies the code of the depreciation table to use if you have selected the User-Defined option in the Depreciation Method field.';
                    ApplicationArea = FixedAssets;
                    TableRelation = "Depreciation Table Header";
                    Importance = Additional;

                    trigger OnValidate()
                    begin
                        LoadDepreciationBooks;
                        FADepreciationBook.VALIDATE("Depreciation Table Code");
                        SaveSimpleDepriciationBook(xRec."No.");
                    end;
                }
                field(UseHalfYearConvention; FADepreciationBook."Use Half-Year Convention")
                {
                    Caption = 'Use Half-Year Convention';
                    ToolTip = 'Specifies that the Half-Year Convention is to be applied to the selected depreciation method.';
                    ApplicationArea = FixedAssets;
                    Importance = Additional;

                    trigger OnValidate()
                    begin
                        LoadDepreciationBooks;
                        FADepreciationBook.VALIDATE("Use Half-Year Convention");
                        SaveSimpleDepriciationBook(xRec."No.");
                    end;
                }
                group(Control38)
                {
                    Visible = ShowAddMoreDeprBooksLbl;
                    field(AddMoreDeprBooks; AddMoreDeprBooksLbl)
                    {
                        DrillDown = true;
                        ApplicationArea = FixedAssets;
                        Editable = false;
                        Style = StrongAccent;
                        StyleExpr = TRUE;
                        ShowCaption = false;

                        trigger OnDrillDown()
                        begin
                            Simple := NOT Simple;
                        end;
                    }
                }
            }
            part(DepreciationBook; "FA Depreciation Books Subform")
            {
                SubPageLink = "FA No." = field("No.");
                Caption = 'Depreciation Books';
                ApplicationArea = FixedAssets;
                Visible = NOT Simple;
            }
            group(Control1903524101)
            {
                Caption = 'Maintenance';
                field("Vendor No."; "Vendor No.")
                {
                    ToolTip = 'Specifies the number of the vendor from which you purchased this fixed asset.';
                    ApplicationArea = FixedAssets;
                    Importance = Promoted;
                }
                field("Maintenance Vendor No."; "Maintenance Vendor No.")
                {
                    ToolTip = 'Specifies the number of the vendor who performs repairs and maintenance on the fixed asset.';
                    ApplicationArea = FixedAssets;
                    Importance = Promoted;
                }
                field("Under Maintenance"; "Under Maintenance")
                {
                    ToolTip = 'Specifies if the fixed asset is currently being repaired.';
                    ApplicationArea = FixedAssets;
                }
                field("Next Service Date"; "Next Service Date")
                {
                    ToolTip = 'Specifies the next scheduled service date for the fixed asset. This is used as a filter in the Maintenance - Next Service report.';
                    ApplicationArea = FixedAssets;
                    Importance = Promoted;
                }
                field("Warranty Date"; "Warranty Date")
                {
                    ToolTip = 'Specifies the warranty expiration date of the fixed asset.';
                    ApplicationArea = FixedAssets;
                }
                field(Insured; Insured)
                {
                    ToolTip = 'Specifies that the fixed asset is linked to an insurance policy.';
                    ApplicationArea = FixedAssets;
                }
            }
        }
        area(FactBoxes)
        {
            part(FixedAssetPicture; "Fixed Asset Picture")
            {
                SubPageLink = "No." = field("No.");
                Caption = 'Fixed Asset Picture';
                ApplicationArea = FixedAssets;
            }
            part("Attached Documents"; "Doc. Attachment List Factbox")
            {
                SubPageLink = "Table ID" = const(5600), "No." = field("No.");
                Caption = 'Attachments';
                ApplicationArea = All;
            }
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
            group(Action47)
            {
                Caption = 'Fixed &Asset';
                Image = FixedAssets;
                action(Action51)
                {
                    RunObject = page "FA Depreciation Books";
                    Caption = 'Depreciation &Books';
                    ToolTip = 'View or edit the depreciation book or books that must be used for each of the fixed assets. Here you also specify the way depreciation must be calculated.';
                    ApplicationArea = FixedAssets;
                    RunPageLink = "FA No." = field("No.");
                    Image = DepreciationBooks;
                }
                action(Action40)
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
                action(Action84)
                {
                    RunObject = page "Default Dimensions";
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';
                    ApplicationArea = Dimensions;
                    RunPageLink = "Table ID" = const(5600), "No." = field("No.");
                    Promoted = true;
                    Image = Dimensions;
                    PromotedCategory = Process;
                }
                action(Action35)
                {
                    RunObject = page "Maintenance Registration";
                    Caption = 'Maintenance &Registration';
                    ToolTip = 'View or edit maintenance codes for the various types of maintenance, repairs, and services performed on your fixed assets. You can then enter the code in the Maintenance Code field on journals.';
                    ApplicationArea = FixedAssets;
                    RunPageLink = "FA No." = field("No.");
                    Promoted = true;
                    Image = MaintenanceRegistrations;
                    PromotedCategory = Process;
                }
                action(Action42)
                {
                    RunObject = page "FA Posting Types Overview";
                    Caption = 'FA Posting Types Overview';
                    ToolTip = 'View accumulated amounts for each field, such as book value, acquisition cost, and depreciation, and for each fixed asset. For every fixed asset, a separate line is shown for each depreciation book linked to the asset.';
                    ApplicationArea = FixedAssets;
                    Image = ShowMatrix;
                }
                action(Action50)
                {
                    RunObject = page "Comment Sheet";
                    Caption = 'Co&mments';
                    ToolTip = 'View or add comments for the record.';
                    ApplicationArea = Comments;
                    RunPageLink = "Table Name" = const("Fixed Asset"), "No." = field("No.");
                    Image = ViewComments;
                }
                action(Attachments)
                {
                    Caption = 'Attachments';
                    ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';
                    ApplicationArea = All;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Attach;
                    PromotedCategory = Process;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        DocumentAttachmentDetails: Page "Document Attachment Details";
                        RecRef: RecordRef;
                    begin
                        RecRef.GETTABLE(Rec);
                        DocumentAttachmentDetails.OpenForRecRef(RecRef);
                        DocumentAttachmentDetails.RUNMODAL;
                    end;
                }
            }
            group(Action3)
            {
                Caption = 'Main Asset';
                action(Action29)
                {
                    RunObject = page "Main Asset Components";
                    Caption = 'M&ain Asset Components';
                    ToolTip = 'View or edit fixed asset components of the main fixed asset that is represented by the fixed asset card.';
                    ApplicationArea = FixedAssets;
                    RunPageLink = "Main Asset No." = field("No.");
                    Image = Components;
                }
                action(Action41)
                {
                    RunObject = page "Main Asset Statistics";
                    Caption = 'Ma&in Asset Statistics';
                    ToolTip = 'View detailed historical information about the fixed asset.';
                    ApplicationArea = FixedAssets;
                    RunPageLink = "FA No." = field("No.");
                    Image = StatisticsDocument;
                }
                separator(Action39)
                {
                    Caption = '';
                }
            }
            group(Action5)
            {
                Caption = 'Insurance';
                Image = TotalValueInsured;
                action(Action68)
                {
                    RunObject = page "Total Value Insured";
                    Caption = 'Total Value Ins&ured';
                    ToolTip = 'View the amounts that you posted to each insurance policy for the fixed asset. The amounts shown can be more or less than the actual insurance policy coverage. The amounts shown can differ from the actual book value of the asset.';
                    ApplicationArea = FixedAssets;
                    RunPageLink = "No." = field("No.");
                    Image = TotalValueInsured;
                }
            }
            group(Action11)
            {
                Caption = 'History';
                Image = History;
                action(Action7)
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
                action(Action8)
                {
                    RunObject = page "FA Error Ledger Entries";
                    Caption = 'Error Ledger Entries';
                    ToolTip = 'View the entries that have been posted as a result of you using the Cancel function to cancel an entry.';
                    ApplicationArea = FixedAssets;
                    RunPageView = sorting("Canceled from FA No.") order(descending);
                    RunPageLink = "Canceled from FA No." = field("No.");
                    Image = ErrorFALedgerEntries;
                }
                action(Action9)
                {
                    RunObject = page "Maintenance Ledger Entries";
                    Caption = 'Main&tenance Ledger Entries';
                    ToolTip = 'View all the maintenance ledger entries for a fixed asset.';
                    ApplicationArea = FixedAssets;
                    RunPageView = sorting("FA No.");
                    RunPageLink = "FA No." = field("No.");
                    Image = MaintenanceLedgerEntries;
                }
            }
        }
        area(Processing)
        {
            action(Acquire)
            {
                Caption = 'Acquire';
                ToolTip = 'Acquire the fixed asset.';
                ApplicationArea = FixedAssets;
                Enabled = Acquirable;
                Image = ValidateEmailLoggingSetup;

                trigger OnAction()
                var
                    FixedAssetAcquisitionWizard: Codeunit "Fixed Asset Acquisition Wizard";
                begin
                    FixedAssetAcquisitionWizard.RunAcquisitionWizard("No.");
                end;
            }
            action(Action57)
            {
                Ellipsis = true;
                Caption = 'C&opy Fixed Asset';
                ToolTip = 'View or edit fixed asset components of the main fixed asset that is represented by the fixed asset card.';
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
                ToolTip = 'View detailed information about acquisition cost, depreciation and book value for both individual fixed assets and groups of fixed assets. For each of these three amount types, amounts are calculated at the beginning and at the end of a specified period as well as for the period itself.';
                ApplicationArea = FixedAssets;
                Image = Report;
            }
            action(Action1905598606)
            {
                RunObject = report "Fixed Asset - Book Value 02";
                Caption = 'FA Book Val. - Appr. & Write-D';
                ToolTip = 'View detailed information about acquisition cost, depreciation, appreciation, write-down and book value for both individual fixed assets and groups of fixed assets. For each of these categories, amounts are calculated at the beginning and at the end of a specified period, as well as for the period itself.';
                ApplicationArea = FixedAssets;
                Image = Report;
            }
            action(Action1901105406)
            {
                RunObject = report "Fixed Asset - Analysis";
                Caption = 'Analysis';
                ToolTip = 'View an analysis of your fixed assets with various types of data for both individual fixed assets and groups of fixed assets.';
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
                ToolTip = 'View an analysis of your fixed assets with various types of data for individual fixed assets and/or groups of fixed assets.';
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

    var
        FADepreciationBook: Record "FA Depreciation Book";
        FADepreciationBookOld: Record "FA Depreciation Book";
        FAAcquireWizardNotificationId: GUID;
        NoFieldVisible: Boolean;
        Simple: Boolean;
        AddMoreDeprBooksLbl: Label 'Add More Depreciation Books';
        Acquirable: Boolean;
        ShowAddMoreDeprBooksLbl: Boolean;
        BookValue: Decimal;

    local procedure ShowAcquireNotification()
    var
        ShowAcquireNotification: Boolean;
    begin
        ShowAcquireNotification :=
          (NOT Acquired) AND FieldsForAcquitionInGeneralGroupAreCompleted AND AtLeastOneDepreciationLineIsComplete;
        IF ShowAcquireNotification AND ISNULLGUID(FAAcquireWizardNotificationId) THEN BEGIN
          Acquirable := TRUE;
          ShowAcquireWizardNotification;
        END;
    end;

    local procedure AtLeastOneDepreciationLineIsComplete(): Boolean
    var
        FADepreciationBookMultiline: Record "FA Depreciation Book";
    begin
        IF Simple THEN
          EXIT(FADepreciationBook.RecIsReadyForAcquisition);

        EXIT(FADepreciationBookMultiline.LineIsReadyForAcquisition("No."));
    end;

    local procedure SaveSimpleDepriciationBook(FixedAssetNo: Code[20])
    var
        FixedAsset: Record "Fixed Asset";
    begin
        IF NOT SimpleDepreciationBookHasChanged THEN
          EXIT;

        IF Simple AND FixedAsset.GET(FixedAssetNo) THEN BEGIN
          IF FADepreciationBook."Depreciation Book Code" <> '' THEN
            IF FADepreciationBook."FA No." = '' THEN BEGIN
              FADepreciationBook.VALIDATE("FA No.",FixedAssetNo);
              FADepreciationBook.INSERT(TRUE)
            END ELSE
              FADepreciationBook.MODIFY(TRUE)
        END;
    end;

    local procedure SetDefaultDepreciationBook()
    var
        FASetup: Record "FA Setup";
    begin
        IF FADepreciationBook."Depreciation Book Code" = '' THEN BEGIN
          FASetup.GET;
          FADepreciationBook.VALIDATE("Depreciation Book Code",FASetup."Default Depr. Book");
          SaveSimpleDepriciationBook("No.");
          LoadDepreciationBooks;
        END;
    end;

    local procedure SetDefaultPostingGroup()
    var
        FASubclass: Record "FA Subclass";
    begin
        IF FASubclass.GET("FA Subclass Code") THEN;
        FADepreciationBook.VALIDATE("FA Posting Group",FASubclass."Default FA Posting Group");
        SaveSimpleDepriciationBook("No.");
    end;

    local procedure SimpleDepreciationBookHasChanged(): Boolean
    begin
        EXIT(FORMAT(FADepreciationBook) <> FORMAT(FADepreciationBookOld));
    end;

    local procedure LoadDepreciationBooks()
    begin
        CLEAR(FADepreciationBookOld);
        FADepreciationBookOld.SETRANGE("FA No.","No.");
        IF FADepreciationBookOld.COUNT <= 1 THEN BEGIN
          IF FADepreciationBookOld.FINDFIRST THEN BEGIN
            FADepreciationBookOld.CALCFIELDS("Book Value");
            ShowAddMoreDeprBooksLbl := TRUE
          END;
          Simple := TRUE;
        END ELSE
          Simple := FALSE;
    end;

    local procedure SetNoFieldVisible()
    var
        DocumentNoVisibility: Codeunit DocumentNoVisibility;
    begin
        NoFieldVisible := DocumentNoVisibility.FixedAssetNoIsVisible;
    end;

    local procedure GetBookValue(): Decimal
    begin
        IF FADepreciationBook."Disposal Date" > 0D THEN
          EXIT(0);
        EXIT(FADepreciationBook."Book Value");
    end;

    trigger OnOpenPage()
    begin
        Simple := TRUE;
        SetNoFieldVisible;
    end;

    trigger OnAfterGetRecord()
    begin
        IF "No." <> xRec."No." THEN
          SaveSimpleDepriciationBook(xRec."No.");

        LoadDepreciationBooks;
        CurrPage.UPDATE(FALSE);
        FADepreciationBook.COPY(FADepreciationBookOld);
        ShowAcquireNotification;
        BookValue := GetBookValue;
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        SaveSimpleDepriciationBook("No.");
    end;
}

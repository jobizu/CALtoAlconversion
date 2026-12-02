page 75254 "Bid Response Purchase Lines"
{
    Caption = 'Lines';
    MultipleNewLines = true;
    LinksAllowed = false;
    SourceTable = "Purchase Line";
    DelayedInsert = true;
    SourceTableView = where("Document Type" = filter(Quote));
    PageType = ListPart;
    AutoSplitKey = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field(Type; Type)
                {
                    ToolTip = 'Specifies the line type.';
                    ApplicationArea = Advanced;

                    trigger OnValidate()
                    begin
                        NoOnAfterValidate;

                        UpdateEditableOnRow;
                        UpdateTypeText;
                        DeltaUpdateTotals;
                    end;
                }
                field(FilteredTypeField; TypeAsText)
                {
                    Caption = 'Type';
                    ToolTip = 'Specifies the type of entity that will be posted for this purchase line, such as Item or G/L Account.';
                    ApplicationArea = Basic, Suite;
                    TableRelation = "Option Lookup Buffer"."Option Caption" where("Lookup Type" = const(Purchases));
                    Visible = IsFoundation;
                    Editable = CurrPageIsEditable;
                    LookupPageId = "Option Lookup List";

                    trigger OnValidate()
                    begin
                        IF TempOptionLookupBuffer.AutoCompleteLookup(TypeAsText,TempOptionLookupBuffer."Lookup Type"::Purchases) THEN
                          VALIDATE(Type,TempOptionLookupBuffer.ID);
                        TempOptionLookupBuffer.ValidateOption(TypeAsText);
                        UpdateEditableOnRow;
                        UpdateTypeText;
                        DeltaUpdateTotals;
                    end;
                }
                field("No."; "No.")
                {
                    ToolTip = 'Specifies the number of a general ledger account, item, additional cost, or fixed asset, depending on what you selected in the Type field.';
                    ApplicationArea = Suite;
                    ShowMandatory = NOT IsCommentLine;

                    trigger OnValidate()
                    begin
                        ShowShortcutDimCode(ShortcutDimCode);
                        NoOnAfterValidate;

                        UpdateTypeText;
                        DeltaUpdateTotals;
                    end;
                }
                field("Cross-Reference No."; "Item Reference No.")
                {
                    ToolTip = 'Specifies the cross-referenced item number. If you enter a cross reference between yours and your vendor''s or customer''s item number, then this number will override the standard item number when you enter the cross-reference number on a sales or purchase document.';
                    ApplicationArea = Suite;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        CrossReferenceNoOnAfterValidat;
                        NoOnAfterValidate;
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ItemReferenceManagementBC29.PurchaseReferenceNoLookup(Rec);
                        InsertExtendedText(FALSE);
                        NoOnAfterValidate;
                        OnCrossReferenceNoOnLookup(Rec);
                    end;
                }
                field(Nonstock; Nonstock)
                {
                    ToolTip = 'Specifies that this item is a catalog item.';
                    ApplicationArea = Suite;
                    Visible = false;
                }
                field(Description; Description)
                {
                    ToolTip = 'Specifies a description of the entry of the product to be purchased. To add a non-transactional text line, fill in the Description field only.';
                    ApplicationArea = Suite;

                    trigger OnValidate()
                    begin
                        DeltaUpdateTotals;
                    end;
                }
                field("Location Code"; "Location Code")
                {
                    ToolTip = 'Specifies a code for the location where you want to receive the items.';
                    ApplicationArea = Location;
                    Enabled = NOT (IsCommentLine OR IsBlankNumber);
                    Editable = NOT (IsCommentLine OR IsBlankNumber);
                }
                field(Quantity; Quantity)
                {
                    ToolTip = 'Specifies the number of units of the item specified on the line.';
                    ApplicationArea = Suite;
                    BlankZero = true;
                    Enabled = NOT (IsCommentLine OR IsBlankNumber);
                    Editable = NOT (IsCommentLine OR IsBlankNumber);
                    ShowMandatory = (NOT IsCommentLine) AND ("No." <> '');

                    trigger OnValidate()
                    begin
                        DeltaUpdateTotals;
                    end;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    ToolTip = 'Specifies how each unit of the item or resource is measured, such as in pieces or hours. By default, the value in the Base Unit of Measure field on the item or resource card is inserted.';
                    ApplicationArea = Suite;
                    Enabled = UnitofMeasureCodeIsChangeable;
                    Editable = UnitofMeasureCodeIsChangeable;

                    trigger OnValidate()
                    begin
                        DeltaUpdateTotals;
                    end;
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                    ToolTip = 'Specifies the unit of measure.';
                    ApplicationArea = Suite;
                    Visible = false;
                }
                field("Direct Unit Cost"; "Direct Unit Cost")
                {
                    ToolTip = 'Specifies the cost of one unit of the selected item or resource.';
                    ApplicationArea = Suite;
                    BlankZero = true;
                    Enabled = NOT (IsCommentLine OR IsBlankNumber);
                    Editable = NOT (IsCommentLine OR IsBlankNumber);
                    ShowMandatory = (NOT IsCommentLine) AND ("No." <> '');

                    trigger OnValidate()
                    begin
                        DeltaUpdateTotals;
                    end;
                }
                field("Indirect Cost %"; "Indirect Cost %")
                {
                    ToolTip = 'Specifies the percentage of the item''s last purchase cost that includes indirect costs, such as freight that is associated with the purchase of the item.';
                    ApplicationArea = Suite;
                    Visible = false;
                }
                field("Unit Cost (LCY)"; "Unit Cost (LCY)")
                {
                    ToolTip = 'Specifies the cost, in LCY, of one unit of the item or resource on the line.';
                    ApplicationArea = Suite;
                    Visible = false;
                }
                field("Unit Price (LCY)"; "Unit Price (LCY)")
                {
                    ToolTip = 'Specifies the price, in LCY, of one unit of the item or resource. You can enter a price manually or have it entered according to the Price/Profit Calculation field on the related card.';
                    ApplicationArea = Suite;
                    BlankZero = true;
                    Visible = false;
                }
                field("VAT Prod. Posting Group"; "VAT Prod. Posting Group")
                {
                }
                field("VAT %"; "VAT %")
                {
                }
                field("Line Discount %"; "Line Discount %")
                {
                    ToolTip = 'Specifies the discount percentage that is granted for the item on the line.';
                    ApplicationArea = Suite;
                    BlankZero = true;
                    Enabled = NOT (IsCommentLine OR IsBlankNumber);
                    Editable = NOT (IsCommentLine OR IsBlankNumber);

                    trigger OnValidate()
                    begin
                        DeltaUpdateTotals;
                    end;
                }
                field("Line Amount"; "Line Amount")
                {
                    ToolTip = 'Specifies the net amount, excluding any invoice discount amount, that must be paid for products on the line.';
                    ApplicationArea = Suite;
                    BlankZero = true;
                    Enabled = NOT (IsCommentLine OR IsBlankNumber);
                    Editable = NOT (IsCommentLine OR IsBlankNumber);

                    trigger OnValidate()
                    begin
                        DeltaUpdateTotals;
                    end;
                }
                field("Line Discount Amount"; "Line Discount Amount")
                {
                    ToolTip = 'Specifies the discount amount that is granted for the item on the line.';
                    ApplicationArea = Suite;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        DeltaUpdateTotals;
                    end;
                }
                field("Allow Invoice Disc."; "Allow Invoice Disc.")
                {
                    ToolTip = 'Specifies if the invoice line is included when the invoice discount is calculated.';
                    ApplicationArea = Suite;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        DeltaUpdateTotals;
                    end;
                }
                field("Allow Item Charge Assignment"; "Allow Item Charge Assignment")
                {
                    ToolTip = 'Specifies that you can assign item charges to this line.';
                    ApplicationArea = ItemCharges;
                    Visible = false;
                }
                field(Amount; Amount)
                {
                }
                field("Amount Including VAT"; "Amount Including VAT")
                {
                }
                field("Item Category Code"; "Item Category Code")
                {
                }
                field("Purchasing Code"; "Purchasing Code")
                {
                }
                field("Variant Code"; "Variant Code")
                {
                    ToolTip = 'Specifies the variant of the item on the line.';
                    ApplicationArea = Planning;
                    Visible = true;
                }
                field("Job No."; "Job No.")
                {
                }
                field("Job Task No."; "Job Task No.")
                {
                }
                field("Blanket Order No."; "Blanket Order No.")
                {
                    ToolTip = 'Specifies the number of the blanket order that the record originates from.';
                    ApplicationArea = Suite;
                    Visible = true;
                }
                field("Blanket Order Line No."; "Blanket Order Line No.")
                {
                    ToolTip = 'Specifies the number of the blanket order line that the record originates from.';
                    ApplicationArea = Suite;
                    Visible = true;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    ToolTip = 'Specifies the code for Shortcut Dimension 1, which is one of two global dimension codes that you set up in the General Ledger Setup window.';
                    ApplicationArea = Dimensions;
                    Visible = DimVisible1;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    ToolTip = 'Specifies the code for Shortcut Dimension 2, which is one of two global dimension codes that you set up in the General Ledger Setup window.';
                    ApplicationArea = Dimensions;
                    Visible = DimVisible2;
                }
                field(ShortcutDimCode3; ShortcutDimCode[3])
                {
                    ApplicationArea = Dimensions;
                    CaptionClass = '1,2,3';
                    TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3), "Dimension Value Type" = const(Standard), Blocked = const(false));
                    Visible = DimVisible3;

                    trigger OnValidate()
                    begin
                        ValidateShortcutDimCode(3,ShortcutDimCode[3]);
                    end;
                }
                field(ShortcutDimCode4; ShortcutDimCode[4])
                {
                    ApplicationArea = Dimensions;
                    CaptionClass = '1,2,4';
                    TableRelation = "Dimension Value".Code where("Global Dimension No." = const(4), "Dimension Value Type" = const(Standard), Blocked = const(false));
                    Visible = DimVisible4;

                    trigger OnValidate()
                    begin
                        ValidateShortcutDimCode(4,ShortcutDimCode[4]);
                    end;
                }
                field(ShortcutDimCode5; ShortcutDimCode[5])
                {
                    ApplicationArea = Dimensions;
                    CaptionClass = '1,2,5';
                    TableRelation = "Dimension Value".Code where("Global Dimension No." = const(5), "Dimension Value Type" = const(Standard), Blocked = const(false));
                    Visible = DimVisible5;

                    trigger OnValidate()
                    begin
                        ValidateShortcutDimCode(5,ShortcutDimCode[5]);
                    end;
                }
                field(ShortcutDimCode6; ShortcutDimCode[6])
                {
                    ApplicationArea = Dimensions;
                    CaptionClass = '1,2,6';
                    TableRelation = "Dimension Value".Code where("Global Dimension No." = const(6), "Dimension Value Type" = const(Standard), Blocked = const(false));
                    Visible = DimVisible6;

                    trigger OnValidate()
                    begin
                        ValidateShortcutDimCode(6,ShortcutDimCode[6]);
                    end;
                }
                field(ShortcutDimCode7; ShortcutDimCode[7])
                {
                    ApplicationArea = Dimensions;
                    CaptionClass = '1,2,7';
                    TableRelation = "Dimension Value".Code where("Global Dimension No." = const(7), "Dimension Value Type" = const(Standard), Blocked = const(false));
                    Visible = DimVisible7;

                    trigger OnValidate()
                    begin
                        ValidateShortcutDimCode(7,ShortcutDimCode[7]);
                    end;
                }
                field(ShortcutDimCode8; ShortcutDimCode[8])
                {
                    ApplicationArea = Dimensions;
                    CaptionClass = '1,2,8';
                    TableRelation = "Dimension Value".Code where("Global Dimension No." = const(8), "Dimension Value Type" = const(Standard), Blocked = const(false));
                    Visible = DimVisible8;

                    trigger OnValidate()
                    begin
                        ValidateShortcutDimCode(8,ShortcutDimCode[8]);
                    end;
                }
            }
            group(Control40)
            {
                group(Control31)
                {
                    field(AmountBeforeDiscount; TotalPurchaseLine."Line Amount")
                    {
                        Caption = 'Subtotal Excl. VAT';
                        ToolTip = 'Specifies the sum of the value in the Line Amount Excl. VAT field on all lines in the document.';
                        ApplicationArea = Suite;
                        AutoFormatType = 1;
                        AutoFormatExpression = "Currency Code";
                        CaptionClass = DocumentTotals.GetTotalLineAmountWithVATAndCurrencyCaption(Currency.Code,TotalPurchaseHeader."Prices Including VAT");
                        Editable = false;
                    }
                    field("Invoice Discount Amount"; InvoiceDiscountAmount)
                    {
                        Caption = 'Invoice Discount Amount';
                        ToolTip = 'Specifies the amount that is calculated and shown in the Invoice Discount Amount field. The invoice discount amount is deducted from the value shown in the Total Amount Incl. VAT field.';
                        ApplicationArea = Suite;
                        AutoFormatType = 1;
                        AutoFormatExpression = "Currency Code";
                        CaptionClass = DocumentTotals.GetInvoiceDiscAmountWithVATAndCurrencyCaption(FIELDCAPTION("Inv. Discount Amount"),Currency.Code);
                        Editable = InvDiscAmountEditable;

                        trigger OnValidate()
                        begin
                            ValidateInvoiceDiscountAmount;
                            DocumentTotals.PurchaseDocTotalsNotUpToDate;
                        end;
                    }
                    field("Invoice Disc. Pct."; InvoiceDiscountPct)
                    {
                        Caption = 'Invoice Discount %';
                        ToolTip = 'Specifies a discount percentage that is granted if criteria that you have set up for the customer are met. The calculated discount amount is inserted in the Invoice Discount Amount field, but you can change it manually.';
                        ApplicationArea = Suite;
                        DecimalPlaces = 0 : 3;
                        Editable = InvDiscAmountEditable;

                        trigger OnValidate()
                        begin
                            AmountWithDiscountAllowed := DocumentTotals.CalcTotalPurchAmountOnlyDiscountAllowed(Rec);
                            InvoiceDiscountAmount := ROUND(AmountWithDiscountAllowed * InvoiceDiscountPct / 100,Currency."Amount Rounding Precision");
                            ValidateInvoiceDiscountAmount;
                            DocumentTotals.PurchaseDocTotalsNotUpToDate;
                        end;
                    }
                }
                group(Control17)
                {
                    field("Total Amount Excl. VAT"; TotalPurchaseLine.Amount)
                    {
                        DrillDown = false;
                        Caption = 'Total Amount Excl. VAT';
                        ToolTip = 'Specifies the sum of the value in the Line Amount Excl. VAT field on all lines in the document minus any discount amount in the Invoice Discount Amount field.';
                        ApplicationArea = Suite;
                        AutoFormatType = 1;
                        AutoFormatExpression = "Currency Code";
                        CaptionClass = DocumentTotals.GetTotalExclVATCaption(Currency.Code);
                        Editable = false;
                    }
                    field("Total VAT Amount"; VATAmount)
                    {
                        Caption = 'Total VAT';
                        ToolTip = 'Specifies the sum of VAT amounts on all lines in the document.';
                        ApplicationArea = Suite;
                        AutoFormatType = 1;
                        AutoFormatExpression = "Currency Code";
                        CaptionClass = DocumentTotals.GetTotalVATCaption(Currency.Code);
                        Editable = false;
                    }
                    field("Total Amount Incl. VAT"; TotalPurchaseLine."Amount Including VAT")
                    {
                        Caption = 'Total Amount Incl. VAT';
                        ToolTip = 'Specifies the sum of the value in the Line Amount Incl. VAT field on all lines in the document minus any discount amount in the Invoice Discount Amount field.';
                        ApplicationArea = Suite;
                        AutoFormatType = 1;
                        AutoFormatExpression = "Currency Code";
                        CaptionClass = DocumentTotals.GetTotalInclVATCaption(Currency.Code);
                        Editable = false;
                    }
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(SelectMultiItems)
            {
                AccessByPermission = tabledata Item = R;
                Ellipsis = true;
                Caption = 'Select items';
                ToolTip = 'Add two or more items from the full list of your inventory items.';
                ApplicationArea = Basic, Suite;
                Image = NewItem;

                trigger OnAction()
                begin
                    SelectMultipleItems;
                end;
            }
            group(Action1906587504)
            {
                Caption = 'F&unctions';
                Image = Action;
                action(Action1901991404)
                {
                    AccessByPermission = tabledata "BOM Component" = R;
                    Caption = 'E&xplode BOM';
                    ToolTip = 'Insert new lines for the components on the bill of materials, for example to sell the parent item as a kit. CAUTION: The line for the parent item will be deleted and represented by a description only. To undo, you must delete the component lines and add a line the parent item again.';
                    ApplicationArea = Suite;
                    Image = ExplodeBOM;

                    trigger OnAction()
                    begin
                        ExplodeBOM;
                    end;
                }
                action(Action1900295904)
                {
                    AccessByPermission = tabledata "Extended Text Header" = R;
                    Caption = 'Insert &Ext. Texts';
                    ToolTip = 'Insert the extended item description that is set up for the item that is being processed on the line.';
                    ApplicationArea = Suite;
                    Image = Text;

                    trigger OnAction()
                    begin
                        InsertExtendedText(TRUE);
                    end;
                }
            }
            group(Action1907935204)
            {
                Caption = '&Line';
                Image = Line;
                group(Action1903134404)
                {
                    Caption = 'Item Availability by';
                    Image = ItemAvailability;
                    action(Action5)
                    {
                        Caption = 'Event';
                        ToolTip = 'View how the actual and the projected available balance of an item will develop over time according to supply and demand events.';
                        ApplicationArea = Basic, Suite;
                        Image = Event;

                        trigger OnAction()
                        begin
                            PurchAvailabilityMgt.ShowItemAvailabilityFromPurchLine(Rec,"Item Availability Type"::"Event")
                        end;
                    }
                    action(Action1900609704)
                    {
                        Caption = 'Period';
                        ToolTip = 'View the projected quantity of the item over time according to time periods, such as day, week, or month.';
                        ApplicationArea = Basic, Suite;
                        Image = Period;

                        trigger OnAction()
                        begin
                            PurchAvailabilityMgt.ShowItemAvailabilityFromPurchLine(Rec,"Item Availability Type"::Period)
                        end;
                    }
                    action(Action1904945204)
                    {
                        Caption = 'Variant';
                        ToolTip = 'View or edit the item''s variants. Instead of setting up each color of an item as a separate item, you can set up the various colors as variants of the item.';
                        ApplicationArea = Planning;
                        Image = ItemVariant;

                        trigger OnAction()
                        begin
                            PurchAvailabilityMgt.ShowItemAvailabilityFromPurchLine(Rec,"Item Availability Type"::Variant)
                        end;
                    }
                    action(Action1902740304)
                    {
                        AccessByPermission = tabledata Location = R;
                        Caption = 'Location';
                        ToolTip = 'View the actual and projected quantity of the item per location.';
                        ApplicationArea = Location;
                        Image = Warehouse;

                        trigger OnAction()
                        begin
                            PurchAvailabilityMgt.ShowItemAvailabilityFromPurchLine(Rec,"Item Availability Type"::Location)
                        end;
                    }
                    action(Action3)
                    {
                        AccessByPermission = tabledata "BOM Buffer" = R;
                        Caption = 'BOM Level';
                        ToolTip = 'View availability figures for items on bills of materials that show how many units of a parent item you can make based on the availability of child items.';
                        ApplicationArea = Assembly;
                        Image = BOMLevel;

                        trigger OnAction()
                        begin
                            PurchAvailabilityMgt.ShowItemAvailabilityFromPurchLine(Rec,"Item Availability Type"::BOM)
                        end;
                    }
                }
                action(Action1901033504)
                {
                    AccessByPermission = tabledata Dimension = R;
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';
                    ApplicationArea = Suite;
                    Image = Dimensions;

                    trigger OnAction()
                    begin
                        ShowDimensions;
                    end;
                }
                action(Action1901288104)
                {
                    Caption = 'Co&mments';
                    ToolTip = 'View or add comments for the record.';
                    ApplicationArea = Comments;
                    Image = ViewComments;

                    trigger OnAction()
                    begin
                        ShowLineComments;
                    end;
                }
                action(ItemChargeAssignment)
                {
                    AccessByPermission = tabledata "Item Charge" = R;
                    Caption = 'Item Charge &Assignment';
                    ToolTip = 'Assign additional direct costs, for example for freight, to the item on the line.';
                    ApplicationArea = ItemCharges;
                    Image = ItemCosts;

                    trigger OnAction()
                    begin
                        ShowItemChargeAssgnt;
                        SetItemChargeFieldsStyle;
                    end;
                }
                action("Item Tracking Lines")
                {
                    ShortcutKey = 'Shift+Ctrl+I';
                    Caption = 'Item &Tracking Lines';
                    ToolTip = 'View or edit serial numbers and lot numbers that are assigned to the item on the document or journal line.';
                    ApplicationArea = ItemTracking;
                    Image = ItemTrackingLines;

                    trigger OnAction()
                    begin
                        OpenItemTrackingLines;
                    end;
                }
                action(DocAttach)
                {
                    Caption = 'Attachments';
                    ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';
                    ApplicationArea = All;
                    Image = Attach;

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
        }
    }

    var
        ItemReferenceManagementBC29: Codeunit "Item Reference Management";
        PurchAvailabilityMgt: Codeunit "Purch. Availability Mgt.";
        TotalPurchaseHeader: Record "Purchase Header";
        TotalPurchaseLine: Record "Purchase Line";
        Currency: Record Currency;
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        TempOptionLookupBuffer: Record "Option Lookup Buffer" temporary;
        ApplicationAreaMgmtFacade: Codeunit "Application Area Mgmt. Facade";
        TransferExtendedText: Codeunit "Transfer Extended Text";
        ItemAvailFormsMgt: Codeunit "Item Availability Forms Mgt";
        CannotUseBOMErr: Label 'You cannot use the Explode BOM function because a prepayment of the related purchase order has been invoiced.';
        PurchCalcDiscByType: Codeunit "Purch - Calc Disc. By Type";
        DocumentTotals: Codeunit "Document Totals";
        ShortcutDimCode: array[8] of Code[20];
        VATAmount: Decimal;
        InvoiceDiscountAmount: Decimal;
        InvoiceDiscountPct: Decimal;
        AmountWithDiscountAllowed: Decimal;
        TypeAsText: Text[30];
        ItemChargeStyleExpression: Text;
        InvDiscAmountEditable: Boolean;
        IsCommentLine: Boolean;
        IsFoundation: Boolean;
        IsBlankNumber: Boolean;
        UnitofMeasureCodeIsChangeable: Boolean;
        UpdateInvDiscountQst: Label 'One or more lines have been invoiced. The discount distributed to invoiced lines will not be taken into account.\\Do you want to update the invoice discount?';
        CurrPageIsEditable: Boolean;
        DimVisible1: Boolean;
        DimVisible2: Boolean;
        DimVisible3: Boolean;
        DimVisible4: Boolean;
        DimVisible5: Boolean;
        DimVisible6: Boolean;
        DimVisible7: Boolean;
        DimVisible8: Boolean;

    procedure ApproveCalcInvDisc()
    begin
        CODEUNIT.RUN(CODEUNIT::"Purch.-Disc. (Yes/No)",Rec);
        DocumentTotals.PurchaseDocTotalsNotUpToDate;
    end;

    local procedure ValidateInvoiceDiscountAmount()
    var
        PurchaseHeader: Record "Purchase Header";
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        PurchaseHeader.GET("Document Type","Document No.");
        IF PurchaseHeader.InvoicedLineExists THEN
          IF NOT ConfirmManagement.GetResponseOrDefault(UpdateInvDiscountQst,TRUE) THEN
            EXIT;

        DocumentTotals.PurchaseDocTotalsNotUpToDate;
        PurchCalcDiscByType.ApplyInvDiscBasedOnAmt(InvoiceDiscountAmount,PurchaseHeader);
        CurrPage.UPDATE(FALSE);
    end;

    local procedure ExplodeBOM()
    begin
        IF "Prepmt. Amt. Inv." <> 0 THEN
          ERROR(CannotUseBOMErr);
        CODEUNIT.RUN(CODEUNIT::"Purch.-Explode BOM",Rec);
        DocumentTotals.PurchaseDocTotalsNotUpToDate;
    end;

    local procedure InsertExtendedText(Unconditionally: Boolean)
    begin
        OnBeforeInsertExtendedText(Rec);
        IF TransferExtendedText.PurchCheckIfAnyExtText(Rec,Unconditionally) THEN BEGIN
          CurrPage.SAVERECORD;
          TransferExtendedText.InsertPurchExtText(Rec);
        END;
        IF TransferExtendedText.MakeUpdate THEN
          UpdateForm(TRUE);
    end;

    procedure UpdateForm(SetSaveRecord: Boolean)
    begin
        CurrPage.UPDATE(SetSaveRecord);
    end;

    local procedure NoOnAfterValidate()
    begin
        UpdateEditableOnRow;
        InsertExtendedText(FALSE);
        IF (Type = Type::"Charge (Item)") AND ("No." <> xRec."No.") AND
           (xRec."No." <> '')
        THEN
          CurrPage.SAVERECORD;
    end;

    local procedure CrossReferenceNoOnAfterValidat()
    begin
        InsertExtendedText(FALSE);
    end;

    local procedure GetTotalsPurchaseHeader()
    begin
        DocumentTotals.GetTotalPurchaseHeaderAndCurrency(Rec,TotalPurchaseHeader,Currency);
    end;

    local procedure CalculateTotals()
    begin
        DocumentTotals.PurchaseCheckIfDocumentChanged(Rec,xRec);
        DocumentTotals.CalculatePurchaseSubPageTotals(
          TotalPurchaseHeader,TotalPurchaseLine,VATAmount,InvoiceDiscountAmount,InvoiceDiscountPct);
        DocumentTotals.RefreshPurchaseLine(Rec);
    end;

    local procedure DeltaUpdateTotals()
    begin
        DocumentTotals.PurchaseDeltaUpdateTotals(Rec,xRec,TotalPurchaseLine,VATAmount,InvoiceDiscountAmount,InvoiceDiscountPct);
    end;

    local procedure UpdateEditableOnRow()
    begin
        IsCommentLine := Type = Type::" ";
        UnitofMeasureCodeIsChangeable := NOT IsCommentLine;
        CurrPageIsEditable := CurrPage.EDITABLE;
        IsBlankNumber := "No." = '';
        InvDiscAmountEditable := CurrPageIsEditable AND NOT PurchasesPayablesSetup."Calc. Inv. Discount";
    end;

    local procedure UpdateTypeText()
    var
        RecRef: RecordRef;
    begin
        IF NOT IsFoundation THEN
          EXIT;

        RecRef.GETTABLE(Rec);
        TypeAsText := TempOptionLookupBuffer.FormatOption(RecRef.FIELD(FIELDNO(Type)));
    end;

    local procedure SetItemChargeFieldsStyle()
    begin
        ItemChargeStyleExpression := '';
        IF AssignedItemCharge AND ("Qty. Assigned" <> Quantity) THEN
          ItemChargeStyleExpression := 'Unfavorable';
    end;

    local procedure SetDimensionsVisibility()
    var
        DimMgt: Codeunit DimensionManagement;
    begin
        DimVisible1 := FALSE;
        DimVisible2 := FALSE;
        DimVisible3 := FALSE;
        DimVisible4 := FALSE;
        DimVisible5 := FALSE;
        DimVisible6 := FALSE;
        DimVisible7 := FALSE;
        DimVisible8 := FALSE;

        DimMgt.UseShortcutDims(
          DimVisible1,DimVisible2,DimVisible3,DimVisible4,DimVisible5,DimVisible6,DimVisible7,DimVisible8);

        CLEAR(DimMgt);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertExtendedText(var PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCrossReferenceNoOnLookup(var PurchaseLine: Record "Purchase Line")
    begin
    end;

    trigger OnInit()
    var
        ApplicationAreaMgmtFacade: Codeunit "Application Area Mgmt. Facade";
    begin
        PurchasesPayablesSetup.GET;
        TempOptionLookupBuffer.FillLookupBuffer(TempOptionLookupBuffer."Lookup Type"::Purchases);
        IsFoundation := ApplicationAreaMgmtFacade.IsFoundationEnabled;
        Currency.InitRoundingPrecision;
    end;

    trigger OnOpenPage()
    begin
        SetDimensionsVisibility;
    end;

    trigger OnFindRecord(Which: Text): Boolean
    begin
        DocumentTotals.PurchaseCheckAndClearTotals(Rec,xRec,TotalPurchaseLine,VATAmount,InvoiceDiscountAmount,InvoiceDiscountPct);
        EXIT(FIND(Which));
    end;

    trigger OnAfterGetRecord()
    begin
        ShowShortcutDimCode(ShortcutDimCode);
        UpdateTypeText;
        SetItemChargeFieldsStyle;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        InitType;
        // Default to Item for the first line and to previous line type for the others
        IF ApplicationAreaMgmtFacade.IsFoundationEnabled THEN
          IF xRec."Document No." = '' THEN
            Type := Type::Item;

        CLEAR(ShortcutDimCode);
        UpdateTypeText;
    end;

    trigger OnModifyRecord(): Boolean
    begin
        DocumentTotals.PurchaseCheckIfDocumentChanged(Rec,xRec);
    end;

    trigger OnDeleteRecord(): Boolean
    var
        ReservePurchLine: Codeunit "Purch. Line-Reserve";
    begin
        IF (Quantity <> 0) AND ItemExists("No.") THEN BEGIN
          COMMIT;
          IF NOT ReservePurchLine.DeleteLineConfirm(Rec) THEN
            EXIT(FALSE);
          ReservePurchLine.DeleteLine(Rec);
        END;
        DocumentTotals.PurchaseDocTotalsNotUpToDate;
    end;

    trigger OnAfterGetCurrRecord()
    begin
        GetTotalsPurchaseHeader;
        CalculateTotals;
        UpdateEditableOnRow;
        UpdateTypeText;
        SetItemChargeFieldsStyle;
    end;
}

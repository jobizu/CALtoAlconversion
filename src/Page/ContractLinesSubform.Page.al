page 75285 "Contract Lines Subform"
{
    Caption = 'Lines';
    MultipleNewLines = true;
    LinksAllowed = false;
    SourceTable = "Purchase Line";
    DelayedInsert = true;
    SourceTableView = where("Document Type" = filter("Blanket Order"));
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
                    ApplicationArea = Suite;

                    trigger OnValidate()
                    begin
                        NoOnAfterValidate;
                        DeltaUpdateTotals;
                    end;
                }
                field("No."; "No.")
                {
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    ApplicationArea = Suite;

                    trigger OnValidate()
                    begin
                        ShowShortcutDimCode(ShortcutDimCode);
                        NoOnAfterValidate;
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
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ItemReferenceManagementBC29.PurchaseReferenceNoLookup(Rec);
                        InsertExtendedText(FALSE);
                        OnCrossReferenceNoOnLookup(Rec);
                    end;
                }
                field("Variant Code"; "Variant Code")
                {
                    ToolTip = 'Specifies the variant of the item on the line.';
                    ApplicationArea = Suite;
                    Visible = false;
                }
                field("VAT Prod. Posting Group"; "VAT Prod. Posting Group")
                {
                    ToolTip = 'Specifies the VAT specification of the involved item or resource to link transactions made for this record with the appropriate general ledger account according to the VAT posting setup.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        DeltaUpdateTotals;
                    end;
                }
                field(Description; Description)
                {
                    ToolTip = 'Specifies a description of the blanket purchase order.';
                    ApplicationArea = Suite;

                    trigger OnValidate()
                    begin
                        DeltaUpdateTotals;
                    end;
                }
                field("Location Code"; "Location Code")
                {
                    ToolTip = 'Specifies a code for the location where you want the items to be placed when they are received.';
                    ApplicationArea = Suite;
                }
                field(Quantity; Quantity)
                {
                    ToolTip = 'Specifies the quantity of the purchase order line.';
                    ApplicationArea = Suite;
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        DeltaUpdateTotals;
                    end;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    ToolTip = 'Specifies how each unit of the item or resource is measured, such as in pieces or hours. By default, the value in the Base Unit of Measure field on the item or resource card is inserted.';
                    ApplicationArea = Suite;

                    trigger OnValidate()
                    begin
                        DeltaUpdateTotals;
                    end;
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                    ToolTip = 'Specifies the name of the item or resource''s unit of measure, such as piece or hour.';
                    ApplicationArea = Suite;
                    Visible = false;
                }
                field("Direct Unit Cost"; "Direct Unit Cost")
                {
                    ToolTip = 'Specifies the cost of one unit of the selected item or resource.';
                    ApplicationArea = Suite;
                    BlankZero = true;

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
                    Visible = false;
                }
                field("Line Discount %"; "Line Discount %")
                {
                    ToolTip = 'Specifies the discount percentage that is granted for the item on the line.';
                    ApplicationArea = Suite;
                    BlankZero = true;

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
                field("Qty. to Receive"; "Qty. to Receive")
                {
                    ToolTip = 'Specifies the quantity of items that remains to be received.';
                    ApplicationArea = Suite;
                    BlankZero = true;
                }
                field("Quantity Received"; "Quantity Received")
                {
                    ToolTip = 'Specifies how many units of the item on the line have been posted as received.';
                    ApplicationArea = Suite;
                    BlankZero = true;
                }
                field("Quantity Invoiced"; "Quantity Invoiced")
                {
                    ToolTip = 'Specifies how many units of the item on the line have been posted as invoiced.';
                    ApplicationArea = Suite;
                    BlankZero = true;
                }
                field("Expected Receipt Date"; "Expected Receipt Date")
                {
                    ToolTip = 'Specifies the date you expect the items to be available in your warehouse. If you leave the field blank, it will be calculated as follows: Planned Receipt Date + Safety Lead Time + Inbound Warehouse Handling Time = Expected Receipt Date.';
                    ApplicationArea = Suite;
                    Visible = false;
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
                field(Control300; ShortcutDimCode[3])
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
                field(Control302; ShortcutDimCode[4])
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
                field(Control304; ShortcutDimCode[5])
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
                field(Control306; ShortcutDimCode[6])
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
                field(Control308; ShortcutDimCode[7])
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
                field(Control310; ShortcutDimCode[8])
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
            group(Control37)
            {
                group(Control33)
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

                        trigger OnValidate()
                        begin
                            DeltaUpdateTotals;
                        end;
                    }
                    field("Invoice Discount Amount"; InvoiceDiscountAmount)
                    {
                        Caption = 'Invoice Discount Amount';
                        ToolTip = 'Specifies a discount amount that is deducted from the value in the Total Incl. VAT field.';
                        ApplicationArea = Suite;
                        AutoFormatType = 1;
                        AutoFormatExpression = "Currency Code";
                        CaptionClass = DocumentTotals.GetInvoiceDiscAmountWithVATAndCurrencyCaption(FIELDCAPTION("Inv. Discount Amount"),Currency.Code);
                        Editable = InvDiscAmountEditable;

                        trigger OnValidate()
                        begin
                            DocumentTotals.PurchaseDocTotalsNotUpToDate;
                            ValidateInvoiceDiscountAmount;
                        end;
                    }
                    field("Invoice Disc. Pct."; InvoiceDiscountPct)
                    {
                        Caption = 'Invoice Discount %';
                        ToolTip = 'Specifies a discount percentage that is granted if criteria that you have set up for the customer are met.';
                        ApplicationArea = Suite;
                        DecimalPlaces = 0 : 2;
                        Editable = InvDiscAmountEditable;

                        trigger OnValidate()
                        begin
                            DocumentTotals.PurchaseDocTotalsNotUpToDate;
                            AmountWithDiscountAllowed := DocumentTotals.CalcTotalPurchAmountOnlyDiscountAllowed(Rec);
                            InvoiceDiscountAmount := ROUND(AmountWithDiscountAllowed * InvoiceDiscountPct / 100,Currency."Amount Rounding Precision");
                            ValidateInvoiceDiscountAmount;
                        end;
                    }
                }
                group(Control15)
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
            group(Action1906587504)
            {
                Caption = 'F&unctions';
                Image = Action;
                action(Action1901312904)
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
                action(Action1901313304)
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
                group(Action1901991404)
                {
                    Caption = 'Item Availability by';
                    Image = ItemAvailability;
                    action(Action5)
                    {
                        Caption = 'Event';
                        ToolTip = 'View how the actual and the projected available balance of an item will develop over time according to supply and demand events.';
                        ApplicationArea = Suite;
                        Image = Event;

                        trigger OnAction()
                        begin
                            PurchAvailabilityMgt.ShowItemAvailabilityFromPurchLine(Rec,"Item Availability Type"::"Event")
                        end;
                    }
                    action(Action1900205704)
                    {
                        Caption = 'Period';
                        ToolTip = 'View the projected quantity of the item over time according to time periods, such as day, week, or month.';
                        ApplicationArea = Suite;
                        Image = Period;

                        trigger OnAction()
                        begin
                            PurchAvailabilityMgt.ShowItemAvailabilityFromPurchLine(Rec,"Item Availability Type"::Period)
                        end;
                    }
                    action(Action1901652104)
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
                    action(Action1901313404)
                    {
                        AccessByPermission = tabledata Location = R;
                        Caption = 'Location';
                        ToolTip = 'View the actual and projected quantity of the item per location.';
                        ApplicationArea = Suite;
                        Image = Warehouse;

                        trigger OnAction()
                        begin
                            PurchAvailabilityMgt.ShowItemAvailabilityFromPurchLine(Rec,"Item Availability Type"::Location)
                        end;
                    }
                    action(Action3)
                    {
                        Caption = 'BOM Level';
                        ToolTip = 'View availability figures for items on bills of materials that show how many units of a parent item you can make based on the availability of child items.';
                        ApplicationArea = Suite;
                        Image = BOMLevel;

                        trigger OnAction()
                        begin
                            PurchAvailabilityMgt.ShowItemAvailabilityFromPurchLine(Rec,"Item Availability Type"::BOM)
                        end;
                    }
                }
                group(Action1903868004)
                {
                    Caption = 'Unposted Lines';
                    Image = Order;
                    action(Action1903100004)
                    {
                        Caption = 'Orders';
                        ToolTip = 'View related purchase orders.';
                        ApplicationArea = Suite;
                        Image = Document;

                        trigger OnAction()
                        begin
                            ShowOrders;
                        end;
                    }
                    action(Action1900546404)
                    {
                        Caption = 'Invoices';
                        ToolTip = 'View a list of ongoing purchase invoices for the order.';
                        ApplicationArea = Suite;
                        Image = Invoice;

                        trigger OnAction()
                        begin
                            ShowInvoices;
                        end;
                    }
                    action(Action1903098504)
                    {
                        AccessByPermission = tabledata "Return Shipment Header" = R;
                        Caption = 'Return Orders';
                        ToolTip = 'Open the list of ongoing return orders.';
                        ApplicationArea = Suite;
                        Image = ReturnOrder;

                        trigger OnAction()
                        begin
                            ShowReturnOrders;
                        end;
                    }
                    action(Action1901992804)
                    {
                        Caption = 'Credit Memos';
                        ToolTip = 'View a list of ongoing credit memos for the order.';
                        ApplicationArea = Suite;
                        Image = CreditMemo;

                        trigger OnAction()
                        begin
                            ShowCreditMemos;
                        end;
                    }
                }
                group(Action1901314404)
                {
                    Caption = 'Posted Lines';
                    Image = Post;
                    action(Action1900296804)
                    {
                        Caption = 'Receipts';
                        ToolTip = 'View a list of posted purchase receipts for the order.';
                        ApplicationArea = Suite;
                        Image = PostedReceipts;

                        trigger OnAction()
                        begin
                            ShowPostedReceipts;
                        end;
                    }
                    action(Action1904522204)
                    {
                        Caption = 'Invoices';
                        ToolTip = 'View a list of ongoing purchase invoices for the order.';
                        ApplicationArea = Suite;
                        Image = Invoice;

                        trigger OnAction()
                        begin
                            ShowPostedInvoices;
                        end;
                    }
                    action(Action1903926304)
                    {
                        Caption = 'Return Receipts';
                        ToolTip = 'View a list of posted return receipts for the order.';
                        ApplicationArea = Suite;
                        Image = ReturnReceipt;

                        trigger OnAction()
                        begin
                            ShowPostedReturnReceipts;
                        end;
                    }
                    action(Action1902056104)
                    {
                        Caption = 'Credit Memos';
                        ToolTip = 'View a list of ongoing credit memos for the order.';
                        ApplicationArea = Suite;
                        Image = CreditMemo;

                        trigger OnAction()
                        begin
                            ShowPostedCreditMemos;
                        end;
                    }
                }
                action(Action1906874004)
                {
                    AccessByPermission = tabledata Dimension = R;
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';
                    ApplicationArea = Dimensions;
                    Image = Dimensions;

                    trigger OnAction()
                    begin
                        ShowDimensions;
                    end;
                }
                action(Action1900978604)
                {
                    Caption = 'Co&mments';
                    ToolTip = 'View or add comments for the record.';
                    ApplicationArea = Suite;
                    Image = ViewComments;

                    trigger OnAction()
                    begin
                        ShowLineComments;
                    end;
                }
                action(DocumentLineTracking)
                {
                    Caption = 'Document &Line Tracking';
                    ToolTip = 'View related open, posted, or archived documents or document lines.';
                    ApplicationArea = Basic, Suite;
                    Image = Navigate;

                    trigger OnAction()
                    begin
                        ShowDocumentLineTracking;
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
        PurchLine: Record "Purchase Line";
        CurrentPurchLine: Record "Purchase Line";
        Currency: Record Currency;
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        TransferExtendedText: Codeunit "Transfer Extended Text";
        ItemAvailFormsMgt: Codeunit "Item Availability Forms Mgt";
        PurchCalcDiscByType: Codeunit "Purch - Calc Disc. By Type";
        DocumentTotals: Codeunit "Document Totals";
        ShortcutDimCode: array[8] of Code[20];
        VATAmount: Decimal;
        InvoiceDiscountAmount: Decimal;
        InvoiceDiscountPct: Decimal;
        AmountWithDiscountAllowed: Decimal;
        InvDiscAmountEditable: Boolean;
        DimVisible1: Boolean;
        DimVisible2: Boolean;
        DimVisible3: Boolean;
        DimVisible4: Boolean;
        DimVisible5: Boolean;
        DimVisible6: Boolean;
        DimVisible7: Boolean;
        DimVisible8: Boolean;
        UpdateInvDiscountQst: Label 'One or more lines have been invoiced. The discount distributed to invoiced lines will not be taken into account.\\Do you want to update the invoice discount?';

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
        CODEUNIT.RUN(CODEUNIT::"Purch.-Explode BOM",Rec);
        DocumentTotals.PurchaseDocTotalsNotUpToDate;
    end;

    procedure InsertExtendedText(Unconditionally: Boolean)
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
        InvDiscAmountEditable := CurrPage.EDITABLE AND NOT PurchasesPayablesSetup."Calc. Inv. Discount";
    end;

    local procedure ShowOrders()
    begin
        CurrentPurchLine := Rec;
        PurchLine.RESET;
        PurchLine.SETCURRENTKEY("Document Type","Blanket Order No.","Blanket Order Line No.");
        PurchLine.SETRANGE("Document Type",PurchLine."Document Type"::Order);
        PurchLine.SETRANGE("Blanket Order No.",CurrentPurchLine."Document No.");
        PurchLine.SETRANGE("Blanket Order Line No.",CurrentPurchLine."Line No.");
        PAGE.RUNMODAL(PAGE::"Purchase Lines",PurchLine);
    end;

    local procedure ShowInvoices()
    begin
        CurrentPurchLine := Rec;
        PurchLine.RESET;
        PurchLine.SETCURRENTKEY("Document Type","Blanket Order No.","Blanket Order Line No.");
        PurchLine.SETRANGE("Document Type",PurchLine."Document Type"::Invoice);
        PurchLine.SETRANGE("Blanket Order No.",CurrentPurchLine."Document No.");
        PurchLine.SETRANGE("Blanket Order Line No.",CurrentPurchLine."Line No.");
        PAGE.RUNMODAL(PAGE::"Purchase Lines",PurchLine);
    end;

    local procedure ShowReturnOrders()
    begin
        CurrentPurchLine := Rec;
        PurchLine.RESET;
        PurchLine.SETCURRENTKEY("Document Type","Blanket Order No.","Blanket Order Line No.");
        PurchLine.SETRANGE("Document Type",PurchLine."Document Type"::"Return Order");
        PurchLine.SETRANGE("Blanket Order No.",CurrentPurchLine."Document No.");
        PurchLine.SETRANGE("Blanket Order Line No.",CurrentPurchLine."Line No.");
        PAGE.RUNMODAL(PAGE::"Purchase Lines",PurchLine);
    end;

    local procedure ShowCreditMemos()
    begin
        CurrentPurchLine := Rec;
        PurchLine.RESET;
        PurchLine.SETCURRENTKEY("Document Type","Blanket Order No.","Blanket Order Line No.");
        PurchLine.SETRANGE("Document Type",PurchLine."Document Type"::"Credit Memo");
        PurchLine.SETRANGE("Blanket Order No.",CurrentPurchLine."Document No.");
        PurchLine.SETRANGE("Blanket Order Line No.",CurrentPurchLine."Line No.");
        PAGE.RUNMODAL(PAGE::"Purchase Lines",PurchLine);
    end;

    local procedure ShowPostedReceipts()
    var
        PurchRcptLine: Record "Purch. Rcpt. Line";
    begin
        CurrentPurchLine := Rec;
        PurchRcptLine.RESET;
        PurchRcptLine.SETCURRENTKEY("Blanket Order No.","Blanket Order Line No.");
        PurchRcptLine.SETRANGE("Blanket Order No.",CurrentPurchLine."Document No.");
        PurchRcptLine.SETRANGE("Blanket Order Line No.",CurrentPurchLine."Line No.");
        PAGE.RUNMODAL(PAGE::"Posted Purchase Receipt Lines",PurchRcptLine);
    end;

    local procedure ShowPostedInvoices()
    var
        PurchInvLine: Record "Purch. Inv. Line";
    begin
        CurrentPurchLine := Rec;
        PurchInvLine.RESET;
        PurchInvLine.SETCURRENTKEY("Blanket Order No.","Blanket Order Line No.");
        PurchInvLine.SETRANGE("Blanket Order No.",CurrentPurchLine."Document No.");
        PurchInvLine.SETRANGE("Blanket Order Line No.",CurrentPurchLine."Line No.");
        PAGE.RUNMODAL(PAGE::"Posted Purchase Invoice Lines",PurchInvLine);
    end;

    local procedure ShowPostedReturnReceipts()
    var
        ReturnShptLine: Record "Return Shipment Line";
    begin
        CurrentPurchLine := Rec;
        ReturnShptLine.RESET;
        ReturnShptLine.SETCURRENTKEY("Blanket Order No.","Blanket Order Line No.");
        ReturnShptLine.SETRANGE("Blanket Order No.",CurrentPurchLine."Document No.");
        ReturnShptLine.SETRANGE("Blanket Order Line No.",CurrentPurchLine."Line No.");
        PAGE.RUNMODAL(PAGE::"Posted Return Shipment Lines",ReturnShptLine);
    end;

    local procedure ShowPostedCreditMemos()
    var
        PurchCrMemoLine: Record "Purch. Cr. Memo Line";
    begin
        CurrentPurchLine := Rec;
        PurchCrMemoLine.RESET;
        PurchCrMemoLine.SETCURRENTKEY("Blanket Order No.","Blanket Order Line No.");
        PurchCrMemoLine.SETRANGE("Blanket Order No.",CurrentPurchLine."Document No.");
        PurchCrMemoLine.SETRANGE("Blanket Order Line No.",CurrentPurchLine."Line No.");
        PAGE.RUNMODAL(PAGE::"Posted Purchase Cr. Memo Lines",PurchCrMemoLine);
    end;

    local procedure NoOnAfterValidate()
    begin
        InsertExtendedText(FALSE);
    end;

    local procedure CrossReferenceNoOnAfterValidat()
    begin
        InsertExtendedText(FALSE);
    end;

    procedure ShowDocumentLineTracking()
    var
        DocumentLineTracking: Page "Document Line Tracking";
    begin
        CLEAR(DocumentLineTracking);
        DocumentLineTracking.SetSourceDoc("Document Line Source Type"::"Blanket Purchase Order","Document No.","Line No.","Blanket Order No.","Blanket Order Line No.",'',0);
        DocumentLineTracking.RUNMODAL;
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
    begin
        PurchasesPayablesSetup.GET;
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
        CLEAR(DocumentTotals);
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        InitType;
        CLEAR(ShortcutDimCode);
    end;

    trigger OnModifyRecord(): Boolean
    begin
        DocumentTotals.PurchaseCheckIfDocumentChanged(Rec,xRec);
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        DocumentTotals.PurchaseDocTotalsNotUpToDate;
    end;

    trigger OnAfterGetCurrRecord()
    begin
        GetTotalsPurchaseHeader;
        CalculateTotals;
        UpdateEditableOnRow;
    end;
}

page 70060 "Purchase Requisition Subform"
{
    Caption = 'Lines';
    MultipleNewLines = true;
    LinksAllowed = false;
    SourceTable = "Purchase Line";
    DelayedInsert = true;
    SourceTableView = where("Document Type" = filter("Purchase Requisition"));
    PageType = ListPart;
    AutoSplitKey = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field("Procurement Plan"; "Procurement Plan")
                {
                    Caption = 'Budget';
                    Visible = false;
                }
                field("Procurement Plan Item"; "Procurement Plan Item")
                {
                    Caption = 'Plan Item';
                    TableRelation = "Procurement Plan 1"."Plan Item No" where("Plan Year" = field("Procurement Plan"), "Department Code" = field("Shortcut Dimension 1 Code"));
                    Visible = true;

                    trigger OnValidate()
                    begin
                        QuantityEditable:=FALSE;
                        LineAmountEditable:=FALSE;
                        AmountEditable:=FALSE;
                        DirectAmtEditable:=FALSE;
                        Planitems.RESET;
                        Planitems.SETRANGE("Plan Item No","Procurement Plan Item");
                        IF Planitems.FIND('-') THEN BEGIN
                          IF Planitems."Procurement Type"= Planitems."Procurement Type"::Goods THEN BEGIN
                                QuantityEditable:=TRUE;
                                LineAmountEditable:=TRUE;
                                DirectAmtEditable:=TRUE;
                                AmountEditable:=FALSE;
                           END;
                           IF  Planitems."Procurement Type"= Planitems."Procurement Type"::Service THEN BEGIN
                                QuantityEditable:=FALSE;
                                LineAmountEditable:=FALSE;
                                 DirectAmtEditable:=TRUE;
                                AmountEditable:=TRUE;
                           END;
                          END;
                    end;
                }
                field("Line No."; "Line No.")
                {
                    Caption = 'No.';
                }
                field(Category; Category)
                {
                    Visible = false;
                }
                field("General Item Category"; "General Item Category")
                {
                }
                field("Item Category"; "Item Category")
                {
                    Visible = false;
                }
                field("Service/Item Code"; "Service/Item Code")
                {
                    Visible = false;
                }
                field(Type; Type)
                {
                    Visible = false;
                    Editable = false;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        FillItem:=FALSE;
                        FillService:=FALSE;
                        IF Type=Type::Item THEN BEGIN
                          MESSAGE('one');
                          FillItem:=TRUE;
                          FillService:=FALSE;
                        END;
                        IF Type=Type::"G/L Account" THEN BEGIN
                           MESSAGE('two');
                          FillItem:=FALSE;
                          FillService:=TRUE;
                        END;
                    end;
                }
                field("No."; "No.")
                {
                    Visible = false;
                    Editable = false;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        ShowShortcutDimCode(ShortcutDimCode);
                        NoOnAfterValidate;
                    end;
                }
                field(Description; Description)
                {
                    Visible = false;
                    ShowMandatory = true;
                }
                field("Item Description"; "Item Description")
                {
                    Visible = false;
                }
                field(Specifications; Specifications)
                {
                    MultiLine = true;

                    trigger OnValidate()
                    begin
                        /*CALCFIELDS(Specifications);
                        Specifications.c

                        CALCFIELDS(Objective);
                        Objective.CREATEINSTREAM(ObjInstr);
                        Obj.READ(ObjInstr);

                        IF ObjText<>FORMAT(Obj) THEN
                        BEGIN
                         CLEAR(Objective);
                         CLEAR(Obj);
                         Obj.ADDTEXT(ObjText);
                         Objective.CREATEOUTSTREAM(ObjOutStr);
                         Obj.WRITE(ObjOutStr);
                         //MODIFY;
                        END;*/
                    end;
                }
                field("Variant Code"; "Variant Code")
                {
                    Visible = false;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    Visible = true;
                }
                field("Job No."; "Job No.")
                {
                    Editable = false;
                }
                field("Job Task No."; "Job Task No.")
                {
                    Editable = false;
                }
                field("Qty. Requested"; "Qty. Requested")
                {
                }
                field("Direct Unit Cost Inc. VAT"; "Direct Unit Cost Inc. VAT")
                {
                    Editable = true;

                    trigger OnValidate()
                    begin
                        CurrPage.UPDATE;
                    end;
                }
                field("Direct Unit Cost"; "Direct Unit Cost")
                {
                    OptionCaption = 'Direct Unit Cost Inc. VAT';
                    BlankZero = true;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        //TESTFIELD(Quantity);
                        //IF "Available Funds"<"Line Amount" THEN
                          //ERROR(Text002,"Available Funds");
                          CurrPage.UPDATE;
                    end;
                }
                field("Unit Cost (LCY)"; "Unit Cost (LCY)")
                {
                    Visible = true;
                }
                field(Amount; Amount)
                {
                    Visible = false;
                }
                field("VAT Prod. Posting Group"; "VAT Prod. Posting Group")
                {
                    Visible = false;
                }
                field("Vote Item"; "Vote Item")
                {
                    Visible = false;
                }
                field("Vote Amount"; "Vote Amount")
                {
                    Visible = false;
                }
                field("Actual To Date"; "Actual To Date")
                {
                    Visible = false;
                }
                field("Approved Unit Cost"; "Approved Unit Cost")
                {
                    Visible = false;
                }
                field("Approved Requisition Amount"; "Approved Requisition Amount")
                {
                    Visible = false;
                }
                field("Budget Commitments"; "Budget Commitments")
                {
                    Visible = false;
                }
                field("Available Funds"; "Available Funds")
                {
                    Visible = false;
                }
                field("Quantity In Store"; "Quantity In Store")
                {
                    Visible = false;
                }
                field("Qty. on Purch. Order"; "Qty. on Purch. Order")
                {
                    Visible = false;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    Visible = false;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    Visible = false;
                }
                field(Control300; ShortcutDimCode[3])
                {
                    CaptionClass = '1,2,3';
                    Visible = false;

                    trigger OnValidate()
                    begin
                        ValidateShortcutDimCode(3,ShortcutDimCode[3]);
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupShortcutDimCode(3,ShortcutDimCode[3]);
                    end;
                }
                field(Control302; ShortcutDimCode[4])
                {
                    CaptionClass = '1,2,4';
                    Visible = false;

                    trigger OnValidate()
                    begin
                        ValidateShortcutDimCode(4,ShortcutDimCode[4]);
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupShortcutDimCode(4,ShortcutDimCode[4]);
                    end;
                }
                field(Control304; ShortcutDimCode[5])
                {
                    CaptionClass = '1,2,5';
                    Visible = false;

                    trigger OnValidate()
                    begin
                        ValidateShortcutDimCode(5,ShortcutDimCode[5]);
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupShortcutDimCode(5,ShortcutDimCode[5]);
                    end;
                }
                field(Control306; ShortcutDimCode[6])
                {
                    CaptionClass = '1,2,6';
                    Visible = false;

                    trigger OnValidate()
                    begin
                        ValidateShortcutDimCode(6,ShortcutDimCode[6]);
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupShortcutDimCode(6,ShortcutDimCode[6]);
                    end;
                }
                field(Control308; ShortcutDimCode[7])
                {
                    CaptionClass = '1,2,7';
                    Visible = false;

                    trigger OnValidate()
                    begin
                        ValidateShortcutDimCode(7,ShortcutDimCode[7]);
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupShortcutDimCode(7,ShortcutDimCode[7]);
                    end;
                }
                field(Control310; ShortcutDimCode[8])
                {
                    CaptionClass = '1,2,8';
                    Visible = false;

                    trigger OnValidate()
                    begin
                        ValidateShortcutDimCode(8,ShortcutDimCode[8]);
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupShortcutDimCode(8,ShortcutDimCode[8]);
                    end;
                }
                field("Gen. Bus. Posting Group"; "Gen. Bus. Posting Group")
                {
                    Visible = false;
                }
                field("Line Discount %"; "Line Discount %")
                {
                    Visible = false;
                }
                field("Line Discount Amount"; "Line Discount Amount")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Action1907935204)
            {
                Caption = '&Line';
                Image = Line;
                group(Action1906421304)
                {
                    Caption = 'Item Availability by';
                    Image = ItemAvailability;
                }
                action(Action1903984904)
                {
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    Image = Dimensions;

                    trigger OnAction()
                    begin
                        ShowDimensions;
                    end;
                }
                action(Action1903079404)
                {
                    Caption = 'Co&mments';
                    Image = ViewComments;

                    trigger OnAction()
                    begin
                        ShowLineComments;
                    end;
                }
                action(ItemChargeAssignment)
                {
                    Caption = 'Item Charge &Assignment';

                    trigger OnAction()
                    begin
                        ShowItemChargeAssgnt;
                    end;
                }
            }
            group(Action1906587504)
            {
                Caption = 'F&unctions';
                Image = Action;
                action(Action1901312904)
                {
                    Caption = 'E&xplode BOM';
                    Image = ExplodeBOM;

                    trigger OnAction()
                    begin
                        ExplodeBOM;
                    end;
                }
                action("Insert Ext. Texts")
                {
                    Caption = 'Insert &Ext. Texts';
                    Image = Text;

                    trigger OnAction()
                    begin
                        InsertExtendedText(TRUE);
                    end;
                }
                action(Reserve)
                {
                    Ellipsis = true;
                    Caption = '&Reserve';
                    Image = Reserve;

                    trigger OnAction()
                    begin
                        FIND;
                        ShowReservation;
                    end;
                }
                action(OrderTracking)
                {
                    Caption = 'Order &Tracking';
                    Image = OrderTracking;

                    trigger OnAction()
                    begin
                        ShowTracking;
                    end;
                }
            }
            group(Action1905926804)
            {
                Caption = 'O&rder';
                Image = Order;
                group(Action1903621804)
                {
                    Caption = 'Dr&op Shipment';
                    Image = Delivery;
                    action(Action1903563204)
                    {
                        Caption = 'Sales &Order';
                        Image = Document;

                        trigger OnAction()
                        begin
                            OpenSalesOrderForm;
                        end;
                    }
                }
                group(Action1903169104)
                {
                    Caption = 'Speci&al Order';
                    Image = SpecialOrder;
                    action(Action1901038504)
                    {
                        Caption = 'Sales &Order';
                        Image = Document;

                        trigger OnAction()
                        begin
                            OpenSpecOrderSalesOrderForm;
                        end;
                    }
                }
            }
        }
    }

    var
        TransferExtendedText: Codeunit "Transfer Extended Text";
        ItemAvailFormsMgt: Codeunit "Item Availability Forms Mgt";
        ShortcutDimCode: array[8] of Code[20];
        UpdateAllowedVar: Boolean;
        Text000: Label 'Unable to execute this function while in view only mode.';
        PurchHeader: Record "Purchase Header";
        PurchPriceCalcMgt: Codeunit "Purch. Price Calc. Mgt.";
        Text001: Label 'You cannot use the Explode BOM function because a prepayment of the purchase order has been invoiced.';
        Text002: Label 'The Amount Requested is more than the available funds.The available funds are Kshs. %1';
        "----------Editable.............................................................": Integer;
        AmountEditable: Boolean;
        LineAmountEditable: Boolean;
        QuantityEditable: Boolean;
        DirectAmtEditable: Boolean;
        FillItem: Boolean;
        FillService: Boolean;
        Planitems: Record "Procurement Plan 1";
        "-------------Added for Approved PRQ------------------------------------": Integer;
        LineNumberEditable: Boolean;
        SpecificationEditable: Boolean;
        UOMEditable: Boolean;
        QTYRquestedEditable: Boolean;
        PHeader: Record "Purchase Header";

    procedure ApproveCalcInvDisc()
    begin
        CODEUNIT.RUN(CODEUNIT::"Purch.-Disc. (Yes/No)",Rec);
    end;

    procedure CalcInvDisc()
    begin
        CODEUNIT.RUN(CODEUNIT::"Purch.-Calc.Discount",Rec);
    end;

    procedure ExplodeBOM()
    begin
        IF "Prepmt. Amt. Inv." <> 0 THEN
          ERROR(Text001);
        CODEUNIT.RUN(CODEUNIT::"Purch.-Explode BOM",Rec);
    end;

    procedure OpenSalesOrderForm()
    var
        SalesHeader: Record "Sales Header";
        SalesOrder: Page "Sales Order";
    begin
        TESTFIELD("Sales Order No.");
        SalesHeader.SETRANGE("No.","Sales Order No.");
        SalesOrder.SETTABLEVIEW(SalesHeader);
        SalesOrder.EDITABLE := FALSE;
        SalesOrder.RUN;
    end;

    procedure InsertExtendedText(Unconditionally: Boolean)
    begin
    end;

    procedure ShowTracking()
    var
        TrackingForm: Page "Order Tracking";
    begin
    end;

    procedure OpenSpecOrderSalesOrderForm()
    var
        SalesHeader: Record "Sales Header";
        SalesOrder: Page "Sales Order";
    begin
        TESTFIELD("Special Order Sales No.");
        SalesHeader.SETRANGE("No.","Special Order Sales No.");
        SalesOrder.SETTABLEVIEW(SalesHeader);
        SalesOrder.EDITABLE := FALSE;
        SalesOrder.RUN;
    end;

    procedure UpdateForm(SetSaveRecord: Boolean)
    begin
        CurrPage.UPDATE(SetSaveRecord);
    end;

    procedure SetUpdateAllowed(UpdateAllowed: Boolean)
    begin
        UpdateAllowedVar := UpdateAllowed;
    end;

    procedure UpdateAllowed(): Boolean
    begin
        IF UpdateAllowedVar = FALSE THEN BEGIN
          MESSAGE(Text000);
          EXIT(FALSE);
        END;
        EXIT(TRUE);
    end;

    procedure ShowPrices()
    begin
    end;

    procedure ShowLineDisc()
    begin
    end;

    local procedure NoOnAfterValidate()
    begin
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

    trigger OnOpenPage()
    begin
        LineNumberEditable:=FALSE;
        SpecificationEditable:=FALSE;
        UOMEditable:=FALSE;
        QTYRquestedEditable:=FALSE;


        PHeader.RESET;
        PHeader.SETRANGE("No.","Document No.");
        IF PHeader.FIND('-') THEN BEGIN
          IF (PHeader.Status=PHeader.Status::Open) THEN BEGIN
            MESSAGE('Testing one');
              LineNumberEditable:=TRUE;
              SpecificationEditable:=TRUE;
              UOMEditable:=TRUE;
              QTYRquestedEditable:=TRUE;
          END;

          IF (PHeader.Status<>PHeader.Status::Released) THEN BEGIN
              MESSAGE('Testing two');
              LineNumberEditable:=FALSE;
              SpecificationEditable:=FALSE;
              UOMEditable:=FALSE;
              QTYRquestedEditable:=FALSE;
          END;
         END;
    end;

    trigger OnAfterGetRecord()
    begin
        ShowShortcutDimCode(ShortcutDimCode);
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        InitType;
        CLEAR(ShortcutDimCode);

        LineNumberEditable:=FALSE;
        SpecificationEditable:=FALSE;
        UOMEditable:=FALSE;
        QTYRquestedEditable:=FALSE;


        PHeader.RESET;
        PHeader.SETRANGE("No.","Document No.");
        IF PHeader.FIND('-') THEN BEGIN
          "Procurement Plan":=PHeader."Procurement Plan";
          IF (PHeader.Status=PHeader.Status::Open) THEN BEGIN
              LineNumberEditable:=TRUE;
              SpecificationEditable:=TRUE;
              UOMEditable:=TRUE;
              QTYRquestedEditable:=TRUE;
          END;

          IF (PHeader.Status<>PHeader.Status::Released) THEN BEGIN
              LineNumberEditable:=FALSE;
              SpecificationEditable:=FALSE;
              UOMEditable:=FALSE;
              QTYRquestedEditable:=FALSE;
          END;
        END;
    end;

    trigger OnDeleteRecord(): Boolean
    var
        ReservePurchLine: Codeunit "Purch. Line-Reserve";
    begin
    end;
}

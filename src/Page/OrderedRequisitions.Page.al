page 50066 "Ordered Requisitions"
{
    Editable = true;
    Caption = 'Lines';
    MultipleNewLines = true;
    LinksAllowed = false;
    SourceTable = "Purchase Line";
    DelayedInsert = true;
    SourceTableView = where("Document Type" = filter("Store Requisition"), Ordered = const(true), Status = const(Released), "Fully Issued" = const(false));
    PageType = List;
    AutoSplitKey = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field(Ordered; Ordered)
                {
                }
                field("Ordered by"; "Ordered by")
                {
                }
                field("Order Creation date"; "Order Creation date")
                {
                }
                field("Order Creation Time"; "Order Creation Time")
                {
                }
                field(Select2; Select2)
                {
                }
                field("PO Number"; "PO Number")
                {
                }
                field("Document No."; "Document No.")
                {
                    Editable = false;
                }
                field(Category; Category)
                {
                    Editable = false;
                }
                field("Service/Item Code"; "Service/Item Code")
                {
                    Editable = false;
                }
                field(Quantity; Quantity)
                {
                }
                field(Type; Type)
                {
                    Editable = false;
                }
                field("No."; "No.")
                {
                    Editable = false;

                    trigger OnValidate()
                    begin
                        ShowShortcutDimCode(ShortcutDimCode);
                        NoOnAfterValidate;
                    end;
                }
                field(Description; Description)
                {
                    Editable = false;
                }
                field("Direct Unit Cost"; "Direct Unit Cost")
                {
                    BlankZero = true;
                    Editable = false;
                }
                field("Unit Cost (LCY)"; "Unit Cost (LCY)")
                {
                    Visible = false;
                    Editable = false;
                }
                field("VAT %"; "VAT %")
                {
                    Editable = false;
                }
                field("VAT Prod. Posting Group"; "VAT Prod. Posting Group")
                {
                    Editable = false;
                }
                field("Line Amount"; "Line Amount")
                {
                    BlankZero = true;
                    Editable = false;
                }
                field(Amount; Amount)
                {
                }
                field("Amount Including VAT"; "Amount Including VAT")
                {
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    Visible = true;
                    Editable = false;
                }
                field(Control300; ShortcutDimCode[3])
                {
                    CaptionClass = '1,2,3';
                    Visible = true;
                    Editable = false;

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
                    Visible = true;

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
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Action1903621804)
            {
                Caption = 'Purchase Order';
                Image = Delivery;
                action(Action1903563204)
                {
                    Caption = 'Add to Purchase Order';
                    Promoted = true;
                    Visible = false;
                    PromotedIsBig = true;
                    Image = AddAction;

                    trigger OnAction()
                    begin
                        //OpenSalesOrderForm;



                        IF CONFIRM('Are you sure you would like to Create LPOs from the selected items?',FALSE)=TRUE THEN BEGIN

                        ReqLine.RESET;
                        ReqLine.SETRANGE(ReqLine."Document Type",ReqLine."Document Type"::"Store Requisition");
                        ReqLine.SETRANGE(ReqLine.Select2,TRUE);
                        ReqLine.SETRANGE(ReqLine.Ordered,FALSE);
                        ReqLine.SETRANGE(ReqLine."Fully Issued",FALSE);
                        ReqLine.SETRANGE(ReqLine.Category,ReqLine.Category::Item);

                        IF ReqLine.FIND('-') THEN BEGIN
                        REPEAT
                         //MESSAGE('%1',ReqLine."No.");

                        PURCHLINE.RESET;
                        PURCHLINE.SETRANGE(PURCHLINE."Document Type",PURCHLINE."Document Type"::Order);
                        PURCHLINE.SETRANGE(PURCHLINE."Document No.",ReqLine."PO Number");

                        IF PURCHLINE.FIND('-')  THEN  BEGIN
                        REPEAT
                         LineNo:=PURCHLINE."Line No.";
                         //MESSAGE('%1',ReqLine."No.");
                         UNTIL PURCHLINE.NEXT=0;
                        END ELSE BEGIN

                         LineNo:=0;
                         END;



                        //MESSAGE('%1',ReqLine."No.");
                        PURCHLINE.RESET;
                        PURCHLINE.SETRANGE(PURCHLINE."Document Type",PURCHLINE."Document Type"::Order);
                        PURCHLINE.SETRANGE(PURCHLINE."Document No.",ReqLine."PO Number");
                        PURCHLINE.SETRANGE(PURCHLINE.Type,ReqLine.Type);
                        PURCHLINE.SETRANGE(PURCHLINE."No.",ReqLine."No.");

                        IF PURCHLINE.FINDFIRST=FALSE  THEN BEGIN

                         // MESSAGE('%1',ReqLine."Service/Item Code");

                        //MESSAGE('%1',ReqLine."No.");
                        PURCHLINE.INIT;
                        PURCHLINE."Line No.":=LineNo+10000;

                        PURCHLINE."Document Type":=PURCHLINE."Document Type"::Order;
                        PURCHLINE."Document No.":=ReqLine."PO Number";

                        PURCHLINE.Type:=ReqLine.Type;
                        //PURCHLINE.VALIDATE(PURCHLINE.Type);
                        PURCHLINE."No.":=ReqLine."No.";
                        IF Type=Type::"G/L Account" THEN BEGIN
                        IF Acct.GET(ReqLine."No.") THEN BEGIN
                        PURCHLINE."Gen. Bus. Posting Group":=Acct."Gen. Bus. Posting Group";
                        PURCHLINE."Gen. Prod. Posting Group":=Acct."Gen. Prod. Posting Group";
                        PURCHLINE."VAT Bus. Posting Group":=Acct."VAT Bus. Posting Group";
                        PURCHLINE."VAT Prod. Posting Group":=Acct."VAT Prod. Posting Group";
                        END;

                        END;
                        PURCHLINE.Category:=ReqLine.Category;
                        //PURCHLINE.VALIDATE(PURCHLINE.Category);
                        PURCHLINE."Item Category":=ReqLine."Item Category";

                        PURCHLINE."Service/Item Code":=ReqLine."Service/Item Code";
                        PURCHLINE."Location Code":=ReqLine."Location Code";
                        //PURCHLINE.VALIDATE(PURCHLINE."Service/Item Code");
                        //PURCHLINE.Type:=ReqLine.Type;
                        //PURCHLINE.VALIDATE(PURCHLINE.Type);
                        PURCHLINE.Quantity:=ReqLine."Qty. Requested";
                        PURCHLINE."Dimension Set ID":=ReqLine."Dimension Set ID";
                        PURCHLINE.VALIDATE(PURCHLINE."Dimension Set ID");
                        PURCHLINE.INSERT(TRUE);
                         //MESSAGE('%1',PURCHLINE."Service/Item Code");
                        //END;
                        PURCHLINE.VALIDATE("Service/Item Code");
                        PURCHLINE."Requisition No.":=ReqLine."No.";

                        IF PURCHLINE.Type=PURCHLINE.Type::"G/L Account" THEN BEGIN
                        PURCHLINE.VALIDATE(PURCHLINE."No.");
                        PURCHLINE.MODIFY;
                         END;
                        //PURCHLINE.VALIDATE("Service/Item Code");
                        //PURCHLINE.VALIDATE(PURCHLINE.Category);
                        PURCHLINE.VALIDATE(PURCHLINE.Quantity);
                        LineNo:=LineNo+10000;
                        //END;


                        //MESSAGE('%1',ReqLine."No.");
                         ReqLine2.RESET;
                         ReqLine2.SETRANGE(ReqLine2.Type,ReqLine.Type);
                         ReqLine2.SETRANGE(ReqLine2."No.",ReqLine."No.");
                         ReqLine2.SETRANGE(ReqLine2.Select2,TRUE);
                         ReqLine2.SETFILTER(ReqLine2."Document No.",'>=%1',ReqLine."Document No.");
                         ReqLine2.SETFILTER(ReqLine2."Line No.",'<>%1',ReqLine."Line No.");

                        IF ReqLine2.FIND('-') THEN BEGIN

                        REPEAT
                        //MESSAGE('%1',ReqLine2."No.");
                        PURCHLINE.RESET;
                        PURCHLINE.SETRANGE(PURCHLINE."Document Type",PURCHLINE."Document Type"::Order);
                        PURCHLINE.SETRANGE(PURCHLINE."Document No.",ReqLine."PO Number");
                        PURCHLINE.SETRANGE(PURCHLINE.Type,ReqLine.Type);
                        PURCHLINE.SETRANGE(PURCHLINE."No.",ReqLine."No.");

                        IF PURCHLINE.FINDFIRST  THEN BEGIN
                        PURCHLINE.Quantity:=PURCHLINE.Quantity+ReqLine2."Qty. Requested";
                        PURCHLINE.VALIDATE(PURCHLINE.Quantity);
                        PURCHLINE.MODIFY;
                        END;


                        UNTIL ReqLine2.NEXT=0;
                        END;

                          END;
                        UNTIL ReqLine.NEXT=0;
                        END;

                        ReqLine.RESET;
                        ReqLine.SETRANGE(ReqLine."Document Type",ReqLine."Document Type"::"Store Requisition");
                        ReqLine.SETRANGE(ReqLine.Select2,TRUE);
                        ReqLine.SETRANGE(ReqLine.Ordered,FALSE);


                        IF ReqLine.FIND('-') THEN BEGIN
                        REPEAT

                        PURCHLINE.RESET;
                        PURCHLINE.SETRANGE(PURCHLINE."Document Type",PURCHLINE."Document Type"::Order);
                        PURCHLINE.SETRANGE(PURCHLINE."Document No.",ReqLine."PO Number");
                        PURCHLINE.SETRANGE(PURCHLINE.Type,ReqLine.Type);
                        PURCHLINE.SETRANGE(PURCHLINE."No.",ReqLine."No.");

                        IF PURCHLINE.FINDFIRST  THEN BEGIN
                        PURCHLINE.Category:=ReqLine.Category;
                        PURCHLINE."Service/Item Code":=ReqLine."Service/Item Code";
                        PURCHLINE."Location Code":=ReqLine."Location Code";
                        PURCHLINE.Description:=ReqLine.Description;
                        PURCHLINE.MODIFY;
                        /*

                        //BEGIN--insert line dimension
                         DocDim.RESET;
                         DocDim.SETRANGE(DocDim."Table ID",39);
                         DocDim.SETRANGE(DocDim."Document Type",ReqLine."Document Type");
                         DocDim.SETRANGE(DocDim."Document No.",ReqLine."Document No.");
                         DocDim.SETRANGE(DocDim."Line No.",ReqLine."Line No.");

                         IF DocDim.FIND('-') THEN BEGIN
                         REPEAT

                         IF DocDim2.GET(38,PURCHLINE."Document Type"::Order,PURCHLINE."Document No.",0,DocDim."Dimension Code")
                         THEN BEGIN
                         DocDim2."Dimension Code":=DocDim."Dimension Code";
                         DocDim2.VALIDATE( DocDim2."Dimension Code");
                         DocDim2."Dimension Value Code":=DocDim."Dimension Value Code";
                         DocDim2.VALIDATE(DocDim2."Dimension Value Code");
                         DocDim2."Dimension Code":=DocDim."Dimension Code";
                         DocDim2.MODIFY;

                         END ELSE BEGIN
                         DocDim2.INIT;
                         DocDim2."Table ID":=38;
                         DocDim2."Document Type":=PURCHLINE."Document Type";
                         DocDim2."Document No.":=PURCHLINE."Document No.";
                         DocDim2."Line No.":=0;
                         DocDim2."Dimension Code":=DocDim."Dimension Code";
                         DocDim2.VALIDATE( DocDim2."Dimension Code");
                         DocDim2."Dimension Value Code":=DocDim."Dimension Value Code";
                         DocDim2.VALIDATE(DocDim2."Dimension Value Code");
                         DocDim2.INSERT(TRUE);

                         END;


                         IF DocDim2.GET(39,PURCHLINE."Document Type"::Order,PURCHLINE."Document No.",PURCHLINE."Line No.",DocDim."Dimension Code")
                         THEN BEGIN
                         DocDim2."Dimension Code":=DocDim."Dimension Code";
                         DocDim2.VALIDATE( DocDim2."Dimension Code");
                         DocDim2."Dimension Value Code":=DocDim."Dimension Value Code";
                         DocDim2.VALIDATE(DocDim2."Dimension Value Code");
                         DocDim2."Dimension Code":=DocDim."Dimension Code";
                         DocDim2.MODIFY;

                         END ELSE BEGIN
                         DocDim2.INIT;
                         DocDim2."Table ID":=39;
                         DocDim2."Document Type":=PURCHLINE."Document Type";
                         DocDim2."Document No.":=PURCHLINE."Document No.";
                         DocDim2."Line No.":=PURCHLINE."Line No.";
                         DocDim2."Dimension Code":=DocDim."Dimension Code";
                         DocDim2.VALIDATE( DocDim2."Dimension Code");
                         DocDim2."Dimension Value Code":=DocDim."Dimension Value Code";
                         DocDim2.VALIDATE(DocDim2."Dimension Value Code");
                         DocDim2.INSERT(TRUE);

                         END;

                         UNTIL DocDim.NEXT=0;
                         END;


                        //END--insert line dimension

                         */

                        END;


                        ReqLine.Ordered:=TRUE;
                        ReqLine."Ordered by":=USERID;
                        ReqLine."Order Creation date":=TODAY;
                        ReqLine."Order Creation Time":=TIME;
                        ReqLine.MODIFY;


                        UNTIL ReqLine.NEXT=0;
                        END;


                        /*


                        //MESSAGE('%1',ReqLine."No.");
                         ReqLine2.RESET;
                         ReqLine2.SETRANGE(ReqLine2.Type,ReqLine.Type);
                         ReqLine2.SETRANGE(ReqLine2."No.",ReqLine."No.");
                         ReqLine2.SETFILTER(ReqLine2."Document No.",'>%1',ReqLine."Document No.");

                        IF ReqLine2.FIND('-') THEN BEGIN

                        REPEAT
                        //MESSAGE('%1',ReqLine."No.");
                        PURCHLINE.RESET;
                        PURCHLINE.SETRANGE(PURCHLINE."Document Type",PURCHLINE."Document Type"::Order);
                        PURCHLINE.SETRANGE(PURCHLINE."Document No.",ReqLine."PO Number");
                        PURCHLINE.SETRANGE(PURCHLINE.Type,ReqLine.Type);
                        PURCHLINE.SETRANGE(PURCHLINE."No.",ReqLine."No.");

                        IF PURCHLINE.FINDFIRST  THEN BEGIN
                        PURCHLINE.Quantity:=PURCHLINE.Quantity+ReqLine2."Qty. Requested";
                        PURCHLINE.VALIDATE(PURCHLINE.Quantity);
                        PURCHLINE.MODIFY;
                        END;


                        UNTIL ReqLine2.NEXT=0;
                        END;


                        */

                        END;
                    end;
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
        PO: Record "Purchase Header";
        PURCHLINE: Record "Purchase Line";
        ReqLine: Record "Purchase Line";
        ReqLine2: Record "Purchase Line";
        LineNo: Integer;
        Acct: Record "G/L Account";
        DocDim: Record "Dimension Set Entry";
        DocDim2: Record "Dimension Set Entry";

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
        IF TransferExtendedText.PurchCheckIfAnyExtText(Rec,Unconditionally) THEN BEGIN
          CurrPage.SAVERECORD;
          TransferExtendedText.InsertPurchExtText(Rec);
        END;
        IF TransferExtendedText.MakeUpdate THEN
          UpdateForm(TRUE);
    end;

    procedure ShowTracking()
    var
        TrackingForm: Page "Order Tracking";
    begin
        TrackingForm.SetPurchLine(Rec);
        TrackingForm.RUNMODAL;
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
        PurchHeader.GET("Document Type","Document No.");
        CLEAR(PurchPriceCalcMgt);
        PurchPriceCalcMgt.GetPurchLinePrice(PurchHeader,Rec);
    end;

    procedure ShowLineDisc()
    begin
        PurchHeader.GET("Document Type","Document No.");
        CLEAR(PurchPriceCalcMgt);
        PurchPriceCalcMgt.GetPurchLineLineDisc(PurchHeader,Rec);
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

    trigger OnAfterGetRecord()
    begin
        ShowShortcutDimCode(ShortcutDimCode);
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        InitType;
        CLEAR(ShortcutDimCode);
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
    end;
}

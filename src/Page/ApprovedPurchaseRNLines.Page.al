page 70063 "Approved Purchase RN Lines"
{
    Caption = 'Approved PRN Lines';
    MultipleNewLines = true;
    InsertAllowed = false;
    DeleteAllowed = false;
    LinksAllowed = false;
    SourceTable = "Purchase Line";
    DelayedInsert = true;
    SourceTableView = where("Document Type" = filter("Purchase Requisition"), Ordered = const(false), Status = const(Released), "Fully Issued" = const(false));
    PageType = List;
    AutoSplitKey = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field(Select2; Select2)
                {
                }
                field("Dimension Set ID"; "Dimension Set ID")
                {
                    Visible = false;
                }
                field("Document Type"; "Document Type")
                {
                    Visible = false;
                }
                field(Ordered; Ordered)
                {
                    Visible = false;
                }
                field(Decision; Decision)
                {
                    Visible = false;
                }
                field("PO Type"; "PO Type")
                {
                }
                field("Procurement Plan"; "Procurement Plan")
                {
                }
                field("Procurement Plan Item"; "Procurement Plan Item")
                {
                }
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
                {
                }
                field("PO Number"; "PO Number")
                {
                    Visible = false;
                }
                field("Selected By"; "Selected By")
                {
                    Editable = false;
                }
                field("Document No."; "Document No.")
                {
                    Editable = false;
                }
                field("Requestor ID"; "Requestor ID")
                {
                }
                field(Category; Category)
                {
                    Editable = false;
                }
                field("Service/Item Code"; "Service/Item Code")
                {
                    Editable = false;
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
                field("Type of Vehicle"; "Type of Vehicle")
                {
                }
                field("Vehicle Description"; "Vehicle Description")
                {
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
                field("Gen. Bus. Posting Group"; "Gen. Bus. Posting Group")
                {
                }
                field("Gen. Prod. Posting Group"; "Gen. Prod. Posting Group")
                {
                }
                field("VAT Prod. Posting Group"; "VAT Prod. Posting Group")
                {
                    Visible = false;
                    Editable = false;
                }
                field(Amount; Amount)
                {
                }
                field("Amount Including VAT"; "Amount Including VAT")
                {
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


                        IF CONFIRM(Text002,FALSE)=TRUE THEN BEGIN

                        ReqLine.RESET;
                        ReqLine.SETRANGE(ReqLine."Document Type",ReqLine."Document Type"::"Purchase Requisition");
                        ReqLine.SETRANGE(ReqLine.Select2,TRUE);
                        ReqLine.SETRANGE(ReqLine.Ordered,FALSE);

                        ReqLine.SETRANGE(ReqLine."Selected By",USERID);
                        //ReqLine.SETFILTER(ReqLine.Category,'<>%1',ReqLine.Category::Item);
                        IF ReqLine.FIND('-') THEN BEGIN
                        REPEAT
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

                        /*


                        //MESSAGE('%1',ReqLine."No.");
                        PURCHLINE.RESET;
                        PURCHLINE.SETRANGE(PURCHLINE."Document Type",PURCHLINE."Document Type"::Order);
                        PURCHLINE.SETRANGE(PURCHLINE."Document No.",ReqLine."PO Number");
                        PURCHLINE.SETRANGE(PURCHLINE.Type,ReqLine.Type);
                        PURCHLINE.SETRANGE(PURCHLINE."No.",ReqLine."No.");

                        IF PURCHLINE.FINDFIRST=FALSE  THEN BEGIN
                        repeat
                         // MESSAGE('%1',ReqLine."Service/Item Code");


                        */


                        //MESSAGE('%1',ReqLine."No.");
                        PURCHLINE.INIT;
                        PURCHLINE."Line No.":=LineNo+10000;

                        PURCHLINE."Document Type":=PURCHLINE."Document Type"::Order;
                        PURCHLINE."Document No.":=ReqLine."PO Number";
                        //MESSAGE('%1',ReqLine."No.");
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
                        //PURCHLINE.VALIDATE(PURCHLINE.Quantity);

                        IF PURCHLINE.Type=PURCHLINE.Type::"G/L Account" THEN BEGIN
                        PURCHLINE."Job No.":=ReqLine."Job No.";

                        PURCHLINE."Job Task No.":=ReqLine."Job Task No.";


                        END;

                        PURCHLINE.INSERT(TRUE);
                        //MESSAGE('%1',PURCHLINE."Service/Item Code");
                        //END;

                        PURCHLINE.VALIDATE("Service/Item Code");
                        PURCHLINE."Requisition No.":=ReqLine."No.";

                        //IF PURCHLINE.Type=PURCHLINE.Type::"G/L Account" THEN BEGIN
                        //PURCHLINE.VALIDATE(PURCHLINE."No.");
                        PURCHLINE.Description:=ReqLine.Description;
                        PURCHLINE."Direct Unit Cost":=ReqLine."Direct Unit Cost";
                        PURCHLINE.VALIDATE(PURCHLINE."Direct Unit Cost");
                        PURCHLINE."Dimension Set ID":=ReqLine."Dimension Set ID";
                        PURCHLINE.VALIDATE(PURCHLINE."Dimension Set ID");
                        //;
                        PURCHLINE.VALIDATE("Job No.");
                        PURCHLINE.VALIDATE("Job Task No.");
                        PURCHLINE.MODIFY;
                         //END;
                        //PURCHLINE.VALIDATE("Service/Item Code");
                        //PURCHLINE.VALIDATE(PURCHLINE.Category);
                        PURCHLINE.VALIDATE(PURCHLINE.Quantity);
                        LineNo:=LineNo+10000;
                        //END;



                        UNTIL ReqLine.NEXT=0;
                        END;


                        ReqLine.RESET;
                        ReqLine.SETRANGE(ReqLine."Document Type",ReqLine."Document Type"::"Purchase Requisition");
                        ReqLine.SETRANGE(ReqLine.Select2,TRUE);
                        ReqLine.SETRANGE(ReqLine.Ordered,FALSE);
                        ReqLine.SETRANGE(ReqLine."Selected By",USERID);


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

                        ReqLine."Ordered by":=USERID;
                        ReqLine."Order Creation date":=TODAY;
                        ReqLine."Order Creation Time":=TIME;
                        ReqLine.Ordered:=TRUE;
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
                action(Action1000000010)
                {
                    Caption = 'Create Purchase Order';
                    Promoted = true;
                    Visible = false;
                    PromotedIsBig = true;
                    Image = AddAction;

                    trigger OnAction()
                    begin

                        IF CONFIRM(Text003,FALSE)=TRUE THEN
                        BEGIN
                          ReqLine.RESET;
                          ReqLine.SETRANGE(ReqLine."Document Type",ReqLine."Document Type"::"Purchase Requisition");
                          ReqLine.SETRANGE(ReqLine.Select2,TRUE);
                          ReqLine.SETRANGE(ReqLine.Ordered,FALSE);
                          ReqLine.SETRANGE(ReqLine."Selected By",USERID);
                          IF ReqLine.FINDFIRST THEN BEGIN
                          //insert purchase header
                            //IF ReqLine."Buy-from Vendor No." = xRec."Buy-from Vendor No." THEN BEGIN
                              PurchaseHeader.INIT;
                              GLSetup.GET;
                              GLSetup.TESTFIELD("Order Nos.");
                              GLSetup.TESTFIELD("LSO Nos.");
                              IF ReqLine."PO Type" = ReqLine."PO Type"::LPO THEN
                              BEGIN
                                if LineNo2 = '' then begin
                                    PurchaseHeader."No. Series" := GLSetup."Order Nos.";
                                    if NoSeriesMgt.AreRelated(GLSetup."Order Nos.", ' ') then
                                        PurchaseHeader."No. Series" := ' ';
                                    LineNo2 := NoSeriesMgt.GetNextNo(PurchaseHeader."No. Series", 0D);
                                end else
                                    NoSeriesMgt.TestManual(GLSetup."Order Nos.");
                                LineNo2 := gCuNoSeriesMngmnt.GetNextNo(GLSetup."Order Nos.", WORKDATE);
                                PurchaseHeader."No. Series" := GLSetup."Order Nos.";
                                PurchaseHeader."PO Type" := PurchaseHeader."PO Type"::LPO;
                              END ELSE
                              IF ReqLine."PO Type" = ReqLine."PO Type"::LSO THEN
                              BEGIN
                                if LineNo2 = '' then begin
                                    PurchaseHeader."No. Series" := GLSetup."LSO Nos.";
                                    if NoSeriesMgt.AreRelated(GLSetup."LSO Nos.", ' ') then
                                        PurchaseHeader."No. Series" := ' ';
                                    LineNo2 := NoSeriesMgt.GetNextNo(PurchaseHeader."No. Series", 0D);
                                end else
                                    NoSeriesMgt.TestManual(GLSetup."LSO Nos.");
                                LineNo2 := gCuNoSeriesMngmnt.GetNextNo(GLSetup."LSO Nos.", WORKDATE);
                                PurchaseHeader."No. Series" := GLSetup."LSO Nos.";
                                PurchaseHeader."PO Type" := PurchaseHeader."PO Type"::LSO;
                              END;

                              PurchaseHeader."No." := LineNo2;
                              PurchaseHeader."Posting No. Series":= GLSetup."Posted Invoice Nos.";
                              PurchaseHeader."Buy-from Vendor No." := "Buy-from Vendor No.";
                              PurchaseHeader.VALIDATE(PurchaseHeader."Buy-from Vendor No.");
                              PurchaseHeader."Document Type" := PurchaseHeader."Document Type"::Order;
                              PurchaseHeader."Document Date" := WORKDATE;
                              PurchaseHeader."Posting Date" := WORKDATE;
                              PurchaseHeader."Vendor Order No." :="Document No.";
                              PurchaseHeader."Order Date" := WORKDATE;
                              PurchaseHeader."Posting Description" := 'Order  '+ PurchaseHeader."No.";
                              PurchaseHeader."Prepayment Due Date" := WORKDATE;
                              PurchaseHeader."Vendor Invoice No." := ReqLine."No.";
                              PurchaseHeader."Assigned User ID" := USERID;
                              PurchaseHeader."Pay-to Vendor No." := ReqLine."Buy-from Vendor No.";
                              PurchaseHeader.VALIDATE(PurchaseHeader."Pay-to Vendor No.");
                              PurchaseHeader."Due Date" := WORKDATE;
                              PurchaseHeader."Expected Receipt Date" := WORKDATE;
                              PurchaseHeader."Currency Factor" := 1;
                              PurchaseHeader."Dimension Set ID" := ReqLine."Dimension Set ID";
                              PurchaseHeader.INSERT(TRUE);
                              END;

                          ReqLine.RESET;
                          ReqLine.SETRANGE(ReqLine."Document Type",ReqLine."Document Type"::"Purchase Requisition");
                          ReqLine.SETRANGE(ReqLine.Select2,TRUE);
                          ReqLine.SETRANGE(ReqLine.Ordered,FALSE);
                          ReqLine.SETRANGE(ReqLine."Selected By",USERID);
                          IF ReqLine.FIND('-') THEN
                          BEGIN
                            REPEAT

                              /*
                              //insert the lines
                              ReqLine2.RESET;
                              ReqLine2.SETRANGE(ReqLine2."Buy-from Vendor No.",ReqLine."Buy-from Vendor No.");
                              ReqLine2.SETRANGE(ReqLine2."PO Type",ReqLine."PO Type");
                              IF ReqLine2.FIND('-') THEN
                              BEGIN
                                REPEAT*/
                                  purchaseLine.INIT;
                                  purchaseLine."Document Type" := purchaseLine."Document Type"::Order;
                                  purchaseLine."Document No." := PurchaseHeader."No.";
                                  purchaseLine."Buy-from Vendor No." := ReqLine."Buy-from Vendor No.";
                                  purchaseLine."Pay-to Vendor No." := ReqLine."Buy-from Vendor No.";
                                  purchaseLine."Line No." := ReqLine."Line No.";
                                  purchaseLine.Type := ReqLine.Type;
                                  purchaseLine."No." := ReqLine."No.";
                                  purchaseLine.Description := PADSTR(ReqLine.Description,50);
                                  purchaseLine."Service/Item Code" := ReqLine."Service/Item Code";
                                  purchaseLine."Job No." := ReqLine."Job No.";
                                  purchaseLine."Job Task No." := ReqLine."Job Task No.";
                                  purchaseLine.Quantity := ReqLine.Quantity;
                                  purchaseLine."Location Code" := ReqLine."Location Code";
                                  purchaseLine.VALIDATE(purchaseLine.Quantity);
                                  purchaseLine."Direct Unit Cost" := ReqLine."Direct Unit Cost";
                                  purchaseLine.VALIDATE(purchaseLine."Direct Unit Cost");
                                  purchaseLine."Line Amount" := ReqLine."Line Amount";
                                  purchaseLine."Unit of Measure" := ReqLine."Unit of Measure";
                                  purchaseLine."Unit of Measure Code" := ReqLine."Unit of Measure Code";
                                  purchaseLine."Dimension Set ID" := ReqLine."Dimension Set ID";
                                  purchaseLine.VALIDATE(purchaseLine."Shortcut Dimension 1 Code");
                                  purchaseLine.VALIDATE(purchaseLine."Shortcut Dimension 2 Code");
                                  purchaseLine."Gen. Bus. Posting Group" := ReqLine."Gen. Bus. Posting Group";
                                  purchaseLine."Gen. Prod. Posting Group" := ReqLine."Gen. Prod. Posting Group";
                                  purchaseLine."VAT Bus. Posting Group" := ReqLine."VAT Bus. Posting Group";
                                  purchaseLine."VAT Prod. Posting Group" := ReqLine."VAT Prod. Posting Group";
                                  purchaseLine.INSERT(TRUE);
                                //UNTIL ReqLine2.NEXT=0;
                              //END;
                              /*
                              ReqLine."Ordered by":=USERID;
                              ReqLine."Order Creation date":=TODAY;
                              ReqLine."Order Creation Time":=TIME;
                              ReqLine.Ordered:=TRUE;
                              ReqLine.MODIFY;
                              */
                              MESSAGE('Purchase order no %1 created successfully',PurchaseHeader."No.");
                            UNTIL ReqLine.NEXT=0;
                            END;

                        END;

                          //END;
                        //END;
                        //CurrPage.CLOSE();
                    end;
                }
                action(Action1000000017)
                {
                    Caption = 'Create Purchase Order';
                    Promoted = true;
                    Visible = false;
                    PromotedIsBig = true;
                    Image = AddAction;

                    trigger OnAction()
                    begin

                        IF CONFIRM(Text003,FALSE)=TRUE THEN
                        BEGIN

                        //different selected lines

                        ReqLine.RESET;
                        ReqLine.SETRANGE(ReqLine."Document Type",ReqLine."Document Type"::"Purchase Requisition");
                        ReqLine.SETRANGE(ReqLine.Select2,TRUE);
                        ReqLine.SETRANGE(ReqLine.Ordered,FALSE);
                        ReqLine.SETRANGE(ReqLine."Selected By",USERID);
                        IF ReqLine.FIND('-') THEN BEGIN
                             REPEAT
                            //insert purchase header
                            PurchaseHeader.INIT;
                            GLSetup.GET;
                            GLSetup.TESTFIELD("Order Nos.");
                            GLSetup.TESTFIELD(GLSetup."LSO Nos.");
                            IF ReqLine."PO Type" = ReqLine."PO Type"::LPO THEN
                            BEGIN
                              if LineNo2 = '' then begin
                                  PurchaseHeader."No. Series" := GLSetup."Order Nos.";
                                  if NoSeriesMgt.AreRelated(GLSetup."Order Nos.", ' ') then
                                      PurchaseHeader."No. Series" := ' ';
                                  LineNo2 := NoSeriesMgt.GetNextNo(PurchaseHeader."No. Series", 0D);
                              end else
                                  NoSeriesMgt.TestManual(GLSetup."Order Nos.");
                              LineNo2 := gCuNoSeriesMngmnt.GetNextNo(GLSetup."Order Nos.", WORKDATE);
                              PurchaseHeader."No. Series" := GLSetup."Order Nos.";
                              PurchaseHeader."PO Type" := PurchaseHeader."PO Type"::LPO;
                            END ELSE
                            IF ReqLine."PO Type" = ReqLine."PO Type"::LSO THEN
                            BEGIN
                              if LineNo2 = '' then begin
                                  PurchaseHeader."No. Series" := GLSetup."LSO Nos.";
                                  if NoSeriesMgt.AreRelated(GLSetup."LSO Nos.", ' ') then
                                      PurchaseHeader."No. Series" := ' ';
                                  LineNo2 := NoSeriesMgt.GetNextNo(PurchaseHeader."No. Series", 0D);
                              end else
                                  NoSeriesMgt.TestManual(GLSetup."LSO Nos.");
                              LineNo2 := gCuNoSeriesMngmnt.GetNextNo(GLSetup."LSO Nos.", WORKDATE);
                              PurchaseHeader."No. Series" := GLSetup."LSO Nos.";
                              PurchaseHeader."PO Type" := PurchaseHeader."PO Type"::LSO;
                            END;

                            PurchaseHeader."No." := LineNo2;
                            PurchaseHeader."Posting No. Series":= GLSetup."Posted Invoice Nos.";
                            PurchaseHeader."Buy-from Vendor No." := ReqLine."Buy-from Vendor No.";
                            PurchaseHeader.VALIDATE(PurchaseHeader."Buy-from Vendor No.");
                            PurchaseHeader."Document Type" := PurchaseHeader."Document Type"::Order;
                            PurchaseHeader."Document Date" := WORKDATE;
                            PurchaseHeader."Posting Date" := WORKDATE;
                            PurchaseHeader."Vendor Order No." := ReqLine."Document No.";
                            PurchaseHeader."Order Date" := WORKDATE;
                            PurchaseHeader."Posting Description" := 'Order  '+ PurchaseHeader."No.";
                            PurchaseHeader."Prepayment Due Date" := WORKDATE;
                            PurchaseHeader."Vendor Invoice No." := ReqLine."No.";
                            PurchaseHeader."Assigned User ID" := USERID;
                            PurchaseHeader."Pay-to Vendor No." := ReqLine."Buy-from Vendor No.";
                            PurchaseHeader.VALIDATE(PurchaseHeader."Pay-to Vendor No.");
                            PurchaseHeader."Due Date" := WORKDATE;
                            PurchaseHeader."Expected Receipt Date" := WORKDATE;
                            PurchaseHeader."Currency Factor" := 1;
                            PurchaseHeader."Dimension Set ID" := ReqLine."Dimension Set ID";
                            PurchaseHeader.INSERT(TRUE);


                             //insert the lines
                            ReqLine2.RESET;
                            ReqLine2.SETRANGE(ReqLine2."Buy-from Vendor No.",ReqLine."Buy-from Vendor No.");
                            ReqLine2.SETRANGE(ReqLine2."PO Type",ReqLine."PO Type");
                            IF ReqLine2.FIND('-') THEN
                            BEGIN
                              REPEAT
                                purchaseLine.INIT;
                                purchaseLine."Document Type" := purchaseLine."Document Type"::Order;
                                purchaseLine."Document No." := PurchaseHeader."No.";
                                purchaseLine."Buy-from Vendor No." := ReqLine2."Buy-from Vendor No.";
                                purchaseLine."Pay-to Vendor No." := ReqLine2."Buy-from Vendor No.";
                                purchaseLine."Line No." := ReqLine2."Line No.";
                                purchaseLine.Type := ReqLine2.Type;
                                purchaseLine."No." := ReqLine2."No.";
                                purchaseLine.Description := PADSTR(ReqLine2.Description,50);
                                purchaseLine."Service/Item Code" := ReqLine2."Service/Item Code";
                                purchaseLine."Job No." := ReqLine2."Job No.";
                                purchaseLine."Job Task No." := ReqLine2."Job Task No.";
                                purchaseLine.Quantity := ReqLine2.Quantity;
                                purchaseLine."Location Code" := ReqLine2."Location Code";
                                purchaseLine.VALIDATE(purchaseLine.Quantity);
                                purchaseLine."Direct Unit Cost" := ReqLine2."Direct Unit Cost";
                                purchaseLine.VALIDATE(purchaseLine."Direct Unit Cost");
                                purchaseLine."Line Amount" := ReqLine2."Line Amount";
                                purchaseLine."Unit of Measure" := ReqLine2."Unit of Measure";
                                purchaseLine."Unit of Measure Code" := ReqLine2."Unit of Measure Code";
                                purchaseLine."Dimension Set ID" := ReqLine."Dimension Set ID";
                                purchaseLine.VALIDATE(purchaseLine."Shortcut Dimension 1 Code");
                                purchaseLine.VALIDATE(purchaseLine."Shortcut Dimension 2 Code");
                                purchaseLine."Gen. Bus. Posting Group" := ReqLine2."Gen. Bus. Posting Group";
                                purchaseLine."Gen. Prod. Posting Group" := ReqLine2."Gen. Prod. Posting Group";
                                purchaseLine."VAT Bus. Posting Group" := ReqLine2."VAT Bus. Posting Group";
                                purchaseLine."VAT Prod. Posting Group" := ReqLine2."VAT Prod. Posting Group";
                                purchaseLine.INSERT(TRUE);
                              UNTIL ReqLine2.NEXT=0;
                              END;


                            ReqLine."Ordered by":=USERID;
                            ReqLine."Order Creation date":=TODAY;
                            ReqLine."Order Creation Time":=TIME;
                            ReqLine.Ordered:=TRUE;
                            ReqLine.MODIFY;

                            MESSAGE('Purchase order no %1 created successfully',PurchaseHeader."No.");
                          UNTIL ReqLine.NEXT=0;
                        END;
                        END;




                          //END;
                        //END;
                        //CurrPage.CLOSE();
                    end;
                }
                action("Process Order")
                {
                    Promoted = true;
                    Image = AdjustEntries;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        IF CONFIRM(Text004,FALSE) THEN BEGIN
                          RequsitionManager.RequisitionReview(Rec);
                          //RequsitionManager.ChangeDocHeaderStatus("Document No.");

                          purchaseLine.RESET;
                          purchaseLine.SETRANGE(purchaseLine.Select2,TRUE);
                          IF purchaseLine.FIND('-') THEN
                          BEGIN
                            REPEAT
                              //MESSAGE('%1',purchaseLine."Document No.");
                              purchaseLine."Ordered by":=USERID;
                              purchaseLine."Order Creation date":=TODAY;
                              purchaseLine."Order Creation Time":=TIME;
                              purchaseLine.Select2 := FALSE;
                              //purchaseLine."Vote Item":="Vote Item";
                              //MESSAGE('%1',"Vote Item");
                              purchaseLine."Buy-from Vendor No." := "Buy-from Vendor No.";
                             // purchaseLine."PO Type" := "PO Type";
                              purchaseLine.Ordered:=TRUE;
                              purchaseLine.MODIFY;
                            UNTIL purchaseLine.NEXT=0;
                          END;

                          MESSAGE(Text005);
                        END;
                    end;
                }
                action("Create Procurement Method")
                {
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = CreateSKU;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        IF NOT CONFIRM( 'Are you sure you want to initiate procurement process for this requisition',TRUE, "Document Type") THEN
                                ERROR('Procurement process Aborted');
                        CALCFIELDS("Purchase Type");
                        ProcMethod.RESET;
                        ProcMethod.SETRANGE(ProcMethod.Code,"Purchase Type");
                        IF ProcMethod.FINDSET THEN BEGIN


                            IF ProcMethod."Process Type"=ProcMethod."Process Type"::RFQ THEN
                              BEGIN
                                Procurement.GenerateRFQ(Rec);
                               END;
                               IF ProcMethod."Process Type"=ProcMethod."Process Type"::RFP THEN
                              BEGIN
                                Procurement.GenerateRFQ(Rec);
                               END;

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
        Text002: Label 'The seleceted lines will be assigned to the specified LPO/LSO. Are you sure this is what you want?';
        Text003: Label 'The seleceted lines will be used to create LPO/LSO. Are you sure this is what you want?';
        GLSetup: Record "Purchases & Payables Setup";
        NoSeriesMgt: Codeunit "No. Series";
        LineNo2: Code[20];
        gCuNoSeriesMngmnt: Codeunit "No. Series";
        PurchaseHeader: Record "Purchase Header";
        purchaseLine: Record "Purchase Line";
        Text004: Label 'Do you want to proceed and perform the selected action on the purchase requisition lines?';
        Text005: Label 'Purchase Review process completed';
        RequsitionManager: Codeunit "Requisition Management";
        UserSetup: Record "User Setup";
        Text006: Label 'Access to approved purchase Lines is denied!';
        Procurement: Codeunit "Procurement Processing";
        ProcMethod: Record "Procurement Method";
        PurchLines: Record "Purchase Line";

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
    end;

    local procedure CrossReferenceNoOnAfterValidat()
    begin
        InsertExtendedText(FALSE);
    end;

    procedure GenerateRFQ()
    var
        RequestRec: Record "Procurement Request";
        RequestLine: Record "Procurement Request Lines";
        RequestLines: Record "Purchase Line";
        RequisitionHeader: Record "Purchase Header";
        ProcurementRequest: Record "Procurement Request";
        ProcurementRequestLine: Record "Procurement Request Lines";
        LineNo: Integer;
        NoSeriesMgt: Codeunit "No. Series";
        PPSetup: Record "Purchases & Payables Setup";
    begin

         PurchLines.RESET;
         PurchLines.SETRANGE(PurchLines.Select2,TRUE);
         PurchLines.SETRANGE(PurchLines."Request Generated",FALSE);
         purchaseLine.SETRANGE(purchaseLine."Document No.","Document No.");
         IF PurchLines.FINDSET THEN
         BEGIN
         RequisitionHeader.RESET;
         RequisitionHeader.SETRANGE("No.",PurchLines."Document No.");
         IF RequisitionHeader.FINDSET THEN
         BEGIN
           PurchLines.CALCFIELDS(PurchLines."Process Type");
         ProcurementRequest.INIT;
         ProcurementRequest."Process Type":=ProcurementRequest."Process Type"::RFQ;
         IF NOT PPSetup.GET THEN
          ERROR(Text000);
          CASE ProcurementRequest."Process Type" OF
            ProcurementRequest."Process Type"::RFQ:
             BEGIN
               PPSetup.TESTFIELD("Request for Quotation Nos.");
               ProcurementRequest.No:=NoSeriesMgt.GetNextNo(PPSetup."Request for Quotation Nos.", TODAY);
             END;
            ProcurementRequest."Process Type"::RFP:
             BEGIN
               PPSetup.TESTFIELD("Request for Proposals Nos.");
               ProcurementRequest.No:=NoSeriesMgt.GetNextNo(PPSetup."Request for Proposals Nos.", TODAY);
             END;
            ProcurementRequest."Process Type"::Tender:
             BEGIN
               PPSetup.TESTFIELD("Tenders Nos");
               ProcurementRequest.No:=NoSeriesMgt.GetNextNo(PPSetup."Tenders Nos", TODAY);
             END;
          END;
         ProcurementRequest.Title:=PurchLines.Description;
         ProcurementRequest."Requisition No":=PurchLines."Document No.";
         ProcurementRequest."Creation Date":=TODAY;
         ProcurementRequest."User ID":=USERID;
         ProcurementRequest.INSERT(TRUE);
         END;
         REPEAT
         LineNo:=LineNo+10000;
         ProcurementRequestLine.INIT;

         ProcurementRequestLine."Requisition No":=ProcurementRequest.No;
         ProcurementRequestLine."Line No":=LineNo;
         ProcurementRequestLine.Type:=PurchLines.Type;
         ProcurementRequestLine.No:=PurchLines."No.";
         ProcurementRequestLine.Description:=PurchLines.Description;
         ProcurementRequestLine.Quantity:=PurchLines.Quantity;
         ProcurementRequestLine."Unit of Measure":=PurchLines."Unit of Measure";
         ProcurementRequestLine."Unit Price":=PurchLines."Unit Price (LCY)";
         ProcurementRequestLine.Amount:=PurchLines."Line Amount";
         ProcurementRequestLine."Procurement Plan":=PurchLines."Procurement Plan";
         ProcurementRequestLine."Procurement Plan Item":=PurchLines."Procurement Plan Item";
         ProcurementRequestLine."Budget Line":=PurchLines."Procurement Plan";
         ProcurementRequestLine."Global Dimension 1 Code":=PurchLines."Shortcut Dimension 1 Code";
         ProcurementRequestLine."Amount LCY":=PurchLines.Amount;
         ProcurementRequestLine.Select:=PurchLines.Select2;
         ProcurementRequestLine."Request Generated":=PurchLines."Request Generated";
         //ProcurementRequestLine."Supplier Category":=PurchLines.Subtyp
         //ProcurementRequestLine."Vendor No":=PurchLines.ve
         ProcurementRequestLine.Ordered:=PurchLines.Ordered;
         ProcurementRequestLine."Order Date":=PurchLines."Order Creation date";
         ProcurementRequestLine."Current Budget":=PurchLines."Procurement Plan";
         //ProcurementRequestLine.TRANSFERFIELDS(PurchLines);
         IF NOT ProcurementRequestLine.GET(ProcurementRequest.No,LineNo) THEN
         ProcurementRequestLine.INSERT;
         PurchLines."Request Generated":=TRUE;
         PurchLines.MODIFY;
         UNTIL PurchLines.NEXT=0;
         END;

         MESSAGE('RFQ %1 Created successfully',ProcurementRequest.No);
        // END;
    end;

    trigger OnOpenPage()
    begin
        IF UserSetup.GET(USERID) THEN BEGIN
        IF UserSetup."Procurement officer"=FALSE THEN
        ERROR(Text006);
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
    end;

    trigger OnDeleteRecord(): Boolean
    var
        ReservePurchLine: Codeunit "Purch. Line-Reserve";
    begin
    end;
}

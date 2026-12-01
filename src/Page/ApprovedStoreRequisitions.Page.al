page 50053 "Approved Store Requisitions"
{
    Editable = false;
    Caption = 'Approved Store Requisitions';
    InsertAllowed = false;
    DeleteAllowed = false;
    SourceTable = "Purchase Header";
    SourceTableView = sorting("Document Type", "No.") order(ascending) where("Document Type" = filter("Store Requisition"), Status = const(Released), Replenishment = const(false), "Fully Issued" = const(false), "Requisition Type" = filter(<> "Stock Return"));
    PageType = List;
    CardPageId = "Approved Store Requisition";

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field("No."; "No.")
                {
                }
                field("Requester ID"; "Requester ID")
                {
                }
                field("Request-By No."; "Request-By No.")
                {
                }
                field("Request-By Name"; "Request-By Name")
                {
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    Visible = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        DimMgt.LookupDimValueCodeNoUpdate(2);
                    end;
                }
                field("Department Name"; "Department Name")
                {
                }
                field("Project Name"; "Project Name")
                {
                    Visible = false;
                }
                field("Location Code"; "Location Code")
                {
                    Visible = false;
                }
                field("Order Date"; "Order Date")
                {
                    Caption = 'Request Date';
                }
                field(Description; Description)
                {
                }
                field("Requisition Type"; "Requisition Type")
                {
                }
                field("Currency Code"; "Currency Code")
                {
                    Visible = false;
                }
                field(Status; Status)
                {
                    Visible = false;
                }
                field("Budget Item"; "Budget Item")
                {
                    Visible = false;
                }
                field("Taken By"; "Taken By")
                {
                    Caption = 'Issue To';
                    Visible = false;
                }
                field("Job Task No."; "Job Task No.")
                {
                    Visible = false;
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
            group(Action1102601026)
            {
                Caption = 'O&rder';
                Image = Order;
                action(Action1102601035)
                {
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    Promoted = false;
                    PromotedIsBig = false;
                    Image = Dimensions;

                    trigger OnAction()
                    begin
                        ShowDocDim;
                    end;
                }
                action(Action1102601028)
                {
                    ShortcutKey = 'F7';
                    Caption = 'Statistics';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Statistics;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        CalcInvDiscForHeader;
                        COMMIT;
                        PAGE.RUNMODAL(PAGE::"Purchase Order Statistics",Rec);
                    end;
                }
                action(Action1102601036)
                {
                    Caption = 'Approvals';
                    Promoted = false;
                    PromotedIsBig = false;
                    Image = Approvals;

                    trigger OnAction()
                    var
                        ApprovalEntries: Page "Approval Entries";
                    begin
                        //ApprovalEntries.Setfilters(DATABASE::"Purchase Header","Document Type","No.");
                        ApprovalEntries.Setfilters(DATABASE::"Purchase Header",12,"No.");
                        ApprovalEntries.RUN;
                    end;
                }
                action(Action1102601030)
                {
                    RunObject = page "Purch. Comment Sheet";
                    Caption = 'Co&mments';
                    RunPageLink = "Document Type" = field("Document Type"), "No." = field("No."), "Document Line No." = const(0);
                    Image = ViewComments;
                }
            }
            group(Action7)
            {
                Caption = 'Documents';
                Image = Documents;
                action(Action1102601031)
                {
                    RunObject = page "Posted Purchase Receipts";
                    Caption = 'Receipts';
                    RunPageView = sorting("Order No.");
                    RunPageLink = "Order No." = field("No.");
                    Promoted = false;
                    PromotedIsBig = false;
                    Image = PostedReceipts;
                }
                action(Action1102601032)
                {
                    RunObject = page "Posted Purchase Invoices";
                    Caption = 'Invoices';
                    RunPageView = sorting("Order No.");
                    RunPageLink = "Order No." = field("No.");
                    Promoted = false;
                    PromotedIsBig = false;
                    Image = Invoice;
                }
                action(Action1102601033)
                {
                    RunObject = page "Posted Purchase Invoices";
                    Caption = 'Prepa&yment Invoices';
                    RunPageView = sorting("Prepayment Order No.");
                    RunPageLink = "Prepayment Order No." = field("No.");
                    Image = PrepaymentInvoice;
                }
                action(Action1102601034)
                {
                    RunObject = page "Posted Purchase Credit Memos";
                    Caption = 'Prepayment Credi&t Memos';
                    RunPageView = sorting("Prepayment Order No.");
                    RunPageLink = "Prepayment Order No." = field("No.");
                    Image = PrepaymentCreditMemo;
                }
                separator(Action1102601037)
                {
                }
            }
            group(Action8)
            {
                Caption = 'Warehouse';
                Image = Warehouse;
                action(Action1102601039)
                {
                    RunObject = page "Warehouse Activity List";
                    Caption = 'In&vt. Put-away/Pick Lines';
                    RunPageView = sorting("Source Document", "Source No.", "Location Code");
                    RunPageLink = "Source Document" = const("Purchase Order"), "Source No." = field("No.");
                    Image = PickLines;
                }
                action(Action1102601038)
                {
                    RunObject = page "Whse. Receipt Lines";
                    Caption = 'Whse. Receipt Lines';
                    RunPageView = sorting("Source Type", "Source Subtype", "Source No.", "Source Line No.");
                    RunPageLink = "Source Type" = const(39), "Source Subtype" = field("Document Type"), "Source No." = field("No.");
                    Image = ReceiptLines;
                }
                separator(Action1102601040)
                {
                }
            }
        }
        area(Processing)
        {
            group(Action9)
            {
                Caption = 'General';
                Image = Print;
                action(Action55)
                {
                    Ellipsis = true;
                    Caption = '&Print';
                    Promoted = true;
                    Image = Print;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        //DocPrint.PrintPurchHeader(Rec);
                        SETRANGE("No.","No.");
                        REPORT.RUN(70009,TRUE,TRUE,Rec);
                    end;
                }
            }
            group(Action10)
            {
                Caption = 'Release';
                Image = ReleaseDoc;
                action(Action1102601021)
                {
                    ShortcutKey = 'Ctrl+F9';
                    Caption = 'Re&lease';
                    Enabled = false;
                    Image = ReleaseDoc;

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit "Release Purchase Document";
                    begin
                        ReleasePurchDoc.PerformManualRelease(Rec);
                    end;
                }
                action(Action1102601022)
                {
                    Caption = 'Re&open';
                    Image = ReOpen;

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit "Release Purchase Document";
                    begin
                               /*
                        //Ushindi-Restrict users to reopen IR
                          User.GET(USERID);
                          IF User."Reopen Internal Requisition"=FALSE THEN
                          ERROR('You do not have have permission to Re-open IRs.Please contact your system administrator');
                        //Ushindi-end

                            */
                        ReleasePurchDoc.PerformManualReopen(Rec);
                    end;
                }
                separator(Action1102601023)
                {
                }
            }
            group(Action1102601000)
            {
                Caption = 'F&unctions';
                Image = Action;
                separator(Action1102601020)
                {
                }
                action(Action1102601025)
                {
                    Caption = 'Send IC Purchase Order';
                    Image = IntercompanyOrder;

                    trigger OnAction()
                    var
                        ICInOutboxMgt: Codeunit ICInboxOutboxMgt;
                        SalesHeader: Record "Sales Header";
                    begin
                        /*IF ApprovalMgt.PrePostApprovalCheck(SalesHeader,Rec) THEN
                          ICInOutboxMgt.SendPurchDoc(Rec,FALSE);

                        */
                    end;
                }
            }
            group(Action12)
            {
                Caption = 'Warehouse';
                Image = Warehouse;
                action(Action1102601015)
                {
                    Caption = 'Create &Whse. Receipt';
                    Image = NewReceipt;

                    trigger OnAction()
                    var
                        GetSourceDocInbound: Codeunit "Get Source Doc. Inbound";
                    begin
                        GetSourceDocInbound.CreateFromPurchOrder(Rec);

                        IF NOT FIND('=><') THEN
                          INIT;
                    end;
                }
                action(Action1102601016)
                {
                    Ellipsis = true;
                    Caption = 'Create Inventor&y Put-away/Pick';
                    Image = CreatePutawayPick;

                    trigger OnAction()
                    begin
                        CreateInvtPutAwayPick;

                        IF NOT FIND('=><') THEN
                          INIT;
                    end;
                }
                separator(Action1102601017)
                {
                }
            }
            group(Action50)
            {
                Caption = 'P&osting';
                Image = Post;
                action(Action51)
                {
                    Ellipsis = true;
                    Caption = 'Test Report';
                    Image = TestReport;

                    trigger OnAction()
                    begin
                        ReportPrint.PrintPurchHeader(Rec);
                    end;
                }
                action(Action52)
                {
                    ShortcutKey = 'F9';
                    Ellipsis = true;
                    Caption = 'P&ost';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = PostOrder;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        //SendToPosting(CODEUNIT::"Purch.-Post (Yes/No)");







                        IF CONFIRM('Are you sure you would like to issue this requisition?',FALSE)=TRUE THEN BEGIN

                        IF "Requisition Type"="Requisition Type"::"Stock Replenishment"  THEN
                        ERROR('YOU CANNOT ISSUE A STOCK REPLENISHMENT IR.PLEASE CHECK!!');


                        //TESTFIELD("Taken By");
                        TESTFIELD("Posting Date");
                        //if
                        ItemGnl.RESET;
                        ItemGnl.SETRANGE(ItemGnl."Journal Template Name",'ITEM');
                        ItemGnl.SETRANGE(ItemGnl."Journal Batch Name",'REQ');
                        ItemGnl.DELETEALL(TRUE);

                        /*

                        JLDim.RESET;
                        JLDim.SETRANGE(JLDim."Table ID",83);
                        JLDim.SETRANGE(JLDim."Journal Template Name",'ITEM');
                        JLDim.SETRANGE(JLDim."Journal Batch Name",'REQ');
                        JLDim.DELETEALL(TRUE);
                        */


                        ItemGnl.RESET;
                        ItemGnl.SETRANGE(ItemGnl."Journal Template Name",'ITEM');
                        ItemGnl.SETRANGE(ItemGnl."Journal Batch Name",'REQ');
                        IF ItemGnl.FINDLAST THEN
                        Linenumber:=ItemGnl."Line No."
                        ELSE
                        Linenumber:=10000;
                        //MESSAGE('%1',Linenumber);

                        RequisitionLine.RESET;

                        RequisitionLine.SETRANGE(RequisitionLine."Document No.","No.");
                        RequisitionLine.SETRANGE(RequisitionLine."Document Type","Document Type");
                        RequisitionLine.SETRANGE(RequisitionLine.Type,RequisitionLine.Type::Item);

                        RequisitionLine.SETRANGE(RequisitionLine.Select,TRUE);
                        //RequisitionLine.SETRANGE(RequisitionLine."HOD Action",RequisitionLine."HOD Action"::Approved);
                        //RequisitionLine.GET(RequisitionLine."Journal Batch Name");
                        IF RequisitionLine.FIND('-') THEN BEGIN
                        REPEAT
                        //MESSAGE('RERE');
                        //MESSAGE("Requisition No.");

                        IF RequisitionLine."Quantity To  Issue"=0 THEN
                        ERROR('YOU CANNOT ISSUE ZERO QUANTITIES.PLEASE CHECK!!');

                        ItemGnl.INIT;

                        ItemGnl."Journal Template Name":='ITEM';
                        ItemGnl."Journal Batch Name":='REQ';
                        ItemGnl."Document No.":="No.";
                        //ItemGnl."Quantity Requested":=RequisitionLine.Quantity;
                        //ItemGnl."Posting Date":=020107D;
                        //ItemGnl."Posting Date":=RequisitionLine."Order Date";
                        ItemGnl."Posting Date":="Posting Date";
                        ItemGnl."Entry Type":=ItemGnl."Entry Type"::"Negative Adjmt.";
                        ItemGnl."Item No.":=RequisitionLine."No.";
                        ItemGnl.VALIDATE("Item No.");
                        ItemGnl.Description:=RequisitionLine.Description;
                        ItemGnl."Job No.":=RequisitionLine."Job No.";
                        ItemGnl."Location Code":=RequisitionLine."Location Code";
                        ItemGnl.VALIDATE(ItemGnl."Job No.");
                        ItemGnl."Job Task No.":=RequisitionLine."Job Task No.";
                        ItemGnl.VALIDATE(ItemGnl."Job Task No.");

                        ItemGnl.Quantity:=RequisitionLine."Quantity To  Issue";
                        ItemGnl.VALIDATE(Quantity);
                        ItemGnl."Unit of Measure Code":=RequisitionLine."Unit of Measure Code";
                        ItemGnl.VALIDATE("Unit of Measure Code");

                        //ItemGnl."Taken By":="Taken By";


                        ItemGnl."Line No.":=Linenumber;
                        ItemGnl."Job No.":="Budget Item";//Ruth
                        VALIDATE("Budget Item");
                        ItemGnl."Job Task No.":="Job Task No.";
                        VALIDATE("Job Task No.");
                        //MESSAGE('%1',RequisitionLine."Dimension Set ID");
                        ItemGnl.CopyDim(RequisitionLine."Dimension Set ID");
                        //ItemGnl."Dimension Set ID":=RequisitionLine."Dimension Set ID";
                        //ItemGnl."Dimension Set ID":= DimMgt.GetDimensionSetID(RequisitionLine."Dimension Set ID");

                        //ItemGnl.VALIDATE(ItemGnl."Dimension Set ID");

                        ItemGnl.INSERT(TRUE);


                        Linenumber:=Linenumber+10000;
                        UNTIL RequisitionLine.NEXT=0;





                        //post journal.
                        ItemGnl.RESET;
                        ItemGnl.SETRANGE(ItemGnl."Journal Template Name",'ITEM');
                        ItemGnl.SETRANGE(ItemGnl."Journal Batch Name",'REQ');
                        //ItemGnl.SETRANGE(ItemGnl."Document No.","Requisition No.");
                        CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post",ItemGnl);


                        END ELSE BEGIN
                        //ERROR('YOU HAVE NOT SELECTED ANY LINE.PLEASE CHECK!!');
                        END;

                        //END;

                        /*
                        FIND('=');

                        "Store keeper":=USERID;
                        "Issue Date":=TODAY;

                        "Issued?":=TRUE;
                        MODIFY;

                        RequisitionLine.RESET;
                        RequisitionLine.SETRANGE(RequisitionLine."Requistion No.","Requisition No.");
                        IF RequisitionLine.FIND('-') THEN BEGIN
                        REPEAT
                        RequisitionLine.Issued:=TRUE;
                        RequisitionLine.MODIFY;
                        UNTIL RequisitionLine.NEXT=0;
                        END;
                        */





                        /*

                        ItemGnl.RESET;
                        ItemGnl.SETRANGE(ItemGnl."Journal Template Name",'ITEM');
                        ItemGnl.SETRANGE(ItemGnl."Journal Batch Name",'REQ');
                        //ItemGnl.SETRANGE(ItemGnl."Document No.","Requisition No.");
                        IF ItemGnl.FIND('-') THEN
                        EXIT;

                        */


                        "Taken By":='';
                        MODIFY;
                        RequisitionLine.RESET;
                        RequisitionLine.SETRANGE(RequisitionLine."Document No.","No.");
                        RequisitionLine.SETRANGE(RequisitionLine."Document Type","Document Type");
                        RequisitionLine.SETRANGE(RequisitionLine.Select,TRUE);
                        IF RequisitionLine.FIND('-') THEN BEGIN
                        REPEAT
                        RequisitionLine."Last Issued By":=USERID;
                        RequisitionLine."Last Issue date":=TODAY;
                        RequisitionLine."Last Issue Time":=TIME;
                        RequisitionLine."Quantity  issued":=RequisitionLine."Quantity  issued"+RequisitionLine."Quantity To  Issue";
                        RequisitionLine."Quantity To  Issue":=0;
                        RequisitionLine.Select:=FALSE;
                        IF  RequisitionLine."Quantity  issued"=RequisitionLine."Qty. Requested" THEN BEGIN
                        RequisitionLine."Fully Issued":=TRUE;
                        END;
                        RequisitionLine.MODIFY;
                        UNTIL RequisitionLine.NEXT=0;

                        END;


                        RequisitionLine.RESET;
                        RequisitionLine.SETRANGE(RequisitionLine."Document No.","No.");
                        RequisitionLine.SETRANGE(RequisitionLine."Document Type","Document Type");
                        RequisitionLine.SETRANGE(RequisitionLine."Fully Issued",FALSE);

                        IF RequisitionLine.COUNT>0 THEN BEGIN
                         //"Fully Issued":=TRUE;
                         //MODIFY;
                        END ELSE BEGIN
                        "Fully Issued":=TRUE;
                         MODIFY;

                        END;


                        END;

                        /*

                        Req.RESET;
                        Req.SETRANGE(Req."Requisition No.","Requisition No.");

                        REPORT.RUN(51061,TRUE,TRUE,Req);
                        END;

                        */
                    end;
                }
                action(Action53)
                {
                    ShortcutKey = 'Shift+F9';
                    Ellipsis = true;
                    Caption = 'Post and &Print';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = PostPrint;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        //SendToPosting(CODEUNIT::"Purch.-Post + Print");
                    end;
                }
                action(Action54)
                {
                    Ellipsis = true;
                    Caption = 'Post &Batch';
                    Promoted = true;
                    Image = PostBatch;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        REPORT.RUNMODAL(REPORT::"Batch Post Purchase Orders",TRUE,TRUE,Rec);
                        CurrPage.UPDATE(FALSE);
                    end;
                }
                action(Action3)
                {
                    Caption = 'Remove From Job Queue';
                    Visible = JobQueueActive;
                    Image = RemoveLine;

                    trigger OnAction()
                    begin
                        CancelBackgroundPosting;
                    end;
                }
            }
        }
    }

    var
        DimMgt: Codeunit DimensionManagement;
        ReportPrint: Codeunit "Test Report-Print";
        DocPrint: Codeunit "Document-Print";
        JobQueueActive: Boolean;
        User: Record "User Setup";
        PurchSetupRec: Record "Purchases & Payables Setup";
        ItemJnlTemplate: Record "Item Journal Template";
        ItemJnlBatch: Record "Item Journal Batch";
        ItemJnlLine: Record "Item Journal Line";
        StoreReqHeader: Record "Purchase Header";
        StoreReqLine: Record "Purchase Line";
        ItemGnl: Record "Item Journal Line";
        RequisitionLine: Record "Purchase Line";
        Linenumber: Integer;
        Req: Record "Purchase Header";
        Dim: Record "Dimension Set Entry";

    trigger OnOpenPage()
    var
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
    begin
        IF User.GET(USERID) THEN BEGIN
        IF User."Procurement Manager"=FALSE THEN BEGIN
        IF User."Procurement officer" =FALSE THEN BEGIN
        SETRANGE("Requester ID",USERID);
        END ELSE BEGIN
         FILTERGROUP(2);
         SETRANGE("Assigned User ID",USERID);
         FILTERGROUP(0)
          END;
        END;
        END;



        SetSecurityFilterOnRespCenter;

        JobQueueActive := PurchasesPayablesSetup.JobQueueActive;
    end;
}

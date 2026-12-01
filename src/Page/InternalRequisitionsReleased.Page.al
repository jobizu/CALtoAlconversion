page 69060 "Internal Requisitions-Released"
{
    Editable = false;
    Caption = 'Internal Requisitions';
    SourceTable = "Purchase Header";
    SourceTableView = where("Document Type" = filter("Store Requisition"), Status = const(Released), Replenishment = const(false), "Fully Issued" = const(false), "Requisition Type" = filter("Internal Use" | "Stock Replenishment" | "Technical Installation" | "Technical Maintenance"), "Beneficiary City" = const('No'));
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
                }
                field("Location Code"; "Location Code")
                {
                    Visible = true;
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
                        ApprovalEntries.Setfilters(DATABASE::"Purchase Header","Document Type","No.");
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
                        DocPrint.PrintPurchHeader(Rec);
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

                        //Ushindi-Restrict users to reopen IR
                          User.GET(USERID);
                          IF User."Unlimited Imprest Amt Approval"=FALSE THEN
                          ERROR('You do not have have permission to Re-open IRs.Please contact your system administrator');
                        //Ushindi-end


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
                action(Action1102601018)
                {
                    Caption = 'Send A&pproval Request';
                    Image = SendApprovalRequest;

                    trigger OnAction()
                    var
                        ApprovalMgt: Codeunit "Approvals Mgmt.";
                    begin
                        //IF ApprovalMgt.SendPurchaseApprovalRequest(Rec) THEN;
                    end;
                }
                action(Action1102601019)
                {
                    Caption = 'Cancel Approval Re&quest';
                    Image = Cancel;

                    trigger OnAction()
                    var
                        ApprovalMgt: Codeunit "Approvals Mgmt.";
                    begin
                        //IF ApprovalMgt.CancelPurchaseApprovalRequest(Rec,TRUE,TRUE) THEN;
                    end;
                }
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
                        ApprovalMgt: Codeunit "Approvals Mgmt.";
                    begin
                        /*IF ApprovalMgt.PrePostApprovalCheck(SalesHeader,Rec) THEN
                          ICInOutboxMgt.SendPurchDoc(Rec,FALSE);*/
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
                        SendToPosting(CODEUNIT::"Purch.-Post (Yes/No)");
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
                        SendToPosting(CODEUNIT::"Purch.-Post + Print");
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

    trigger OnOpenPage()
    var
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
    begin
        SetSecurityFilterOnRespCenter;

        JobQueueActive := PurchasesPayablesSetup.JobQueueActive;
    end;
}

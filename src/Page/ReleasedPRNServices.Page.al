page 75197 "Released PRN (Services)"
{
    Editable = false;
    Caption = 'Released Purchase Requisition(Services)';
    InsertAllowed = false;
    DeleteAllowed = false;
    SourceTable = "Purchase Header";
    SourceTableView = where("Document Type" = filter("Purchase Requisition"), Status = filter(Released), "Requisition Product Group" = const(Services));
    PageType = List;
    CardPageId = "Approved Purchase Req Card";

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
                field("Approved Requisition Amount"; "Approved Requisition Amount")
                {
                }
                field(Status; Status)
                {
                    Importance = Promoted;
                    Visible = true;
                    Style = StrongAccent;
                    StyleExpr = TRUE;
                }
                field("Location Code"; "Location Code")
                {
                    Visible = true;
                }
                field("Order Date"; "Order Date")
                {
                    Caption = 'Request Date';
                }
                field("Requisition Amount"; "Requisition Amount")
                {
                }
                field("Procurement Type"; "Procurement Type")
                {
                }
                field("Process Type"; "Process Type")
                {
                }
                field("Purchase Type"; "Purchase Type")
                {
                }
                field(Description; Description)
                {
                }
                field(Job; Job)
                {
                }
                field("Job Name"; "Job Name")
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
            group(Action1102601026)
            {
                Caption = 'O&rder';
                Image = Order;
                action(Action1102601035)
                {
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    Promoted = false;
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
                    Image = Approvals;

                    trigger OnAction()
                    var
                        ApprovalEntries: Page "Approval Entries";
                    begin
                        //ApprovalEntries.SetRecordFilters(DATABASE::"Purchase Header",BC14Compatibility.ApprovalDocumentType("Document Type"),"No.");
                        ApprovalEntries.SetRecordFilters(DATABASE::"Purchase Header","Approval Document Type"::"Purchase Requisition","No.");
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
                    Enabled = false;
                    Image = ReOpen;

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit "Release Purchase Document";
                    begin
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
                    begin
                        //IF ApprovalMgt.SendPurchaseApprovalRequest(Rec) THEN;
                    end;
                }
                action(Action1102601019)
                {
                    Caption = 'Cancel Approval Re&quest';
                    Image = Cancel;

                    trigger OnAction()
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
                    begin
                        /*
                        IF ApprovalMgt.PrePostApprovalCheck(SalesHeader,Rec) THEN
                          ICInOutboxMgt.SendPurchDoc(Rec,FALSE);

                        */
                    end;
                }
                action("Archive Document")
                {
                    Promoted = true;
                    Image = Archive;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        /*UserSetup.RESET;
                        UserSetup.SETRANGE("User ID",USERID);
                        UserSetup.SETRANGE("Archive Document",TRUE);
                        IF UserSetup.FIND('-') THEN BEGIN
                          SETRANGE("No.","No.");
                          //Specifications:=TRUE;
                          MODIFY;
                        END ELSE
                          ERROR('You don''t have rights to archive finance documents,Contact System administrator');
                          */
                    end;
                }
            }
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
        DimMgt: Codeunit DimensionManagement;
        ReportPrint: Codeunit "Test Report-Print";
        DocPrint: Codeunit "Document-Print";
        JobQueueActive: Boolean;
        OpenApprovalEntriesExist: Boolean;
        UserSetup: Record "User Setup";

    trigger OnOpenPage()
    var
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
    begin
        // IF UserSetup.GET(USERID) THEN BEGIN
        // IF UserSetup."Procurement Manager"=FALSE THEN BEGIN
        // IF UserSetup."Procurement officer" =FALSE THEN BEGIN
        // SETRANGE("Requester ID",USERID);
        // END ELSE BEGIN
        // FILTERGROUP(2);
        // SETRANGE("Assigned User ID",USERID);
        // FILTERGROUP(0)
        //  END;
        // END;
        // END;
        // SetSecurityFilterOnRespCenter;

        //JobQueueActive := PurchasesPayablesSetup.JobQueueActive;
    end;
}

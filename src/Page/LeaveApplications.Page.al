page 69074 "Leave Applications"
{
    Editable = false;
    Caption = 'Leave Applications';
    SourceTable = "Purchase Header";
    SourceTableView = where("Document Type" = const(8), Status = filter(Open | "Pending Approval"));
    PageType = List;
    CardPageId = "Leave Application";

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
                field("Responsibility Center"; "Responsibility Center")
                {
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    Caption = 'Profit Center';
                    Visible = true;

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
                field(Status; Status)
                {
                    Visible = true;
                    Style = StrongAccent;
                    StyleExpr = TRUE;
                }
                field("Order Date"; "Order Date")
                {
                    Caption = 'Request Date';
                }
                field("Leave Type"; "Leave Type")
                {
                }
                field(Description; Description)
                {
                }
                field("Balance Brought Foward"; "Balance Brought Foward")
                {
                    Editable = false;
                }
                field("No. Of Days"; "No. Of Days")
                {
                }
                field("Balance Carried Foward"; "Balance Carried Foward")
                {
                    Editable = false;
                }
                field("From Date"; "From Date")
                {
                }
                field("To Date"; "To Date")
                {
                }
            }
        }
        area(FactBoxes)
        {
            part(WorkflowStatus; "Workflow Status FactBox")
            {
                Visible = ShowWorkflowStatus;
                Enabled = false;
                Editable = false;
                ShowFilter = false;
            }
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
                        ///ApprovalEntries.Setfilters(DATABASE::"Purchase Header","Document Type","No.");
                        ApprovalEntries.Setfilters(DATABASE::"Purchase Header",14,"No.");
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
                    PromotedIsBig = true;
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
                        ReleasePurchDoc.PerformManualReopen(Rec);
                    end;
                }
                separator(Action1102601023)
                {
                }
            }
            group(Action1000000016)
            {
                Caption = 'Request Approval';
                action(SendApprovalRequest)
                {
                    Caption = 'Send A&pproval Request';
                    Promoted = true;
                    Enabled = NOT OpenApprovalEntriesExist;
                    Image = SendApprovalRequest;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        IF ApprovalsMgmt.CheckPurchaseApprovalPossible(Rec) THEN
                          ApprovalsMgmt.OnSendPurchaseDocForApproval(Rec);
                    end;
                }
                action(CancelApprovalRequest)
                {
                    Caption = 'Cancel Approval Re&quest';
                    Promoted = true;
                    Enabled = OpenApprovalEntriesExist;
                    Image = Cancel;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.OnCancelPurchaseApprovalRequest(Rec);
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
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        ShowWorkflowStatus: Boolean;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin
        //JobQueueVisible := "Job Queue Status" = "Job Queue Status"::"Scheduled for Posting";
        //HasIncomingDocument := "Incoming Document Entry No." <> 0;
        //SetExtDocNoMandatoryCondition;
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(RECORDID);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);
    end;

    trigger OnInit()
    begin
        //
    end;

    trigger OnOpenPage()
    var
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
    begin
        SetSecurityFilterOnRespCenter;

        JobQueueActive := PurchasesPayablesSetup.JobQueueActive;

        SETRANGE("Requester ID",USERID);
    end;
}

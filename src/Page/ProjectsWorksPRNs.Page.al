page 75066 "Projects Works PRNs"
{
    Caption = 'Project Purchase Requisition';
    DeleteAllowed = false;
    SourceTable = "Purchase Header";
    SourceTableView = where("Document Type" = filter("Purchase Requisition"));
    PageType = Document;
    RefreshOnActivate = true;

    layout
    {
        area(Content)
        {
            group(Control52)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    Editable = false;
                }
                field("PRN Type"; "PRN Type")
                {
                }
                field("Document Date"; "Document Date")
                {
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                    Visible = false;
                }
                field("Location Code"; "Location Code")
                {
                    Visible = true;
                }
                field("Requisition Product Group"; "Requisition Product Group")
                {
                }
                field("Requisition Template ID"; "Requisition Template ID")
                {
                    Visible = true;
                }
                field(Description; Description)
                {
                    NotBlank = true;
                    Editable = NOT OpenApprovalEntriesExist;
                    ShowMandatory = true;
                }
                field("Currency Code"; "Currency Code")
                {
                    Visible = false;
                }
                field("Job Task Budget"; "Job Task Budget")
                {
                }
                field("Requester ID"; "Requester ID")
                {
                    Editable = true;
                }
                field("Request-By No."; "Request-By No.")
                {
                    Editable = true;
                }
                field("Request-By Name"; "Request-By Name")
                {
                    Editable = true;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                }
                field("Directorate Code"; "Directorate Code")
                {
                }
                field("Department Code"; "Department Code")
                {
                    Caption = 'Department/Center Code';
                }
                field(Region; Region)
                {
                    Visible = false;
                }
                field("Procurement Plan ID"; "Procurement Plan ID")
                {
                }
                field("Procurement Plan Entry No"; "Procurement Plan Entry No")
                {
                }
                field("Purchaser Code"; "Purchaser Code")
                {
                    Caption = 'Assigned Procurement Officer';
                    Visible = PurchaseCode;
                }
                field(Job; Job)
                {
                    Caption = 'Project ID';
                    ShowMandatory = true;
                }
                field("Job Task No."; "Job Task No.")
                {
                    ShowMandatory = true;
                }
                field("PP Planning Category"; "PP Planning Category")
                {
                }
                field("PP Funding Source ID"; "PP Funding Source ID")
                {
                }
                field("PP Total Budget"; "PP Total Budget")
                {
                }
                field("PP Total Actual Costs"; "PP Total Actual Costs")
                {
                }
                field("PP Total Commitments"; "PP Total Commitments")
                {
                }
                field("PP Total Available Budget"; "PP Total Available Budget")
                {
                }
                field("PP Solicitation Type"; "PP Solicitation Type")
                {
                }
                field("PP Bid Selection Method"; "PP Bid Selection Method")
                {
                    Visible = false;
                }
                field("PP Procurement Method"; "PP Procurement Method")
                {
                }
                field("PP  Invitation Notice Type"; "PP  Invitation Notice Type")
                {
                }
                field("PP Preference/Reservation Code"; "PP Preference/Reservation Code")
                {
                }
                field("PRN Conversion Procedure"; "PRN Conversion Procedure")
                {
                }
                field("Ordered PRN"; "Ordered PRN")
                {
                    Visible = false;
                }
                field("Linked IFS No."; "Linked IFS No.")
                {
                    Visible = false;
                }
                field("Linked LPO No."; "Linked LPO No.")
                {
                    Visible = false;
                }
                field(Status; Status)
                {
                    Visible = true;
                    Editable = false;
                }
            }
            group("Project Details")
            {
                Caption = 'Project Details';
                Editable = NOT OpenApprovalEntriesExist;
                field("Project Staffing Template ID"; "Project Staffing Template ID")
                {
                }
                field("Works Equipment Template ID"; "Works Equipment Template ID")
                {
                }
                field("Planned Commencement Date"; "Planned Commencement Date")
                {
                }
                field("Priority Level"; "Priority Level")
                {
                }
                field("Works Length (Km)"; "Works Length (Km)")
                {
                }
                field("Commitments."; "Commitments.")
                {
                }
            }
            part(Specifications; "BoQ Specifications")
            {
                SubPageLink = "Document No." = field("No.");
            }
            group(PurchLines)
            {
                Caption = 'Project Details';
                Editable = NOT OpenApprovalEntriesExist;
            }
        }
        area(FactBoxes)
        {
            part("Attached Documents"; "Doc. Attachment List Factbox")
            {
                SubPageLink = "Table ID" = const(39), "No." = field("No.");
                Caption = 'Attachments';
                ApplicationArea = All;
            }
            part(ApprovalFactBox; "Approval FactBox")
            {
                ApplicationArea = Suite;
                Visible = true;
            }
            part(IncomingDocAttachFactBox; "Incoming Doc. Attach. FactBox")
            {
                ApplicationArea = Suite;
                Visible = true;
                ShowFilter = false;
            }
            part(WorkflowStatus; "Workflow Status FactBox")
            {
                ApplicationArea = Suite;
                Visible = ShowWorkflowStatus;
                Enabled = true;
                Editable = true;
                ShowFilter = false;
            }
            systempart(Control11; Links)
            {
                ApplicationArea = RecordLinks;
                Visible = false;
            }
            systempart(Control10; Notes)
            {
                ApplicationArea = Notes;
            }
            systempart(Control8; Outlook)
            {
            }
            systempart(Control7; Notes)
            {
            }
            systempart(Control6; MyNotes)
            {
            }
            systempart(Control3; Links)
            {
            }
            // TODO: chart part not supported in AL: Q5402-01
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action82)
            {
                Caption = 'Purchase Requisition';
                Image = Order;
                action(Dimensions)
                {
                    AccessByPermission = tabledata Dimension = R;
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';
                    ApplicationArea = Dimensions;
                    Promoted = true;
                    Enabled = "No." <> '';
                    PromotedIsBig = true;
                    Image = Dimensions;
                    PromotedCategory = Category8;

                    trigger OnAction()
                    begin
                        ShowDocDim;
                        CurrPage.SAVERECORD;
                    end;
                }
                action(Approvals)
                {
                    AccessByPermission = tabledata "Approval Entry" = R;
                    Caption = 'Approvals';
                    ToolTip = 'View a list of the records that are waiting to be approved. For example, you can see who requested the record to be approved, when it was sent, and when it is due to be approved.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Image = Approvals;
                    PromotedCategory = Category8;

                    trigger OnAction()
                    var
                        WorkflowsEntriesBuffer: Record "Workflows Entries Buffer";
                        ApprovalEntries: Page "Approval Entries";
                    begin
                        //ApprovalsMgmtOpen.OpenApprovalEntriesPage(RECORDID);
                        ApprovalEntries.SetRecordFilters(DATABASE::"Purchase Header",BC14Compatibility.ApprovalDocumentType("Document Type"),"No.");
                        ApprovalEntries.SetRecordFilters(DATABASE::"Purchase Header","Approval Document Type"::"Purchase Requisition","No.");
                        ApprovalEntries.RUN;
                    end;
                }
                action(Action79)
                {
                    RunObject = page "Purch. Comment Sheet";
                    Caption = 'Co&mments';
                    ToolTip = 'View or add comments for the record.';
                    ApplicationArea = Comments;
                    RunPageLink = "Document Type" = field("Document Type"), "No." = field("No."), "Document Line No." = const(0);
                    Promoted = true;
                    Image = ViewComments;
                    PromotedCategory = Category8;
                }
                action(DocAttach)
                {
                    Caption = 'Attachments';
                    ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';
                    ApplicationArea = All;
                    Promoted = true;
                    Image = Attach;
                    PromotedCategory = Category8;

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
        area(Processing)
        {
            group(Action76)
            {
                Caption = 'Approval';
                action(Approve)
                {
                    Caption = 'Approve';
                    ToolTip = 'Approve the requested changes.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;
                    PromotedIsBig = true;
                    Image = Approve;
                    PromotedCategory = Category4;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.ApproveRecordApprovalRequest(RECORDID);
                    end;
                }
                action(Reject)
                {
                    Caption = 'Reject';
                    ToolTip = 'Reject the requested changes.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;
                    PromotedIsBig = true;
                    Image = Reject;
                    PromotedCategory = Category4;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.RejectRecordApprovalRequest(RECORDID);
                    end;
                }
                action(Delegate)
                {
                    Caption = 'Delegate';
                    ToolTip = 'Delegate the requested changes to the substitute approver.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;
                    Image = Delegate;
                    PromotedCategory = Category4;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.DelegateRecordApprovalRequest(RECORDID);
                    end;
                }
                action(Comment)
                {
                    Caption = 'Comments';
                    ToolTip = 'View or add comments for the record.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;
                    Image = ViewComments;
                    PromotedCategory = Category4;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.GetApprovalComment(Rec);
                    end;
                }
            }
            group(Action71)
            {
                Caption = 'Release';
                Image = ReleaseDoc;
                action(Release)
                {
                    ShortcutKey = 'Ctrl+F9';
                    Caption = 'Re&lease';
                    ToolTip = 'Release the document to the next stage of processing. When a document is released, it will be included in all availability calculations from the expected receipt date of the items. You must reopen the document before you can make changes to it.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = ReleaseDoc;
                    PromotedCategory = Category5;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit "Release Purchase Document";
                    begin
                        //check Budget Control
                        ProcSetup.GET;
                        IF ProcSetup."Enforce Strict Proc Budget che"=TRUE THEN BEGIN
                          IF "Total PRN Amount (LCY)">= "PP Total Available Budget" THEN
                            ERROR('There is no enough Budget for No %1 Line No %2 Budget Available %3',"Procurement Plan ID","Procurement Plan Entry No","PP Total Available Budget");
                          END;


                        ReleasePurchDoc.PerformManualRelease(Rec);
                    end;
                }
                action(Reopen)
                {
                    Caption = 'Re&open';
                    ToolTip = 'Reopen the document to change it after it has been approved. Approved documents have the Released status and must be opened before they can be changed';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Enabled = Status <> Status::Open;
                    Image = ReOpen;
                    PromotedCategory = Category5;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit "Release Purchase Document";
                    begin
                        ReleasePurchDoc.PerformManualReopen(Rec);
                    end;
                }
            }
            group(Action68)
            {
                Caption = 'F&unctions';
                Image = Action;
                action(CopyDocument)
                {
                    Ellipsis = true;
                    Caption = 'Copy Document';
                    ToolTip = 'Copy document lines and header information from another purchase document to this document. You can copy a posted purchase invoice into a new purchase invoice to quickly create a similar document.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Enabled = "No." <> '';
                    Image = CopyDocument;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        CopyPurchDoc.SetPurchHeader(Rec);
                        CopyPurchDoc.RUNMODAL;
                        CLEAR(CopyPurchDoc);
                        IF GET("Document Type","No.") THEN;
                    end;
                }
                action("Suggest Lines")
                {
                    Ellipsis = true;
                    Caption = 'Suggest Lines From Requisition Template';
                    ToolTip = 'Copy document lines and header information from another purchase document to this document. You can copy a posted purchase invoice into a new purchase invoice to quickly create a similar document.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Enabled = "No." <> '';
                    Image = SuggestCapacity;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin

                        Procurement.SuggestLinesFromRequisitionWorksTemplate(Rec);
                    end;
                }
                action("Suggest Personnel")
                {
                    Ellipsis = true;
                    Caption = 'Suggest Personnel/Equipment Specification';
                    ToolTip = 'Copy document lines and header information from another purchase document to this document. You can copy a posted purchase invoice into a new purchase invoice to quickly create a similar document.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Enabled = "No." <> '';
                    Image = SuggestCapacity;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin

                        Procurement.SuggestPRNPersonnel_equipmentSpecification(Rec);
                    end;
                }
                action(AttachDocuments)
                {
                    Caption = 'Attach Document';
                    Promoted = true;
                    Visible = true;
                    PromotedIsBig = true;
                    Image = Attach;
                    PromotedCategory = Process;
                    PromotedOnly = true;

                    trigger OnAction()
                    begin
                        DMSManagement.UploadDocument(DMSDocuments."Document Type"::"Imprest Memo","No.",'Imprest Memo',RECORDID);
                    end;
                }
                action("Create Invitation Notice")
                {
                    Promoted = true;
                    Visible = status = status::Released;
                    Image = CreateForm;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        Procurement.CreateInvitationNotice(Rec);
                    end;
                }
            }
            group(Action19)
            {
                Caption = 'Request Approval';
                action(SendApprovalRequest)
                {
                    Caption = 'Send A&pproval Request';
                    ToolTip = 'Request approval of the document.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Enabled = NOT OpenApprovalEntriesExist AND CanRequestApprovalForFlow;
                    PromotedIsBig = true;
                    Image = SendApprovalRequest;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        TESTFIELD("Shortcut Dimension 1 Code");
                        TESTFIELD("Shortcut Dimension 2 Code");
                        TESTFIELD(Description);
                        //TESTFIELD("Requisition Amount");
                        ProcSetup.GET;
                        IF ProcSetup."Enforce Strict Proc Budget che"=TRUE THEN BEGIN
                          IF "Total PRN Amount (LCY)">= "PP Total Available Budget" THEN
                            ERROR('There is no enough Budget for No %1 Line No %2 Budget Available %3',"Procurement Plan ID","Procurement Plan Entry No","PP Total Available Budget");
                          END;

                        IF ApprovalsMgmt.CheckPurchaseApprovalPossible(Rec) THEN
                          ApprovalsMgmt.OnSendPurchaseDocForApproval(Rec);
                    end;
                }
                action(CancelApprovalRequest)
                {
                    Caption = 'Cancel Approval Re&quest';
                    ToolTip = 'Cancel the approval request.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Enabled = CanCancelApprovalForRecord OR CanCancelApprovalForFlow;
                    Image = CancelApprovalRequest;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        WorkflowWebhookMgt: Codeunit "Workflow Webhook Management";
                    begin
                        ApprovalsMgmt.OnCancelPurchaseApprovalRequest(Rec);
                        WorkflowWebhookMgt.FindAndCancel(RECORDID);
                    end;
                }
                action("Personnel Specification")
                {
                    RunObject = page "PRN Personnel Specification";
                    RunPageLink = "Document No." = field("No."), "Document Type" = field("Document Type");
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Employee;
                    PromotedCategory = Category9;
                }
                action("Equipment Specification")
                {
                    RunObject = page "PRN Equipment Specification";
                    RunPageLink = "Document Type" = field("Document Type"), "Document No." = field("No.");
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Giro;
                    PromotedCategory = Category9;
                }
            }
            group(Action13)
            {
                Caption = 'Print';
                Image = Print;
                action(Action5)
                {
                    Caption = 'Check Budget Availability';
                    Promoted = true;
                    Visible = false;
                    PromotedIsBig = true;
                    Image = Balance;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin

                        /*BCSetup.GET;
                        IF NOT BCSetup.Mandatory THEN
                           EXIT;*/

                        /*F NOT CheckforRequiredFields THEN
                           ERROR('There might be some lines missing the key fields: [TYPE, NO.,AMOUNT] Please recheck your document lines');*/

                        IF Status=Status::Released THEN
                          ERROR('This document has already been released. This functionality is available for open documents only');
                        /*IF SomeLinesCommitted THEN BEGIN
                           IF NOT CONFIRM( 'Some or All the Lines Are already Committed do you want to continue',TRUE, "Document Type") THEN
                                ERROR('Budget Availability Check and Commitment Aborted');
                          DeleteCommitment.RESET;
                          DeleteCommitment.SETRANGE(DeleteCommitment."Document Type",DeleteCommitment."Document Type"::LPO);
                          DeleteCommitment.SETRANGE(DeleteCommitment."Document No.","No.");
                          DeleteCommitment.DELETEALL;
                        END;*/
                           Commitment.CheckLPOCommittment(Rec);

                        //MESSAGE('Commitments done Successfully for Doc. No %1',"No.");
                    end;
                }
                action(Action2)
                {
                    Caption = 'Cancel Budget Commitment';
                    Promoted = true;
                    Visible = false;
                    PromotedIsBig = true;
                    Image = CancelAllLines;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                            TESTFIELD(Status,Status::Open);

                           IF NOT CONFIRM( 'Are you sure you want to Cancel All Commitments Done for this document',TRUE, "Document Type") THEN
                                ERROR('Budget Availability Check and Commitment Aborted');

                          DeleteCommitment.RESET;
                          DeleteCommitment.SETRANGE(DeleteCommitment."Commitment Type",DeleteCommitment."Commitment Type"::LPO);
                          DeleteCommitment.SETRANGE(DeleteCommitment."Document No.","No.");
                          DeleteCommitment.DELETEALL;
                          //Tag all the Purchase Line entries as Uncommitted
                          /*PurchLine.RESET;
                          PurchLine.SETRANGE(PurchLine."Document Type","Document Type");
                          PurchLine.SETRANGE(PurchLine."Document No.","No.");
                          IF PurchLine.FIND('-') THEN BEGIN
                             REPEAT
                                PurchLine.Committed:=FALSE;
                                PurchLine.MODIFY;
                             UNTIL PurchLine.NEXT=0;
                          END;*/

                        MESSAGE('Commitments Cancelled Successfully for Doc. No %1',"No.");
                    end;
                }
                action(Action4)
                {
                    Ellipsis = true;
                    Caption = '&Print';
                    Promoted = true;
                    Image = Print;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        /*IF Status<>Status::Released THEN
                        ERROR(Text001);
                        IF Status=Status::Released THEN BEGIN
                        DocPrint.PrintPurchHeader(Rec);
                          END;*/

                        SETRANGE("No.","No.");
                        REPORT.RUN(50097,TRUE,TRUE,Rec)
                    end;
                }
            }
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
        ApprovalsMgmtOpen: Codeunit "Approvals Mgmt.";
        ChangeExchangeRate: Page "Change Exchange Rate";
        CopyPurchDoc: Report "Copy Purchase Document";
        MoveNegPurchLines: Report "Move Negative Purchase Lines";
        ReportPrint: Codeunit "Test Report-Print";
        DocPrint: Codeunit "Document-Print";
        UserMgt: Codeunit "User Setup Management";
        ArchiveManagement: Codeunit ArchiveManagement;
        JobQueueVisible: Boolean;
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
        AvailableBudget: Decimal;
        Commitment: Codeunit "Procurement Processing";
        DeleteCommitment: Record "Commitment Entries1";
        s: Boolean;
        OpenApprovalEntriesExist: Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        CanCancelApprovalForRecord: Boolean;
        CanRequestApprovalForFlow: Boolean;
        CanCancelApprovalForFlow: Boolean;
        Procurement: Codeunit "Procurement Processing";
        ShowWorkflowStatus: Boolean;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        ProcSetup: Record "Procurement Setup";
        PurchaseCode: Boolean;
        DMSDocuments: Record "DMS Documents";
        DMSManagement: Codeunit "DMS Management";

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        WorkflowWebhookMgt: Codeunit "Workflow Webhook Management";
    begin
        //JobQueueVisible := "Job Queue Status" = "Job Queue Status"::"Scheduled for Posting";
        //HasIncomingDocument := "Incoming Document Entry No." <> 0;
        //SetExtDocNoMandatoryCondition;
        //OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(RECORDID);


        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(RECORDID);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(RECORDID);

        WorkflowWebhookMgt.GetCanRequestAndCanCancel(RECORDID,CanRequestApprovalForFlow,CanCancelApprovalForFlow);
    end;

    trigger OnOpenPage()
    begin
        SetControlAppearance;
        // IF UserMgt.GetPurchasesFilter <> '' THEN BEGIN
        //  FILTERGROUP(2);
        //  SETRANGE("Responsibility Center",UserMgt.GetPurchasesFilter);
        //  FILTERGROUP(0);
        // END;
        PurchaseCode:=FALSE;
        IF (Status=Status::Released) THEN BEGIN
            PurchaseCode:=TRUE;
          END;
        IF (Status=Status::"Pending Approval") THEN BEGIN
            CurrPage.EDITABLE:=FALSE;
          END;
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    begin
        PurchaseCode:=FALSE;
        IF (Status=Status::Released) THEN BEGIN
            PurchaseCode:=TRUE;
          END;
    end;

    trigger OnAfterGetRecord()
    begin
        JobQueueVisible := "Job Queue Status" = "Job Queue Status"::"Scheduled for Posting";
        SetControlAppearance;

        "Document Type":="Document Type"::"Purchase Requisition";
        "Procurement Type":='WORKS';

        IF (Status=Status::"Pending Approval") THEN BEGIN
            CurrPage.EDITABLE:=FALSE;
          END;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        //"Responsibility Center" := UserMgt.GetPurchasesFilter;
        "Requisition Type":="Requisition Type"::Project;
        "Document Type":="Document Type"::"Purchase Requisition";
        "PRN Type":="PRN Type"::"Project Works";
        "Requisition Product Group":="Requisition Product Group"::Works;
        "Procurement Type":='WORKS';
        "Procurement Plan ID":=ProcSetup."Effective Procurement Plan";
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        "Requisition Type":="Requisition Type"::Project;
        "Document Type":="Document Type"::"Purchase Requisition";
        "PRN Type":="PRN Type"::"Project Works";
        "Requisition Product Group":="Requisition Product Group"::Works;
        "Procurement Type":='WORKS';
        "Procurement Plan ID":=ProcSetup."Effective Procurement Plan";
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        CurrPage.SAVERECORD;
        EXIT(ConfirmDeletion);
    end;

    trigger OnAfterGetCurrRecord()
    begin
        //CurrPage.IncomingDocAttachFactBox.PAGE.LoadDataFromRecord(Rec);
        ShowWorkflowStatus := CurrPage.WorkflowStatus.PAGE.SetFilterOnWorkflowRecord(RECORDID);
    end;
}

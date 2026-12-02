page 70059 "Purchase Requisition Header"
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
            group(Control1)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    Editable = false;
                }
                field("Requester ID"; "Requester ID")
                {
                    Editable = false;
                }
                field("Request-By No."; "Request-By No.")
                {
                    Editable = false;
                }
                field("Due Date"; "Due Date")
                {
                }
                field("Request-By Name"; "Request-By Name")
                {
                    Editable = false;
                }
                field(HOD; HOD)
                {
                    Visible = false;
                }
                field("Location Code"; "Location Code")
                {
                    Visible = false;
                    Editable = NOT OpenApprovalEntriesExist;
                    ShowMandatory = true;
                }
                field("Order Date"; "Order Date")
                {
                    Caption = 'Request Date';
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field(Description; Description)
                {
                    Caption = 'Procurement Title';
                    NotBlank = true;
                    MultiLine = true;
                    ShowMandatory = true;
                }
                field(Specifications; Specifications)
                {
                    Visible = false;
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
                field("Requisition Type"; "Requisition Type")
                {
                    Visible = false;
                }
                field(Status; Status)
                {
                    Visible = true;
                    Editable = false;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    Visible = false;
                    Editable = NOT OpenApprovalEntriesExist;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        ShortcutDimension2CodeOnAfterV;
                    end;
                }
                field("Department Code"; "Department Code")
                {
                    Caption = 'Department Code';
                }
                field("Department Name"; "Department Name")
                {
                    Editable = false;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    Visible = false;
                    Editable = NOT OpenApprovalEntriesExist;
                    ShowMandatory = true;
                }
                field("Project Name"; "Project Name")
                {
                    Caption = 'Program Name';
                    Visible = false;
                    Editable = false;
                }
                field("Shortcut Dimension 3 Code"; "Shortcut Dimension 3 Code")
                {
                    Visible = false;
                    Editable = NOT OpenApprovalEntriesExist;
                    ShowMandatory = true;
                }
                field("Unit  Name"; "Unit  Name")
                {
                    Caption = 'Section Name';
                    Visible = false;
                }
                field("Requisition Amount"; "Requisition Amount")
                {
                    Style = Favorable;
                    StyleExpr = TRUE;
                }
                field("No. of Archived Versions"; "No. of Archived Versions")
                {
                    Importance = Additional;
                }
                field("Process Type"; "Process Type")
                {
                    Visible = false;
                }
                field("Purchase Type"; "Purchase Type")
                {
                    Visible = false;
                }
                field("Procurement Plan"; "Procurement Plan")
                {
                }
                field("Procurement Plan Item"; "Procurement Plan Item")
                {
                    Visible = false;
                }
                field("Procurement Plan Item Descript"; "Procurement Plan Item Descript")
                {
                    Caption = 'Procurement Plan Item Description';
                    Visible = false;
                }
                field("General Item Category"; "General Item Category")
                {
                    Visible = false;
                }
                field("Item Category"; "Item Category")
                {
                    Visible = false;
                }
                field("Item Category Description"; "Item Category Description")
                {
                    Visible = false;
                }
                field("Directorate Code"; "Directorate Code")
                {
                }
                field(Division; Division)
                {
                }
                field(Job; Job)
                {
                    Visible = false;
                    ShowMandatory = true;
                }
                field("Job Name"; "Job Name")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Job Task No."; "Job Task No.")
                {
                    Visible = false;
                    ShowMandatory = true;
                }
                field(Approver; Approver)
                {
                    Visible = false;
                }
                field("Archive Document"; "Archive Document")
                {
                    Editable = false;
                }
                field("Archived By"; "Archived By")
                {
                    Editable = false;
                }
                field("Archived Date"; "Archived Date")
                {
                    Editable = false;
                }
                field("Archived Time"; "Archived Time")
                {
                    Editable = false;
                }
            }
            part(PurchLines; "Purchase Requisition Subform")
            {
                SubPageLink = "Document No." = field("No."), "Procurement Plan" = field("Procurement Plan");
                Editable = NOT OpenApprovalEntriesExist;
                UpdatePropagation = Both;
            }
        }
        area(FactBoxes)
        {
            part(Control1903326807; "Item Replenishment FactBox")
            {
                SubPageLink = "No." = field("No.");
                Provider = PurchLines;
                Visible = false;
            }
            part(Control1906354007; "Approval FactBox")
            {
                SubPageLink = "Table ID" = const(38), "Document Type" = field("Document Type"), "Document No." = field("No.");
                Visible = false;
            }
            part(Control3; "Purchase Line FactBox")
            {
                SubPageLink = "Document Type" = field("Document Type"), "No." = field("No."), "Line No." = field("Line No.");
                Provider = PurchLines;
            }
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
            group(Action61)
            {
                Caption = 'O&rder';
                Image = Order;
                action(Action129)
                {
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Dimensions;

                    trigger OnAction()
                    begin
                        ShowDocDim;
                        CurrPage.SAVERECORD;
                    end;
                }
                action(Action220)
                {
                    Caption = 'Approvals';
                    Promoted = true;
                    PromotedIsBig = false;
                    Image = Approvals;

                    trigger OnAction()
                    var
                        ApprovalEntries: Page "Approval Entries";
                    begin
                        ApprovalEntries.SetRecordFilters(DATABASE::"Purchase Header",BC14Compatibility.ApprovalDocumentType("Document Type"),"No.");
                        ApprovalEntries.SetRecordFilters(DATABASE::"Purchase Header","Approval Document Type"::"Purchase Requisition","No.");
                        ApprovalEntries.RUN;
                    end;
                }
                action(Action65)
                {
                    RunObject = page "Purch. Comment Sheet";
                    Caption = 'Co&mments';
                    RunPageLink = "Document Type" = field("Document Type"), "No." = field("No."), "Document Line No." = const(0);
                    Image = ViewComments;
                }
                action(DocAttach1)
                {
                    Caption = 'Attach Documents';
                    ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';
                    ApplicationArea = All;
                    Promoted = true;
                    Visible = false;
                    PromotedIsBig = true;
                    Image = Attach;
                    PromotedCategory = Category5;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        DocumentAttachmentDetails: Page "Document Attachment Details";
                        RecRef: RecordRef;
                    begin
                        /*RecRef.GETTABLE(Rec);
                        DocumentAttachmentDetails.OpenForRecRef(RecRef);
                        DocumentAttachmentDetails.RUN;*/
                        /*
                        ELSE
                        RecRef.GETTABLE(Rec);
                        DocumentAttachmentDetails.OpenForRecRef(RecRef);
                        DocumentAttachmentDetails.RUN;
                        //*/
                        /*RecRef.GETTABLE(Rec);
                        DocumentAttachmentDetails.OpenForRecRef(RecRef);
                        DocumentAttachmentDetails.RUNMODAL;
                        */
                        DMSManagement.UploadPRNDoc("No.",'Purchase Requisitions',RECORDID)
                    end;
                }
                action(DocAttach)
                {
                    Caption = 'Attachments';
                    ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';
                    ApplicationArea = All;
                    Promoted = true;
                    Visible = true;
                    Image = Attach;
                    PromotedCategory = Category8;

                    trigger OnAction()
                    var
                        DocumentAttachmentDetails: Page "Document Attachment Details";
                        RecRef: RecordRef;
                    begin
                        ////21.10.2019...Hunaina
                        Purch.RESET;
                        Purch.SETRANGE("No.","Requisition No");
                        IF Purch.FINDSET THEN BEGIN
                        RecRef.GETTABLE(Purch);
                        DocumentAttachmentDetails.OpenForRecRef(RecRef);
                        DocumentAttachmentDetails.RUN;
                        END
                        ELSE
                        RecRef.GETTABLE(Rec);
                        DocumentAttachmentDetails.OpenForRecRef(RecRef);
                        DocumentAttachmentDetails.RUN;

                        /*RecRef.GETTABLE(Rec);
                        DocumentAttachmentDetails.OpenForRecRef(RecRef);
                        DocumentAttachmentDetails.RUNMODAL;*/
                    end;
                }
                action(Comments)
                {
                    Caption = 'Comments';
                    ToolTip = 'View or add comments for the record.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Enabled = ShowRecCommentsEnabled;
                    Image = ViewComments;
                    PromotedCategory = Process;
                    Scope = Repeater;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        RecRef: RecordRef;
                    begin
                        /*RecRef.GET("Record ID to Approve");
                        CLEAR(ApprovalsMgmt);
                        ApprovalsMgmt.GetApprovalCommentForWorkflowStepInstanceID(RecRef,"Workflow Step Instance ID");*/
                    end;
                }
            }
            group(Action1000000015)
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
                        TESTFIELD("Shortcut Dimension 1 Code");
                        //TESTFIELD("Shortcut Dimension 2 Code");
                        TESTFIELD(Description);
                        //TESTFIELD(Job);
                        //TESTFIELD("Job Task No.");
                        //TESTFIELD("Requester ID",USERID);
                        IF "General Item Category"<>'GOODS' THEN BEGIN
                          Attachmentrec.RESET;
                          Attachmentrec.SETRANGE("No.","No.");
                          IF Attachmentrec.FINDSET=FALSE THEN
                            ERROR('You Must attach scope of work');
                          END;
                        TESTFIELD("Requisition Amount");

                        /*
                        TotalAmount:=0;
                        CALCFIELDS("Requisition Amount");
                        TotalAmount:="Requisition Amount";
                        CashMgmtSetup.GET;
                        IF (CashMgmtSetup."Check Budget Vailability"=TRUE) THEN BEGIN
                          IF (TotalAmount>"Job Task Remaining Amount") THEN
                             ERROR('Purchase Requisition of Amount (%1) is more than Available Amount (%2)',TotalAmount,"Job Task Remaining Amount");
                          END;*/

                        IF ApprovalsMgmt.CheckPurchaseApprovalPossible(Rec) THEN
                          ApprovalsMgmt.OnSendPurchaseDocForApproval(Rec);
                        // IF ApprovalsMgmt.CheckPurchaseApprovalPossible(Rec) THEN
                        //  ApprovalsMgmt.OnSendPurchaseDocForApproval(Rec);
                    end;
                }
                action(Action40)
                {
                    Caption = 'Archive Document';
                    Promoted = true;
                    Enabled = NOT OpenApprovalEntriesExist;
                    Image = Archive;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        //dennison archive process
                        IF CONFIRM ('Are you sure you want to archive this purchase requisition', TRUE) THEN BEGIN
                          IF Rec.Status <> Rec.Status::Open THEN
                                ERROR('You can only archive documents with Status = Open.\nCurrent Status: %1', Rec.Status);

                        IF NOT UserSetup.GET(USERID) THEN
                                ERROR('User Setup is missing for user %1.', USERID);

                        IF NOT UserSetup."Procurement officer" THEN
                                ERROR('Only Procurement Officers are allowed to archive documents.');
                         Rec."Archive Document" := TRUE;
                         "Archived By":=USERID;
                         "Archived Date":=TODAY;
                         "Archived Time":=TIME;
                            Rec.MODIFY(TRUE);

                            MESSAGE('Document has been archived successfully.');
                        END;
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
                        WorkflowWebhookManagement: Codeunit "Workflow Webhook Management";
                    begin
                        //TESTFIELD("Requester ID",USERID);
                        //ApprovalsMgmt.OnCancelPurchaseApprovalRequest(Rec);
                        //IF ApprovalsMgmt.CheckPurchaseApprovalPossible(Rec) THEN
                        //ApprovalsMgmt.OnCancelPurchaseApprovalRequest(Rec);
                        //WorkflowWebhookManagement.FindAndCancel(RECORDID);
                        //MESSAGE('test1');
                        ApprovalsMgmt.OnCancelPurchaseApprovalRequest(Rec);
                        //MESSAGE('test2');
                    end;
                }
            }
            group(Action13)
            {
                Caption = 'Release';
                Image = ReleaseDoc;
                separator(Action73)
                {
                }
                action(Release)
                {
                    ShortcutKey = 'Ctrl+F9';
                    Caption = 'Re&lease';
                    Promoted = true;
                    Enabled = false;
                    Image = ReleaseDoc;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit "Release Purchase Document";
                    begin
                        ReleasePurchDoc.PerformManualRelease(Rec);
                    end;
                }
                action(Action138)
                {
                    Caption = 'Re&open';
                    Image = ReOpen;

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit "Release Purchase Document";
                    begin
                        IF Status=Status::"Pending Approval" THEN
                          Status:=Status::Open;
                        MODIFY;
                        //ReleasePurchDoc.PerformManualReopen(Rec);
                    end;
                }
                separator(Action611)
                {
                }
            }
            group(Action15)
            {
                Caption = 'Approval';
                Image = Approval;
            }
            group(Action19)
            {
                Caption = 'Print';
                Image = Print;
                action(Action5)
                {
                    Caption = 'Check Budget Availability';
                    Promoted = true;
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
                action(Action4)
                {
                    Caption = 'Cancel Budget Commitment';
                    Promoted = true;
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
                action(Action9)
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
            group(Action31)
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
                    Visible = NOT OpenApprovalEntriesExist;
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
                action(Reject1)
                {
                    Caption = 'Request More Info';
                    ToolTip = 'Reject the requested changes.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;
                    PromotedIsBig = true;
                    Image = Save;
                    PromotedCategory = Category4;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.RejectRecordApprovalRequest(RECORDID);
                    end;
                }
            }
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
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
        OpenApprovalEntriesExist: Boolean;
        ShowWorkflowStatus: Boolean;
        AvailableBudget: Decimal;
        Commitment: Codeunit "Procurement Processing";
        DeleteCommitment: Record "Commitment Entries1";
        Attachmentrec: Record "Document Attachment";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        CanCancelApprovalForRecord: Boolean;
        DocumentIsPosted: Boolean;
        CanRequestApprovalForFlow: Boolean;
        CanCancelApprovalForFlow: Boolean;
        DateStyle: Text;
        ShowAllEntries: Boolean;
        ShowChangeFactBox: Boolean;
        ShowRecCommentsEnabled: Boolean;
        ShowCommentFactbox: Boolean;
        Purch: Record "Purchase Header";
        PaymentPost: Codeunit "Payments-Post";
        ShowAttach: Boolean;
        Committment: Codeunit Committment;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        UserSetup: Record "User Setup";
        ImprestHeader: Record Payments;
        ImprestLines: Record "Imprest Lines";
        Text0001: Label 'You cannot Cancel document No. %1. Documents can only be cancelled by initiators ';
        TotalAmount: Decimal;
        CashMgmtSetup: Record "Cash Management Setup";
        DMSManagement: Codeunit "DMS Management";

    local procedure Post(PostingCodeunitID: Integer)
    begin
        SendToPosting(PostingCodeunitID);
        IF "Job Queue Status" = "Job Queue Status"::"Scheduled for Posting" THEN
          CurrPage.CLOSE;
        CurrPage.UPDATE(FALSE);
    end;

    local procedure ApproveCalcInvDisc()
    begin
        CurrPage.PurchLines.PAGE.ApproveCalcInvDisc;
    end;

    local procedure BuyfromVendorNoOnAfterValidate()
    begin
        IF GETFILTER("Buy-from Vendor No.") = xRec."Buy-from Vendor No." THEN
          IF "Buy-from Vendor No." <> xRec."Buy-from Vendor No." THEN
            SETRANGE("Buy-from Vendor No.");
        CurrPage.UPDATE;
    end;

    local procedure PurchaserCodeOnAfterValidate()
    begin
        CurrPage.PurchLines.PAGE.UpdateForm(TRUE);
    end;

    local procedure PaytoVendorNoOnAfterValidate()
    begin
        CurrPage.UPDATE;
    end;

    local procedure ShortcutDimension1CodeOnAfterV()
    begin
        CurrPage.PurchLines.PAGE.UpdateForm(TRUE);
    end;

    local procedure ShortcutDimension2CodeOnAfterV()
    begin
        CurrPage.PurchLines.PAGE.UpdateForm(TRUE);
    end;

    local procedure PricesIncludingVATOnAfterValid()
    begin
        CurrPage.UPDATE;
    end;

    local procedure CurrencyCodeOnAfterValidate()
    begin
        CurrPage.PurchLines.PAGE.UpdateForm(TRUE);
    end;

    local procedure Prepayment37OnAfterValidate()
    begin
        CurrPage.UPDATE;
    end;

    local procedure SetDateStyle()
    begin
        /*DateStyle := '';
        IF IsOverdue THEN
          DateStyle := 'Attention';
        */
    end;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(RECORDID);
    end;

    trigger OnOpenPage()
    begin
        SetControlAppearance;
        IF UserMgt.GetPurchasesFilter <> '' THEN BEGIN
          FILTERGROUP(2);
          SETRANGE("Responsibility Center",UserMgt.GetPurchasesFilter);
          FILTERGROUP(0);
        END;


        "Document Type":="Document Type"::"Purchase Requisition";
    end;

    trigger OnAfterGetRecord()
    begin
        JobQueueVisible := "Job Queue Status" = "Job Queue Status"::"Scheduled for Posting";
        SetControlAppearance;

        "Document Type":="Document Type"::"Purchase Requisition";
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Responsibility Center" := UserMgt.GetPurchasesFilter;
        "Requisition Type":="Requisition Type"::Project;
        "Document Type":="Document Type"::"Purchase Requisition";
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

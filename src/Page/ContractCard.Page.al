page 75284 "Contract Card"
{
    SourceTable = "Purchase Header";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("No."; "No.")
                {
                }
                field("Document Date"; "Document Date")
                {
                }
                field("Contract Description"; "Contract Description")
                {
                }
                field("Contract Start Date"; "Contract Start Date")
                {
                }
                field("Contract End Date"; "Contract End Date")
                {
                }
                field("Notice of Award No."; "Notice of Award No.")
                {
                }
                field("Awarded Bid No"; "Awarded Bid No")
                {
                }
                field("Award Tender Sum Inc Taxes"; "Award Tender Sum Inc Taxes")
                {
                }
                field("IFS Code"; "IFS Code")
                {
                }
                field("Tender Name"; "Tender Name")
                {
                }
                field(Job; Job)
                {
                }
                field("Contract Type"; "Contract Type")
                {
                }
                field("Governing Laws"; "Governing Laws")
                {
                }
                field("Contract Status"; "Contract Status")
                {
                }
                field("Procuring Entity (PE) Name"; "Procuring Entity (PE) Name")
                {
                }
                field("PE Representative"; "PE Representative")
                {
                }
                field("Your Reference"; "Your Reference")
                {
                }
            }
            group(Control25)
            {
                Caption = 'Contracting Vendor Details';
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
                {
                    Caption = 'Vendor No.';
                    ToolTip = 'Specifies the number of the vendor who delivers the products.';
                    ApplicationArea = Suite;
                    NotBlank = true;
                    Importance = Additional;

                    trigger OnValidate()
                    begin
                        OnAfterValidateBuyFromVendorNo(Rec,xRec);
                        CurrPage.UPDATE;
                    end;
                }
                field("Buy-from Vendor Name"; "Buy-from Vendor Name")
                {
                    Caption = 'Vendor Name';
                    ToolTip = 'Specifies the name of the vendor who delivers the products.';
                    ApplicationArea = Suite;
                    Importance = Promoted;

                    trigger OnValidate()
                    begin
                        OnAfterValidateBuyFromVendorNo(Rec,xRec);

                        CurrPage.UPDATE;
                    end;
                }
                field("VAT Registration No."; "VAT Registration No.")
                {
                    Caption = 'Tax Registration (PIN)';
                }
                field("Buy-from Address"; "Buy-from Address")
                {
                    Caption = 'Address';
                    ToolTip = 'Specifies the address of the vendor who ships the items.';
                    ApplicationArea = Suite;
                    Importance = Additional;
                    QuickEntry = false;
                }
                field("Buy-from Address 2"; "Buy-from Address 2")
                {
                    Caption = 'Address 2';
                    ToolTip = 'Specifies additional address information.';
                    ApplicationArea = Suite;
                    Importance = Additional;
                    QuickEntry = false;
                }
                field("Buy-from Post Code"; "Buy-from Post Code")
                {
                    Caption = 'Post Code';
                    ToolTip = 'Specifies the postal code.';
                    ApplicationArea = Suite;
                    Importance = Additional;
                    QuickEntry = false;
                }
                field("Buy-from City"; "Buy-from City")
                {
                    Caption = 'City';
                    ToolTip = 'Specifies the city of the vendor who ships the items.';
                    ApplicationArea = Suite;
                    Importance = Additional;
                    QuickEntry = false;
                }
                field("Buy-from Contact No."; "Buy-from Contact No.")
                {
                    Caption = 'Contact No.';
                    ToolTip = 'Specifies the number of your contact at the vendor.';
                    ApplicationArea = Suite;
                    Importance = Additional;
                }
                field("Buy-from Country/Region Code"; "Buy-from Country/Region Code")
                {
                    Caption = 'Country';
                }
                field("Language Code"; "Language Code")
                {
                }
            }
            part(PurchLines; "Contract Lines Subform")
            {
                SubPageLink = "Document No." = field("No.");
                Caption = 'Contract Lines';
                ApplicationArea = Suite;
                Enabled = "Buy-from Vendor No." <> '';
                Editable = "Buy-from Vendor No." <> '';
                UpdatePropagation = Both;
            }
            part(Control68; "Purchase Contract Payment Term")
            {
                SubPageLink = "No." = field("No.");
                Caption = 'Contract Payment Terms';
            }
        }
        area(FactBoxes)
        {
            part("Attached Documents"; "Doc. Attachment List Factbox")
            {
                SubPageLink = "Table ID" = const(38), "No." = field("No."), "Document Type" = field("Document Type");
                Caption = 'Attachments';
                ApplicationArea = All;
            }
            part(Control30; "Pending Approval FactBox")
            {
                SubPageLink = "Table ID" = const(38), "Document Type" = field("Document Type"), "Document No." = field("No.");
                ApplicationArea = Suite;
                Visible = OpenApprovalEntriesExistForCurrUser;
            }
            part(ApprovalFactBox; "Approval FactBox")
            {
                ApplicationArea = Suite;
                Visible = false;
            }
            part(Control9; "Vendor Details FactBox")
            {
                SubPageLink = "No." = field("Buy-from Vendor No.");
                ApplicationArea = Suite;
            }
            part(Control8; "Vendor Statistics FactBox")
            {
                SubPageLink = "No." = field("Pay-to Vendor No.");
                ApplicationArea = Suite;
            }
            part(WorkflowStatus; "Workflow Status FactBox")
            {
                ApplicationArea = Suite;
                Visible = ShowWorkflowStatus;
                Enabled = false;
                Editable = false;
                ShowFilter = false;
            }
            systempart(Control5; Links)
            {
                ApplicationArea = RecordLinks;
                Visible = false;
            }
            systempart(Control4; Notes)
            {
                ApplicationArea = Notes;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action63)
            {
                Caption = 'O&rder';
                Image = Order;
                action(Statistics)
                {
                    ShortcutKey = 'F7';
                    Caption = 'Statistics';
                    ToolTip = 'View statistical information, such as the value of posted entries, for the record.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Statistics;
                    PromotedCategory = Category8;

                    trigger OnAction()
                    begin
                        PAGE.RUNMODAL(PAGE::"Purchase Order Statistics",Rec);
                        PurchCalcDiscByType.ResetRecalculateInvoiceDisc(Rec);
                    end;
                }
                action(Action62)
                {
                    RunObject = page "Vendor Card";
                    ShortcutKey = 'Shift+F7';
                    Caption = 'Card';
                    ToolTip = 'View or edit detailed information about the vendor on the purchase document.';
                    ApplicationArea = Suite;
                    RunPageLink = "No." = field("Buy-from Vendor No.");
                    Promoted = true;
                    Image = EditLines;
                    PromotedCategory = Category8;
                }
                action(Action61)
                {
                    RunObject = page "Purch. Comment Sheet";
                    Caption = 'Co&mments';
                    ToolTip = 'View or add comments for the record.';
                    ApplicationArea = Suite;
                    RunPageLink = "Document Type" = const("Blanket Order"), "No." = field("No."), "Document Line No." = const(0);
                    Promoted = true;
                    Image = ViewComments;
                    PromotedCategory = Category8;
                }
                action(Action60)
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
                    begin
                        ApprovalsMgmtOpen.OpenApprovalEntriesPage(RECORDID);
                    end;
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
            group(Action56)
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
                    ToolTip = 'Reject the approval request.';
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
                    ToolTip = 'Delegate the approval to a substitute approver.';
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
            group(Action51)
            {
                Caption = 'F&unctions';
                Image = Action;
                action(CalculateInvoiceDiscount)
                {
                    AccessByPermission = tabledata "Vendor Invoice Disc." = R;
                    Caption = 'Calculate &Invoice Discount';
                    ToolTip = 'Calculate the invoice discount for the entire purchase invoice.';
                    ApplicationArea = Suite;
                    Image = CalculateInvoiceDiscount;

                    trigger OnAction()
                    begin
                        ApproveCalcInvDisc;
                        PurchCalcDiscByType.ResetRecalculateInvoiceDisc(Rec);
                    end;
                }
                separator(Action49)
                {
                }
                action(CopyDocument)
                {
                    Ellipsis = true;
                    Caption = 'Copy Document';
                    ToolTip = 'Copy document lines and header information from another sales document to this document. You can copy a posted sales invoice into a new sales invoice to quickly create a similar document.';
                    ApplicationArea = Suite;
                    Enabled = "No." <> '';
                    Image = CopyDocument;

                    trigger OnAction()
                    begin
                        CopyPurchDoc.SetPurchHeader(Rec);
                        CopyPurchDoc.RUNMODAL;
                        CLEAR(CopyPurchDoc);
                    end;
                }
                action(Action47)
                {
                    Caption = 'Archi&ve Document';
                    ToolTip = 'Archive Document.';
                    ApplicationArea = Suite;
                    Image = Archive;

                    trigger OnAction()
                    begin
                        ArchiveManagement.ArchivePurchDocument(Rec);
                        CurrPage.UPDATE(FALSE);
                    end;
                }
                action(Release)
                {
                    ShortcutKey = 'Ctrl+F9';
                    Caption = 'Re&lease';
                    ToolTip = 'Release the document to the next stage of processing. When a document is released, it will be included in all availability calculations from the expected receipt date of the items. You must reopen the document before you can make changes to it.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = ReleaseDoc;
                    PromotedCategory = Category7;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit "Release Purchase Document";
                    begin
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
                    PromotedCategory = Category7;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit "Release Purchase Document";
                    begin
                        ReleasePurchDoc.PerformManualReopen(Rec);
                    end;
                }
                action("Contract Documents")
                {
                    RunObject = page "Purchase Contract Documents";
                    RunPageLink = "No." = field("No.");
                    Promoted = true;
                    Image = ContactReference;
                    PromotedCategory = Category4;
                }
                action("Contract Insurance")
                {
                    RunObject = page "Purchase Contract Insurance";
                    RunPageLink = "No." = field("No.");
                    Promoted = true;
                    Image = Insurance;
                    PromotedCategory = Category4;
                }
                action("Contract Payment Terms")
                {
                    RunObject = page "Purchase Contract Payment Term";
                    RunPageLink = "No." = field("No.");
                    Promoted = true;
                    Image = PaymentPeriod;
                    PromotedCategory = Category4;
                }
                action("Contract Milestone")
                {
                    RunObject = page "Purchase Contract Milestone";
                    RunPageLink = "No." = field("No.");
                    Promoted = true;
                    Image = PlanningWorksheet;
                    PromotedCategory = Category4;
                }
                action("Contract Representative")
                {
                    RunObject = page "Contract Representative";
                    RunPageLink = "No." = field("No.");
                    Promoted = true;
                    Image = Resource;
                    PromotedCategory = Category4;
                }
            }
            group(Action44)
            {
                Caption = 'Request Approval';
                action(SendApprovalRequest)
                {
                    Caption = 'Send A&pproval Request';
                    ToolTip = 'Request approval of the document.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Enabled = NOT OpenApprovalEntriesExist;
                    PromotedIsBig = true;
                    Image = SendApprovalRequest;
                    PromotedCategory = Category5;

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
                    ToolTip = 'Cancel the approval request.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Enabled = CanCancelApprovalForRecord;
                    Image = CancelApprovalRequest;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.OnCancelPurchaseApprovalRequest(Rec);
                    end;
                }
            }
            action(MakeOrder)
            {
                Caption = 'Make &Order';
                ToolTip = 'Convert the blank purchase order to a purchase order.';
                ApplicationArea = Suite;
                Promoted = true;
                PromotedIsBig = true;
                Image = MakeOrder;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                begin
                    IF ApprovalsMgmt.PrePostApprovalCheckPurch(Rec) THEN
                      CODEUNIT.RUN(CODEUNIT::"Blnkt Purch Ord. to Ord. (Y/N)",Rec);
                end;
            }
            action(Print)
            {
                Ellipsis = true;
                Caption = '&Print';
                ToolTip = 'Prepare to print the document. A report request window for the document opens where you can specify what to include on the print-out.';
                ApplicationArea = Suite;
                Promoted = true;
                Image = Print;
                PromotedCategory = Category6;

                trigger OnAction()
                begin
                    RESET;
                    SETRANGE("No.","No.");;
                    REPORT.RUN(70046,TRUE,TRUE,Rec);
                end;
            }
        }
    }

    var
        ApprovalsMgmtOpen: Codeunit "Approvals Mgmt.";
        CopyPurchDoc: Report "Copy Purchase Document";
        DocPrint: Codeunit "Document-Print";
        UserMgt: Codeunit "User Setup Management";
        ArchiveManagement: Codeunit ArchiveManagement;
        PurchCalcDiscByType: Codeunit "Purch - Calc Disc. By Type";
        ChangeExchangeRate: Page "Change Exchange Rate";
        DocNoVisible: Boolean;
        OpenApprovalEntriesExist: Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        ShowWorkflowStatus: Boolean;
        CanCancelApprovalForRecord: Boolean;

    local procedure ApproveCalcInvDisc()
    begin
        CurrPage.PurchLines.PAGE.ApproveCalcInvDisc;
    end;

    local procedure PurchaserCodeOnAfterValidate()
    begin
        CurrPage.PurchLines.PAGE.UpdateForm(TRUE);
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

    local procedure SetDocNoVisible()
    var
        DocumentNoVisibility: Codeunit DocumentNoVisibility;
        DocType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",Reminder,FinChMemo;
    begin
        DocNoVisible := DocumentNoVisibility.PurchaseDocumentNoIsVisible(DocType::"Blanket Order","No.");
    end;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(RECORDID);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);

        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(RECORDID);
    end;
}

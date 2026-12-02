page 75275 "Final Evaluation Report Card"
{
    SourceTable = "Bid Tabulation Header";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(Code; Code)
                {
                }
                field("Document Date"; "Document Date")
                {
                }
                field("Financial Evaluation ID"; "Financial Evaluation ID")
                {
                }
                field("IFS Code"; "IFS Code")
                {
                }
                field("Tender Name"; "Tender Name")
                {
                }
                field(Description; Description)
                {
                }
                field("Raised By"; "Raised By")
                {
                }
                field(Name; Name)
                {
                }
                field("Procurement Officer License No"; "Procurement Officer License No")
                {
                }
                field("General Procurement Remarks"; "General Procurement Remarks")
                {
                }
                field("Tender Committee Role"; "Tender Committee Role")
                {
                }
                field("Designation/Title"; "Designation/Title")
                {
                }
                field("Primary Region"; "Primary Region")
                {
                }
                field("Bid Opening Date"; "Bid Opening Date")
                {
                }
                field("Evaluation Completion Date"; "Evaluation Completion Date")
                {
                }
                field("Appointed Bid Opening Comm"; "Appointed Bid Opening Comm")
                {
                }
                field("Appointed Bid Evaluation Com"; "Appointed Bid Evaluation Com")
                {
                }
                group(Control47)
                {
                    Caption = 'Key Statistics';
                    field("No of submitted bids"; "No of submitted bids")
                    {
                    }
                    field("No of Opened Bids(Tech)"; "No of Opened Bids(Tech)")
                    {
                    }
                    field("No of Opened Bids(Finance)"; "No of Opened Bids(Finance)")
                    {
                    }
                    field("No of Responsive(Tech)"; "No of Responsive(Tech)")
                    {
                    }
                    field("No of non- Responsive(Tech)"; "No of non- Responsive(Tech)")
                    {
                    }
                    field("No of Responsive(Finance)"; "No of Responsive(Finance)")
                    {
                    }
                    field("No of non- Responsive(Finance)"; "No of non- Responsive(Finance)")
                    {
                    }
                }
                field("Approval Status"; "Approval Status")
                {
                }
                field("Document Status"; "Document Status")
                {
                }
            }
            part(Control20; "Final Evaluation Report Line")
            {
                SubPageLink = "Tabulation ID" = field(Code);
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action43)
            {
                Caption = 'IFP';
                Image = Order;
                action(Dimensions)
                {
                    AccessByPermission = tabledata Dimension = R;
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';
                    ApplicationArea = Dimensions;
                    Promoted = true;
                    Enabled = "code" <> '';
                    PromotedIsBig = true;
                    Image = Dimensions;
                    PromotedCategory = Category8;

                    trigger OnAction()
                    begin
                        //ShowDocDim;
                        //CurrPage.SAVERECORD;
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
                        ApprovalsMgmt.OpenApprovalEntriesPage(RECORDID);
                    end;
                }
                action(Action40)
                {
                    RunObject = page "Purch. Comment Sheet";
                    Caption = 'Co&mments';
                    ToolTip = 'View or add comments for the record.';
                    ApplicationArea = Comments;
                    RunPageLink = "No." = field(Code);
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
                        DMSManagement.UploadDocument(DMSDocuments."Document Type"::"Imprest Memo",Code,'Imprest Memo',RECORDID);
                    end;
                }
                action(Print)
                {
                    Promoted = true;
                    Image = PrintAttachment;
                    PromotedCategory = Report;

                    trigger OnAction()
                    begin
                        RESET;
                        SETRANGE(Code,Code);
                        REPORT.RUN(70043,TRUE,TRUE,Rec);
                    end;
                }
            }
        }
        area(Processing)
        {
            group(Action35)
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
                        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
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
                        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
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
                        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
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
                        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.GetApprovalComment(Rec);
                    end;
                }
            }
            group(Action30)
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
                        ReleasePurchDoc: Codeunit "Release Approval Document";
                    begin
                        //ReleasePurchDoc.ReleaseVendDebarment(Rec);
                        //Procurement.ReleaseSupplierRatingTemplate(Rec)
                    end;
                }
                action(Reopen)
                {
                    Caption = 'Re&open';
                    ToolTip = 'Reopen the document to change it after it has been approved. Approved documents have the Released status and must be opened before they can be changed';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Image = ReOpen;
                    PromotedCategory = Category5;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit "Release Approval Document";
                    begin
                        //ReleasePurchDoc.ReopenVendDebarment(Rec);
                        /*IF Released=FALSE THEN
                          ERROR('Document must be Released');
                        Released:=FALSE;
                        MODIFY;
                        MESSAGE('Supplier Rating Template %1 has been opened successfuly',Code);*/
                    end;
                }
            }
            group(Action27)
            {
                Caption = 'F&unctions';
                Visible = false;
                Image = Action;
                action("Opening Committee Members")
                {
                    RunObject = page "Bid Evaluation Committee";
                    RunPageLink = "Document No." = field(Code), Type = const("Bid Opening");
                    Promoted = true;
                    Image = TeamSales;
                    PromotedCategory = Category4;
                }
                action("Evaluation Committee Members")
                {
                    RunObject = page "Bid Evaluation Committee";
                    RunPageLink = "Document No." = field(Code), Type = const(Evaluation);
                    Promoted = true;
                    Image = TeamSales;
                    PromotedCategory = Category4;
                }
                action("Suggest E-bids")
                {
                    Ellipsis = true;
                    Caption = 'Suggest E-bids';
                    ToolTip = 'Copy document lines and header information from another purchase document to this document. You can copy a posted purchase invoice into a new purchase invoice to quickly create a similar document.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Image = Suggest;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin

                        Procurement.SuggestFinalEvalReport(Rec);
                    end;
                }
                action("Import Manual Bids")
                {
                    RunObject = xmlport "Import Manual Bids";
                    Promoted = true;
                    Image = Import;
                    PromotedCategory = Process;
                }
                action("Proceed To Proffesional Opinion")
                {
                    Ellipsis = true;
                    Caption = 'Proceed To Proffesional Opinion';
                    ToolTip = 'Copy document lines and header information from another purchase document to this document. You can copy a posted purchase invoice into a new purchase invoice to quickly create a similar document.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Image = PostDocument;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        TESTFIELD("Procurement Officer License No");
                        Procurement.PostFinalEvaluationReport(Rec);
                    end;
                }
            }
            group(Action57)
            {
                Caption = 'Request Approval';
                Visible = false;
                action(SendApprovalRequest)
                {
                    Caption = 'Send A&pproval Request';
                    ToolTip = 'Request approval of the document.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = SendApprovalRequest;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
                    begin
                        IF CustomApprovalsMgmt.CheckBidTabulationApprovalPossible(Rec) THEN
                          CustomApprovalsMgmt.OnSendBidTabulationForApproval(Rec);

                    end;
                }
                action(CancelApprovalRequest)
                {
                    Caption = 'Cancel Approval Re&quest';
                    ToolTip = 'Cancel the approval request.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Image = CancelApprovalRequest;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
                        WorkflowWebhookMgt: Codeunit "Workflow Webhook Management";
                    begin
                        CustomApprovalsMgmt.OnCancelBidTabulationApprovalRequest(Rec);
                        WorkflowWebhookMgt.FindAndCancel(RECORDID);
                    end;
                }
            }
        }
    }

    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
        OpenApprovalEntriesExistCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        CanCancelApprovalForRecord: Boolean;
        CanRequestApprovalForFlow: Boolean;
        CanCancelApprovalForFlow: Boolean;
        ShowWorkflowStatus: Boolean;
        Procurement: Codeunit "Procurement Processing";
        DMSDocuments: Record "DMS Documents";
        DMSManagement: Codeunit "DMS Management";

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Document Type":="Document Type"::"Evaluation Report";
    end;
}

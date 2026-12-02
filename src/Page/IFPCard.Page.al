page 75045 "IFP Card"
{
    SourceTable = "Request For Information";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(Code; Code)
                {
                    Caption = 'IFP Notice No.';
                    Editable = false;
                }
                field("Document Date"; "Document Date")
                {
                    Editable = false;
                }
                field(Description; Description)
                {
                    ToolTip = 'This is used for categorization of the prequalifications since the different supplier clusters may have different sets of unique requirements. NB: We separate Contractors because of the dedicated Contractors Portal used during Project execution';
                }
                field("Tender Summary"; "Tender Summary")
                {
                    MultiLine = true;
                }
                field("Primary Target Vendor Cluster"; "Primary Target Vendor Cluster")
                {
                }
                field("External Document No"; "External Document No")
                {
                    Caption = 'Tender Document Number';
                }
                field("Period Start Date"; "Period Start Date")
                {
                    Caption = 'Registration Period Existence Start Date';
                }
                field("Period End Date"; "Period End Date")
                {
                    Caption = 'Registration Period Existence End Date';
                    Visible = true;
                }
                field("Procurement Document Template"; "Procurement Document Template")
                {
                    Caption = 'Procurement Document Template';
                    Visible = false;
                }
                field(Region; Region)
                {
                    Visible = false;
                }
                field("RFI Scoring Template"; "RFI Scoring Template")
                {
                    Visible = false;
                }
                field(Published; Published)
                {
                    Editable = false;
                }
                field("No. of Submission"; "No. of Submission")
                {
                }
                field(Status; Status)
                {
                    Visible = true;
                    Editable = true;
                }
                field("Created by"; "Created by")
                {
                    Editable = false;
                }
                field("Created Date/Time"; "Created Date/Time")
                {
                    Editable = false;
                }
                field("Date/Time Published"; "Date/Time Published")
                {
                    Editable = false;
                }
            }
            part(Control47; "RFI Prequalification Category")
            {
                SubPageLink = "Document No" = field(Code);
            }
            group(Control12)
            {
                Caption = 'Submission Details';
                group(Control13)
                {
                    Caption = 'Critical Submission Date';
                    field("Submission Start Date"; "Submission Start Date")
                    {
                    }
                    field("Submission Start Time"; "Submission Start Time")
                    {
                    }
                    field("Submission End Date"; "Submission End Date")
                    {
                    }
                    field("Submission End Time"; "Submission End Time")
                    {
                    }
                }
                group(Control18)
                {
                    Caption = 'Submission Address Details';
                    field(Name; Name)
                    {
                        Caption = 'Procuring Entity Name';
                    }
                    field(Address; Address)
                    {
                    }
                    field("Address 2"; "Address 2")
                    {
                    }
                    field("Post Code"; "Post Code")
                    {
                    }
                    field(City; City)
                    {
                    }
                    field("Country/Region Code"; "Country/Region Code")
                    {
                    }
                    field("Phone No."; "Phone No.")
                    {
                    }
                    field("E-Mail"; "E-Mail")
                    {
                    }
                    field("Tender Box Location Code"; "Tender Box Location Code")
                    {
                    }
                }
            }
            group(Control30)
            {
                Caption = 'Prequalification Charges';
                Visible = false;
                Enabled = false;
                field("Prequalification Charge Code"; "Prequalification Charge Code")
                {
                }
                field("Charge Amount (LCY)"; "Charge Amount (LCY)")
                {
                }
                field("Charge Bank Code"; "Charge Bank Code")
                {
                }
                field("Bank Name"; "Bank Name")
                {
                }
                field("Account Holder Name"; "Account Holder Name")
                {
                }
                field("Charge Bank Branch"; "Charge Bank Branch")
                {
                    Visible = false;
                    Enabled = false;
                    Editable = false;
                }
                field("Charge Bank A/C No"; "Charge Bank A/C No")
                {
                }
            }
            part(Control50; "RFI Required Document")
            {
                SubPageLink = "Document No" = field(Code);
            }
        }
        area(FactBoxes)
        {
            part("Attached Documents"; "Doc. Attachment List Factbox")
            {
                SubPageLink = "Table ID" = const(70084), "No." = field(Code);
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
            systempart(Control83; Links)
            {
                ApplicationArea = RecordLinks;
                Visible = false;
            }
            systempart(Control82; Notes)
            {
                ApplicationArea = Notes;
            }
            systempart(Control42; Outlook)
            {
            }
            systempart(Control43; Notes)
            {
            }
            systempart(Control44; MyNotes)
            {
            }
            systempart(Control45; Links)
            {
            }
            // TODO: chart part not supported in AL: Q5402-01
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action81)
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
                    Enabled = "Code" <> '';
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
                    begin
                        ApprovalsMgmt.OpenApprovalEntriesPage(RECORDID);
                    end;
                }
                action(Action78)
                {
                    Caption = 'Co&mments';
                    ToolTip = 'View or add comments for the record.';
                    ApplicationArea = Comments;
                    Promoted = true;
                    Image = ViewComments;
                    PromotedCategory = Category8;

                    trigger OnAction()
                    var
                        LinkedRec: Record "Purch. Comment Line";
                    begin
                        LinkedRec.SetRange("Document Type", Rec."Document Type");
                        LinkedRec.SetRange("No.", Format(Rec."No. of Submission"));
                        LinkedRec.SetRange("Document Line No.", 0);
                        Page.Run(Page::"Purch. Comment Sheet", LinkedRec);
                    end;
                }
                action(DocAttach2)
                {
                    Caption = 'Attach Addendum Documents';
                    ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';
                    Promoted = true;
                    Visible = true;
                    PromotedIsBig = true;
                    Image = Attach;
                    PromotedCategory = New;

                    trigger OnAction()
                    var
                        DocumentAttachmentDetails: Page "Document Attachment Details";
                        RecRef: RecordRef;
                    begin

                        DMSManagement.UploadFilesPrequalificationDocs(Code,'IFP',RECORDID);
                    end;
                }
                action(DocAttach1)
                {
                    Caption = 'Attach Tender Documents';
                    ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';
                    Promoted = true;
                    Visible = true;
                    PromotedIsBig = true;
                    Image = Attach;
                    PromotedCategory = New;

                    trigger OnAction()
                    var
                        DocumentAttachmentDetails: Page "Document Attachment Details";
                        RecRef: RecordRef;
                    begin

                        DMSManagement.UploadFilesPrequalificationDocs(Code,'IFP',RECORDID);
                    end;
                }
            }
        }
        area(Processing)
        {
            group(Action75)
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
            group(Action70)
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
                    Enabled = Status = Status::open;
                    PromotedIsBig = true;
                    Image = ReleaseDoc;
                    PromotedCategory = Category5;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit "Release Approval Document";
                    begin
                        ReleasePurchDoc.ReleaseIFP(Rec);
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
                        ReleasePurchDoc: Codeunit "Release Approval Document";
                    begin
                        ReleasePurchDoc.ReopenIFP(Rec);
                    end;
                }
            }
            group(Action67)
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
                    Enabled = "code" <> '';
                    Image = CopyDocument;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        /*CopyPurchDoc.SetPurchHeader(Rec);
                        CopyPurchDoc.RUNMODAL;
                        CLEAR(CopyPurchDoc);
                        IF GET("Document Type","No.") THEN;*/
                    end;
                }
                action("Suggest Procurement Categories")
                {
                    Ellipsis = true;
                    Caption = 'Suggest Procurement Categories';
                    ToolTip = 'Copy document lines and header information from another purchase document to this document. You can copy a posted purchase invoice into a new purchase invoice to quickly create a similar document.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Enabled = "Code" <> '';
                    Image = SuggestCapacity;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        /*CopyPurchDoc.SetPurchHeader(Rec);
                        CopyPurchDoc.RUNMODAL;
                        CLEAR(CopyPurchDoc);
                        IF GET("Document Type","No.") THEN;*/
                        Procurement.SuggestProcurementCategories(Rec);
                    end;
                }
                action("Suggest Required Documents")
                {
                    Ellipsis = true;
                    Caption = 'Suggest Required Documents';
                    ToolTip = 'Copy document lines and header information from another purchase document to this document. You can copy a posted purchase invoice into a new purchase invoice to quickly create a similar document.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Enabled = "Code" <> '';
                    Image = CopyDocument;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        /*CopyPurchDoc.SetPurchHeader(Rec);
                        CopyPurchDoc.RUNMODAL;
                        CLEAR(CopyPurchDoc);
                        IF GET("Document Type","No.") THEN;*/
                        Procurement.SuggestRequiredDoc(Rec);
                    end;
                }
                action(Publish)
                {
                    Promoted = true;
                    Visible = true;
                    Enabled = true;
                    Image = PrintCover;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    begin
                        Procurement.PublishIFP(Rec);
                    end;
                }
                action("Activate Evaluations")
                {
                    Promoted = true;
                    Visible = status = status::Released;
                    Enabled = Published = TRUE;
                    Image = ActivateDiscounts;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    begin
                        Procurement.ActivateEvaluationsIFP(Rec);
                    end;
                }
                action("Close IFP")
                {
                    Caption = 'Close IFP';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Visible = status = status::Released;
                    Enabled = "code" <> '';
                    Image = Close;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    begin
                        Procurement.CloseIFP(Rec);
                    end;
                }
                action("Cancel IFP")
                {
                    ApplicationArea = Suite;
                    Promoted = true;
                    Visible = status = status::Released;
                    Image = CancelAllLines;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    begin
                        Procurement.CancelIFP(Rec);
                    end;
                }
                action("IFP Response")
                {
                    RunObject = page "RFI Response List";
                    Caption = 'IFP Response';
                    RunPageLink = "RFI Document No." = field(Code);
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = ReturnRelated;
                    PromotedCategory = Category4;
                }
                action("IFP Evaluations")
                {
                }
                action("Filed Documents")
                {
                    RunObject = page "RFI Response Filed Document";
                    RunPageLink = "Document No" = field(Code);
                    Promoted = true;
                    Image = Filed;
                    PromotedCategory = Category4;
                }
            }
            group(Action56)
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
                        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
                    begin
                        IF CustomApprovalsMgmt.CheckIFPApprovalPossible(Rec) THEN
                          CustomApprovalsMgmt.OnSendIFPForApproval(Rec);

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
                        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
                        WorkflowWebhookMgt: Codeunit "Workflow Webhook Management";
                    begin
                        CustomApprovalsMgmt.OnCancelIFPApprovalRequest(Rec);
                        WorkflowWebhookMgt.FindAndCancel(RECORDID);
                    end;
                }
                action("Activity Schedules")
                {
                    RunObject = page "RFI Bid Schedule";
                    RunPageLink = "Document No" = field(Code);
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = ElectronicRegister;
                    PromotedCategory = Category8;
                }
                action("RFI Responsibility Centers")
                {
                    RunObject = page "RFI Responsibility Center";
                    RunPageLink = "Document No" = field(Code);
                    Promoted = true;
                    Image = Segment;
                    PromotedCategory = Category8;
                }
                action("Preference & Reservation")
                {
                    RunObject = page "RFI Restricted Vendor Category";
                    RunPageLink = "Document No" = field(Code);
                    Promoted = true;
                    Image = Reserve;
                    PromotedCategory = Category8;
                }
            }
        }
    }

    var
        OpenApprovalEntriesExistCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        CanCancelApprovalForRecord: Boolean;
        CanRequestApprovalForFlow: Boolean;
        CanCancelApprovalForFlow: Boolean;
        Procurement: Codeunit "Procurement Processing";
        ShowWorkflowStatus: Boolean;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
        DMSManagement: Codeunit "DMS Management";

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
        WorkflowWebhookMgt: Codeunit "Workflow Webhook Management";
    begin



        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(RECORDID);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(RECORDID);

        WorkflowWebhookMgt.GetCanRequestAndCanCancel(RECORDID,CanRequestApprovalForFlow,CanCancelApprovalForFlow);
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        //"Document Type":="Document Type"::"Invitation For Prequalification";
        //"Document Type":="Document Type"::"Invitation For Registration";
        "Document Date":=TODAY;
    end;

    trigger OnAfterGetCurrRecord()
    begin
        SetControlAppearance;
        CurrPage.IncomingDocAttachFactBox.PAGE.LoadDataFromRecord(Rec);
        CurrPage.ApprovalFactBox.PAGE.UpdateApprovalEntriesFromSourceRecord(RECORDID);
        ShowWorkflowStatus := CurrPage.WorkflowStatus.PAGE.SetFilterOnWorkflowRecord(RECORDID);
    end;
}

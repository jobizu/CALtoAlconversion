page 75078 "Invitation To Tender"
{
    Editable = true;
    SourceTable = "Standard Purchase Code";
    PageType = Document;
    PromotedActionCategories = 'New,Process,Report,Approve,Release,Posting,Prepare,Order,Request Approval,Print/Send,Navigate';

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(Code; Code)
                {
                    Importance = Promoted;
                }
                field("Invitation Notice Type"; "Invitation Notice Type")
                {
                    Importance = Promoted;
                }
                field("Document Date"; "Document Date")
                {
                    Importance = Promoted;
                }
                field("Tender Name"; "Tender Name")
                {
                }
                field("Tender Summary"; "Tender Summary")
                {
                }
                field("External Document No"; "External Document No")
                {
                    Importance = Promoted;
                }
                field("Stage 1 EOI Invitation"; "Stage 1 EOI Invitation")
                {
                    Importance = Promoted;
                    Visible = false;
                }
                field("PRN No."; "PRN No.")
                {
                    Importance = Promoted;
                    Visible = false;
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                    Editable = false;
                }
                field("Location Code"; "Location Code")
                {
                }
                field(Description; Description)
                {
                    Visible = false;
                }
                field("Procurement Type"; "Procurement Type")
                {
                    Editable = false;
                }
                field("Requisition Product Group"; "Requisition Product Group")
                {
                    Editable = false;
                }
                field("Procurement Category ID"; "Procurement Category ID")
                {
                    Editable = false;
                }
                field("Lot No."; "Lot No.")
                {
                    Visible = false;
                }
                field("Target Bidder Group"; "Target Bidder Group")
                {
                    Editable = false;
                }
                field("Solicitation Type"; "Solicitation Type")
                {
                    Editable = false;
                }
                field("Bid Selection Method"; "Bid Selection Method")
                {
                }
                field("Requisition Template ID"; "Requisition Template ID")
                {
                    Visible = false;
                }
                field("Bid Scoring Template"; "Bid Scoring Template")
                {
                    Caption = 'Evaluation Criteria';
                }
                field("Bid Opening Committe"; "Bid Opening Committe")
                {
                    Visible = false;
                }
                field("Bid Evaluation Committe"; "Bid Evaluation Committe")
                {
                    Visible = false;
                }
                field("Procurement Method"; "Procurement Method")
                {
                }
                field("Enforce Mandatory Pre-bid Visi"; "Enforce Mandatory Pre-bid Visi")
                {
                }
                field("Mandatory Pre-bid Visit Date"; "Mandatory Pre-bid Visit Date")
                {
                }
                field("Prebid Meeting Address"; "Prebid Meeting Address")
                {
                }
                field("Prebid Meeting Register ID"; "Prebid Meeting Register ID")
                {
                    Visible = false;
                }
                field("Bid Envelop Type"; "Bid Envelop Type")
                {
                }
                field("Sealed Bids"; "Sealed Bids")
                {
                }
                field("Tender Validity Duration"; "Tender Validity Duration")
                {
                }
                field("Tender Validity Expiry Date"; "Tender Validity Expiry Date")
                {
                }
                field("Purchaser Code"; "Purchaser Code")
                {
                    Caption = 'Procurement Officer';
                }
                field("Language Code"; "Language Code")
                {
                }
                field("Mandatory Special Group Reserv"; "Mandatory Special Group Reserv")
                {
                }
                field("Bid/Tender Security Required"; "Bid/Tender Security Required")
                {
                    Importance = Additional;
                }
                field("Bid Security %"; "Bid Security %")
                {
                    Importance = Additional;
                }
                field("Bid Security Amount (LCY)"; "Bid Security Amount (LCY)")
                {
                    Importance = Additional;
                    Visible = false;
                }
                field("Bid Security Validity Duration"; "Bid Security Validity Duration")
                {
                    Importance = Additional;
                }
                field("Bid Security Expiry Date"; "Bid Security Expiry Date")
                {
                    Importance = Additional;
                }
                field("Insurance Cover Required"; "Insurance Cover Required")
                {
                    Importance = Additional;
                }
                field("Performance Security Required"; "Performance Security Required")
                {
                    Importance = Additional;
                }
                field("Performance Security %"; "Performance Security %")
                {
                    Importance = Additional;
                }
                field("Advance Payment Security Req"; "Advance Payment Security Req")
                {
                    Importance = Additional;
                }
                field("Advance Payment Security %"; "Advance Payment Security %")
                {
                    Importance = Additional;
                }
                field("Advance Amount Limit %"; "Advance Amount Limit %")
                {
                    Importance = Additional;
                }
                field("Appointer of Bid Arbitrator"; "Appointer of Bid Arbitrator")
                {
                    Importance = Additional;
                }
                field(Status; Status)
                {
                    Importance = Additional;
                }
                field("Bid Submission Method"; "Bid Submission Method")
                {
                    Importance = Additional;
                }
                field("Cancel Reason Code"; "Cancel Reason Code")
                {
                    Importance = Additional;
                }
                field("Cancellation Date"; "Cancellation Date")
                {
                }
                field("Cancellation Secret Code"; "Cancellation Secret Code")
                {
                }
                field("No. of Submission"; "No. of Submission")
                {
                    Importance = Additional;
                    Visible = false;
                }
                field("Created Date/Time"; "Created Date/Time")
                {
                    Importance = Additional;
                }
                field("Created by"; "Created by")
                {
                    Importance = Additional;
                }
            }
            group("Submission Details")
            {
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
                field("Bid Opening Date"; "Bid Opening Date")
                {
                }
                field("Bid Opening Time"; "Bid Opening Time")
                {
                }
                field("Bid Opening Venue"; "Bid Opening Venue")
                {
                }
                field("Procuring Entity Name/Contact"; "Procuring Entity Name/Contact")
                {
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
                field("Primary Tender Submission"; "Primary Tender Submission")
                {
                }
                field("Primary Engineer Contact"; "Primary Engineer Contact")
                {
                }
            }
            group("Bid Processing Fee")
            {
                field("Bid Charge Code"; "Bid Charge Code")
                {
                }
                field("Bid Charge (LCY)"; "Bid Charge (LCY)")
                {
                }
                field("Bid Charge Bank Code"; "Bid Charge Bank Code")
                {
                }
                field("Bank Name"; "Bank Name")
                {
                }
                field("Bank Account Name"; "Bank Account Name")
                {
                }
                field("Bid Charge Bank Branch"; "Bid Charge Bank Branch")
                {
                }
                field("Bid Charge Bank A/C No"; "Bid Charge Bank A/C No")
                {
                }
            }
            group("Budget Control Checks")
            {
                field("Requesting Region"; "Requesting Region")
                {
                }
                field("Requesting Directorate"; "Requesting Directorate")
                {
                }
                field("Requesting Department"; "Requesting Department")
                {
                }
                field("Procurement Plan ID"; "Procurement Plan ID")
                {
                }
                field("Procurement Plan Entry No"; "Procurement Plan Entry No")
                {
                }
                field(Job; Job)
                {
                    Caption = 'PP Job No.';
                }
                field("Job Task No."; "Job Task No.")
                {
                    Caption = 'PP Job Task No.';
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
                field("PP Preference/Reservation Code"; "PP Preference/Reservation Code")
                {
                }
                field("Financial Year Code"; "Financial Year Code")
                {
                }
            }
            group("Project Details")
            {
                field("Project ID"; "Project ID")
                {
                }
                field("Works Category"; "Works Category")
                {
                }
                field("Road Code"; "Road Code")
                {
                }
                field("Road Link Name"; "Road Link Name")
                {
                }
                field("Constituency ID"; "Constituency ID")
                {
                }
                field("Publish Engineers Estimate"; "Publish Engineers Estimate")
                {
                }
                field("Engineer Estimate (LCY)"; "Engineer Estimate (LCY)")
                {
                }
                field("Max Works Kickoff Duration"; "Max Works Kickoff Duration")
                {
                }
                field("Max Works Charter Duration"; "Max Works Charter Duration")
                {
                }
                field("Max Works Completion Duration"; "Max Works Completion Duration")
                {
                }
                field("Payment Terms Code"; "Payment Terms Code")
                {
                }
                field("Defects Liability Period"; "Defects Liability Period")
                {
                }
                field("Daily Liquidated Dam Unit Cost"; "Daily Liquidated Dam Unit Cost")
                {
                }
                field("Liquidated Damages Limit %"; "Liquidated Damages Limit %")
                {
                }
                field("Payment Retention %"; "Payment Retention %")
                {
                }
                field("Retention Amount Limit %"; "Retention Amount Limit %")
                {
                }
                field("Min Interim Certificate Amount"; "Min Interim Certificate Amount")
                {
                }
            }
        }
        area(FactBoxes)
        {
            part(Control116; "Approval FactBox")
            {
                SubPageLink = "Table ID" = filter(173), "Document No." = field(Code);
                Visible = true;
            }
            part(WorkflowStatus; "Workflow Status FactBox")
            {
                Visible = ShowWorkflowStatus;
                Enabled = false;
                Editable = false;
                ShowFilter = false;
            }
            systempart(Control113; Links)
            {
                Visible = false;
            }
            systempart(Control112; Notes)
            {
                Visible = true;
            }
            systempart(Control108; Outlook)
            {
            }
            systempart(Control109; Notes)
            {
            }
            systempart(Control110; MyNotes)
            {
            }
            systempart(Control111; Links)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action146)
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
                action(Action143)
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
                action(Print)
                {
                    Promoted = true;
                    Image = Print;
                    PromotedCategory = Report;
                }
            }
        }
        area(Processing)
        {
            group(Action140)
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
            group(Action135)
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
                        ReleasePurchDoc.ReleaseITT(Rec);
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
                        ReleasePurchDoc.ReopenITT(Rec);
                    end;
                }
            }
            group(Action132)
            {
                Caption = 'F&unctions';
                Image = Action;
                action(CopyDocument)
                {
                    Ellipsis = true;
                    Caption = 'Copy PRN Details';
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
                        PRN.RESET;
                        PRN.SETRANGE("No.","PRN No.");
                        IF PRN.FINDSET THEN
                        Procurement.CopyPRNDetails(PRN,Rec);
                    end;
                }
                action("Purchase Lines")
                {
                    RunObject = page "IFS Purchase Lines";
                    Ellipsis = true;
                    Caption = 'Purchase Lines';
                    ApplicationArea = Suite;
                    RunPageLink = "Standard Purchase Code" = field(Code);
                    Promoted = true;
                    Enabled = "Code" <> '';
                    Image = PutawayLines;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        /*CopyPurchDoc.SetPurchHeader(Rec);
                        CopyPurchDoc.RUNMODAL;
                        CLEAR(CopyPurchDoc);
                        IF GET("Document Type","No.") THEN;*/
                        //Procurement.SuggestProcurementCategories(Rec);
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
                    Image = Suggest;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        /*CopyPurchDoc.SetPurchHeader(Rec);
                        CopyPurchDoc.RUNMODAL;
                        CLEAR(CopyPurchDoc);
                        IF GET("Document Type","No.") THEN;*/
                        Procurement.SuggestRequiredDocITT(Rec);
                    end;
                }
                action("Suggest Tender Documents")
                {
                    Ellipsis = true;
                    Caption = 'Suggest Tender Documents';
                    ToolTip = 'Copy document lines and header information from another purchase document to this document. You can copy a posted purchase invoice into a new purchase invoice to quickly create a similar document.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Enabled = "Code" <> '';
                    Image = Suggest;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        /*CopyPurchDoc.SetPurchHeader(Rec);
                        CopyPurchDoc.RUNMODAL;
                        CLEAR(CopyPurchDoc);
                        IF GET("Document Type","No.") THEN;*/
                        Procurement.SuggestTenderSourceDoc(Rec);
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
                action("Publish Invitations")
                {
                    Promoted = true;
                    Visible = status = status::Released;
                    Enabled = Published = FALSE;
                    Image = PrintCover;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    begin
                        Procurement.PublishITT(Rec);
                    end;
                }
                action("Intention To Bid")
                {
                    RunObject = page "IFS Intention To Bid";
                    RunPageLink = Code = field(Code);
                    Promoted = true;
                    Image = Interaction;
                    PromotedCategory = Category4;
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
                        //Procurement.ActivateEvaluationsIFP(Rec);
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
                        //Procurement.CloseIFP(Rec);
                    end;
                }
                action("Cancel Invitation")
                {
                    ApplicationArea = Suite;
                    Promoted = true;
                    Visible = status = status::Released;
                    Image = CancelAllLines;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    begin
                        Procurement.CancelIFSInvitation(Rec);
                    end;
                }
                action("IFP Response")
                {
                    RunObject = page "RFI Response List";
                    Caption = 'IFP Response';
                    RunPageLink = "RFI Document No." = field(Code);
                    Promoted = true;
                    Visible = false;
                    PromotedIsBig = true;
                    Image = ReturnRelated;
                    PromotedCategory = Category4;
                }
                action("IFP Evaluations")
                {
                    Visible = false;
                }
                action("Required Documents")
                {
                    RunObject = page "IFS Required Document";
                    RunPageLink = "Document No" = field(Code);
                    Promoted = true;
                    Image = Filed;
                    PromotedCategory = Category4;
                }
                action("Create Addendum Notice")
                {
                    Ellipsis = true;
                    Caption = 'Create Addendum Notice';
                    ToolTip = 'Copy document lines and header information from another purchase document to this document. You can copy a posted purchase invoice into a new purchase invoice to quickly create a similar document.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Enabled = "code" <> '';
                    Image = CreateForm;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        Procurement.CreateAddendumNoticeITT(Rec);
                    end;
                }
                action(Send)
                {
                    Promoted = true;
                    Image = SendMail;
                    PromotedCategory = Category4;
                }
                action("Tender Securities")
                {
                    RunObject = page "IFS Securities";
                    RunPageLink = "IFS Code" = field(Code);
                    Promoted = true;
                    Image = SocialSecurity;
                    PromotedCategory = Category4;
                }
                action("Tender Document Sources")
                {
                    RunObject = page "IFS Tender Document Source";
                    RunPageLink = "Document No." = field(Code);
                    Promoted = true;
                    Image = SourceDocLine;
                    PromotedCategory = Category4;
                }
            }
            group(Action121)
            {
                Caption = 'Request Approval';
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
                        IF CustomApprovalsMgmt.CheckIFSApprovalPossible(Rec) THEN
                          CustomApprovalsMgmt.OnSendIFSForApproval(Rec);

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
                        CustomApprovalsMgmt.OnCancelIFSApprovalRequest(Rec);
                        WorkflowWebhookMgt.FindAndCancel(RECORDID);
                    end;
                }
                action("Activity Schedules")
                {
                    RunObject = page "IFS Purchase Activity Schedule";
                    RunPageLink = "Document No" = field(Code);
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = ElectronicRegister;
                    PromotedCategory = Category8;
                }
                action("Preference and Reservations")
                {
                    RunObject = page "IFS Restricted Vendor Category";
                    RunPageLink = "Document No" = field(Code);
                    Promoted = true;
                    Image = Reserve;
                    PromotedCategory = Category4;
                }
                action("Addendum Notices")
                {
                    RunObject = page "Tender Addendum Notice";
                    RunPageLink = "Invitation Notice No." = field(Code);
                    Promoted = true;
                    Image = Change;
                    PromotedCategory = Category4;
                }
                action("Appointed Committees")
                {
                    RunObject = page "IFS Tender Committee";
                    RunPageLink = "IFS Code" = field(Code);
                    Promoted = true;
                    Image = Agreement;
                    PromotedCategory = Category4;
                }
                action("Personnel Specifications")
                {
                    RunObject = page "IFS Key Staff";
                    RunPageLink = "IFS Code" = field(Code);
                    Promoted = true;
                    Image = PlanningWorksheet;
                    PromotedCategory = Category4;
                }
                action("Equipment Specifications")
                {
                    RunObject = page "IFS Required Equipment";
                    RunPageLink = "Document No" = field(Code);
                    Promoted = true;
                    Image = LiFo;
                    PromotedCategory = Category4;
                }
                action("Major Deliverables")
                {
                    RunObject = page "IFS Major Work_Deliverable";
                    RunPageLink = "Document No" = field(Code);
                    Promoted = true;
                    Image = Delivery;
                    PromotedCategory = Category4;
                }
                action("Related Invitation Notices")
                {
                    RunObject = page "Draft Invitation For Supply";
                    RunPageLink = "Parent Invitation No" = field(Code);
                    Promoted = true;
                    Image = WorkCenter;
                    PromotedCategory = Category4;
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
        PRN: Record "Purchase Header";
        DMSDocuments: Record "DMS Documents";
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
}

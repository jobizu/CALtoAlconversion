page 75246 "Tender Addendum Notice Card"
{
    SourceTable = "Tender Addendum Notice";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Addendum Notice No."; "Addendum Notice No.")
                {
                }
                field("Invitation Notice No."; "Invitation Notice No.")
                {
                }
                field(Description; Description)
                {
                }
                field("Addendum Instructions"; "Addendum Instructions")
                {
                }
                field("Document Date"; "Document Date")
                {
                    Editable = false;
                }
                field("Primary Addendum Type ID"; "Primary Addendum Type ID")
                {
                }
                field("Addendum Type Description"; "Addendum Type Description")
                {
                }
                field("Tender No"; "Tender No")
                {
                }
                field("Tender Description"; "Tender Description")
                {
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                    Editable = false;
                }
                field("Original Submission Start Date"; "Original Submission Start Date")
                {
                    Editable = false;
                }
                field("New Submission Start Date"; "New Submission Start Date")
                {
                }
                field("Original Submission Start Time"; "Original Submission Start Time")
                {
                    Editable = false;
                }
                field("New Submission Start Time"; "New Submission Start Time")
                {
                }
                field("Original Submission End Date"; "Original Submission End Date")
                {
                    Editable = false;
                }
                field("New Submission End Date"; "New Submission End Date")
                {
                }
                field("Original Submission End Time"; "Original Submission End Time")
                {
                    Editable = false;
                }
                field("New Submission End Time"; "New Submission End Time")
                {
                }
                field("Original Bid Opening Date"; "Original Bid Opening Date")
                {
                    Editable = false;
                }
                field("New Bid Opening Date"; "New Bid Opening Date")
                {
                }
                field("Original Bid Opening Time"; "Original Bid Opening Time")
                {
                    Editable = false;
                }
                field("New Bid Opening Time"; "New Bid Opening Time")
                {
                }
                field("Original Prebid Meeting Date"; "Original Prebid Meeting Date")
                {
                    Editable = false;
                }
                field("New Prebid Meeting Date"; "New Prebid Meeting Date")
                {
                }
                field("Document Status"; "Document Status")
                {
                    Editable = false;
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field(Posted; Posted)
                {
                    Visible = false;
                }
                field("Created by"; "Created by")
                {
                }
                field("Created Date/Time"; "Created Date/Time")
                {
                }
            }
            part(Control37; "Tender Addendum Amendment")
            {
                SubPageLink = "Addendum Notice No." = field("Addendum Notice No.");
                Caption = 'Addendum Amendment';
            }
        }
        area(FactBoxes)
        {
            systempart(Control33; Outlook)
            {
            }
            systempart(Control34; Notes)
            {
            }
            systempart(Control35; MyNotes)
            {
            }
            systempart(Control36; Links)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action59)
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
                    Enabled = "Addendum Notice No." <> '';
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
                action(Action56)
                {
                    RunObject = page "Purch. Comment Sheet";
                    Caption = 'Co&mments';
                    ToolTip = 'View or add comments for the record.';
                    ApplicationArea = Comments;
                    RunPageLink = "No." = field("Addendum Notice No.");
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
                action("Appointment Letter")
                {
                    Promoted = true;
                    Image = Print;
                    PromotedCategory = Report;
                }
            }
        }
        area(Processing)
        {
            group(Action52)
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
            group(Action47)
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
                        ReleasePurchDoc.ReleaseTenderAddendum(Rec);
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
                        ReleasePurchDoc.ReopenTenderAddendum(Rec);
                    end;
                }
            }
            group(Action44)
            {
                Caption = 'F&unctions';
                Image = Action;
                action(Bidders)
                {
                    RunObject = page "Tender Addendum Bidder";
                    Caption = 'Bidders';
                    RunPageLink = "Addendum Notice No." = field("Addendum Notice No.");
                    Promoted = true;
                    Image = Notes;
                    PromotedCategory = Process;
                }
                action("Suggest Intention-To-Bid Vendors")
                {
                    Promoted = true;
                    Image = Suggest;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        Procurement.suggestIntentionToBidVends(Rec);
                    end;
                }
                action("Send Addendum e-Notice")
                {
                    Promoted = true;
                    Image = Email;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        Procurement.SendAddendumNotice(Rec);
                    end;
                }
                action(Post)
                {
                    Promoted = true;
                    Image = PostedServiceOrder;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        "Document Status":="Document Status"::Published;
                         Posted:=TRUE;
                        MODIFY(TRUE);
                          MESSAGE('Tender Addedndum no: %1 has been issued successfuly',"Addendum Notice No.");
                    end;
                }
            }
            group(Action40)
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
                        /*IF CustomApprovalsMgmt.CheckIFPApprovalPossible(Rec) THEN
                          CustomApprovalsMgmt.OnSendIFPForApproval(Rec);*/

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
                        /*CustomApprovalsMgmt.OnCancelIFPApprovalRequest(Rec);*/
                        WorkflowWebhookMgt.FindAndCancel(RECORDID);
                    end;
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
        IFS: Record "Standard Purchase Code";
}

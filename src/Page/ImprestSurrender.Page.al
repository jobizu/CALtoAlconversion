page 57026 "Imprest Surrender"
{
    DeleteAllowed = false;
    SourceTable = Payments;
    SourceTableView = where("Payment Type" = const(Surrender), Status = filter(Open | "Pending Approval"));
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
                field(Date; Date)
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Imprest Deadline"; "Imprest Deadline")
                {
                }
                field("Imprest Memo No"; "Imprest Memo No")
                {
                }
                field("Imprest Memo Surrender No"; "Imprest Memo Surrender No")
                {
                    Visible = false;
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Account Type"; "Account Type")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Account No."; "Account No.")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Account Name"; "Account Name")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field(Payee; Payee)
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Created By"; "Created By")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field(Project; Project)
                {
                    Visible = false;
                }
                field("Project Description"; "Project Description")
                {
                    Visible = false;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    Editable = false;
                }
                field("Department Name"; "Department Name")
                {
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    Editable = false;
                }
                field("Department Code"; "Department Code")
                {
                    Editable = false;
                }
                field("Directorate Code"; "Directorate Code")
                {
                    Editable = false;
                }
                field(Division; Division)
                {
                    Editable = false;
                }
                field(Job; Job)
                {
                    NotBlank = true;
                    Editable = false;
                }
                field("Job Task No."; "Job Task No.")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Job Task No"; "Job Task No")
                {
                    NotBlank = true;
                    Editable = true;
                }
                field("Imprest Issue Doc. No"; "Imprest Issue Doc. No")
                {
                }
                field("Unit  Name"; "Unit  Name")
                {
                }
                field("Imprest Amount"; "Imprest Amount")
                {
                }
                field("Reference No."; "Reference No.")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Actual Amount Spent"; "Actual Amount Spent")
                {
                    Editable = false;
                }
                field("Cash Receipt Amount"; "Cash Receipt Amount")
                {
                    Editable = false;
                }
                field("Remaining Amount"; "Remaining Amount")
                {
                    Editable = false;
                }
                field("Archive Document"; "Archive Document")
                {
                    Editable = false;
                }
            }
            part(Control1000000017; "Imprest Surrender Lines")
            {
                SubPageLink = No = field("No.");
                Editable = NOT OpenApprovalEntriesExist;
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000015; Notes)
            {
            }
            systempart(Control1000000016; Links)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1000000042)
            {
                Caption = 'Payment Voucher';
                Image = Order;
                action(Action1000000041)
                {
                    RunObject = page "Comment Sheet";
                    Caption = 'Co&mments';
                    RunPageLink = "Table Name" = const(56000), "No." = field("No.");
                    Image = ViewComments;
                }
                action(Dimensions)
                {
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    Image = Dimensions;

                    trigger OnAction()
                    begin
                        ShowDocDim;
                        CurrPage.SAVERECORD;
                    end;
                }
                action(Action1000000019)
                {
                    Caption = 'Approvals';
                    Promoted = true;
                    PromotedIsBig = false;
                    Image = Approvals;
                    PromotedCategory = New;

                    trigger OnAction()
                    var
                        ApprovalEntries: Page "Approval Entries";
                    begin

                        /*ApprovalEntries.SetRecordFilters(DATABASE::Payments,BC14Compatibility.ApprovalDocumentType("Document Type"),"No.");
                        ApprovalEntries.RUN;*/
                        ApprovalsMgmt.OpenApprovalEntriesPage(RECORDID);
                    end;
                }
            }
        }
        area(Processing)
        {
            group(Action1000000040)
            {
                Caption = 'F&unctions';
                Image = Action;
                action(SendApprovalRequest)
                {
                    Caption = 'Send A&pproval Request';
                    Promoted = true;
                    Enabled = NOT OpenApprovalEntriesExist;
                    Image = SendApprovalRequest;
                    PromotedCategory = New;

                    trigger OnAction()
                    begin
                        //TESTFIELD(Project);
                        //TESTFIELD("Imprest Issue Doc. No");
                        TESTFIELD("Job Task No");
                        TESTFIELD("Imprest Memo No");
                        IF "Remaining Amount"<>0 THEN
                          ERROR('You must Surrender Fully!');
                        TESTFIELD("Shortcut Dimension 1 Code");
                        TESTFIELD("Shortcut Dimension 2 Code");
                        TESTFIELD("Shortcut Dimension 3 Code");


                        /*ImprestLines.RESET;
                        ImprestLines.SETRANGE(No,"No.");
                        ImprestLines.CALCSUMS("Actual Spent");
                        IF ImprestLines."Actual Spent"<=0 THEN
                        ERROR('Actual Spend must have a value');
                        */


                        IF CustomApprovalsMgmt.CheckPaymentsApprovalsWorkflowEnabled(Rec) THEN
                          CustomApprovalsMgmt.OnSendPaymentsForApproval(Rec);
                            IF ImprestHeader.GET("Imprest Issue Doc. No") THEN BEGIN
                            ImprestHeader.Selected:=TRUE;
                            ImprestHeader.MODIFY;
                            END;
                    end;
                }
                action(CancelApprovalRequest)
                {
                    Caption = 'Cancel Approval Re&quest';
                    Promoted = true;
                    Enabled = OpenApprovalEntriesExist;
                    Image = Cancel;
                    PromotedCategory = New;

                    trigger OnAction()
                    begin
                        IF UserSetup.GET(USERID) THEN BEGIN
                        IF UserSetup."User ID"<>"Created By" THEN
                        ERROR(Text0001,"No.");
                        END;

                        CustomApprovalsMgmt.OnCancelPaymentsApprovalRequest(Rec);
                            IF ImprestHeader.GET("Imprest Issue Doc. No") THEN BEGIN
                            ImprestHeader.Selected:=FALSE;
                            ImprestHeader.MODIFY;
                            END;
                    end;
                }
                separator(Action1000000037)
                {
                }
            }
            group(Action1000000036)
            {
                Caption = 'Print';
                Image = Print;
                action(Action1000000035)
                {
                    Ellipsis = true;
                    Caption = '&Print';
                    Promoted = true;
                    Image = Print;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        //DocPrint.PrintPurchHeader(Rec);


                        SETRANGE("No.","No.");
                        REPORT.RUN(57005,TRUE,TRUE,Rec)
                    end;
                }
            }
            action(Attachments)
            {
                Caption = 'Attachments';
                ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';
                ApplicationArea = All;
                Promoted = true;
                Image = Attach;
                PromotedCategory = Category9;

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
            group(Action1000000034)
            {
                Caption = 'Release';
                Image = ReleaseDoc;
                action(Action1000000033)
                {
                    ShortcutKey = 'Ctrl+F9';
                    Caption = 'Re&lease';
                    Image = ReleaseDoc;

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit "Release Purchase Document";
                    begin
                        TESTFIELD("Reasons to Reopen");
                        UserSetup.GET(USERID);
                        UserSetup.TESTFIELD(UserSetup."Reopen Document",UserSetup."Reopen Document"=TRUE);
                        TESTFIELD("Reasons to Reopen");
                        IF NOT CONFIRM('Are you sure you want to Release this document?', TRUE) THEN BEGIN
                          ERROR('Document not Released!');
                          END;
                          Status:=Status::Released;
                          MODIFY;
                          MESSAGE('Released Successfully!');
                        //ReleasePurchDoc.PerformManualRelease(Rec);
                    end;
                }
                action(Action1000000032)
                {
                    Caption = 'Re&open';
                    Image = ReOpen;

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit "Release Purchase Document";
                    begin
                        //ReleasePurchDoc.PerformManualReopen(Rec);
                          //ReleasePurchDoc.ReopenPV(Rec);
                    end;
                }
                separator(Action1000000031)
                {
                }
            }
            group(Action1000000030)
            {
                Caption = 'P&osting';
                Image = Post;
                action(Post)
                {
                    ShortcutKey = 'F9';
                    Caption = 'P&ost';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = PostOrder;
                    PromotedCategory = Process;
                }
            }
            group(Action13)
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
                    Visible = NOT OpenApprovalEntriesExist;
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
                        DMSManagement.UploadImprestsurrenderDoc("No.",'Imprest Surrender',RECORDID)
                    end;
                }
                action("Archieve Document")
                {
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = AddAction;
                    PromotedCategory = Process;
                    PromotedOnly = true;

                    trigger OnAction()
                    begin
                        IF CONFIRM('Are you sure you want to Archieve this Document??',FALSE) =TRUE THEN BEGIN
                          "Archive Document":=TRUE;
                          MESSAGE('Action Complete!');
                          END;
                    end;
                }
            }
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
        PaymentPost: Codeunit "Payments-Post";
        ShowAttach: Boolean;
        Committment: Codeunit Committment;
        OpenApprovalEntriesExist: Boolean;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
        UserSetup: Record "User Setup";
        Text0001: Label 'You cannot Cancel document No. %1. Documents can only be cancelled by initiators ';
        ImprestHeader: Record Payments;
        ImprestLines: Record "Imprest Lines";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        DMSManagement: Codeunit "DMS Management";

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
    begin
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(RECORDID);
    end;

    trigger OnOpenPage()
    begin
        ShowAttach:=OpenSurrEntries(Rec);
        SetControlAppearance;
    end;

    trigger OnAfterGetRecord()
    begin
        ShowAttach:=OpenSurrEntries(Rec);
        SetControlAppearance;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Payment Type":="Payment Type"::Surrender;
        "Account Type":="Account Type"::Employee;
        "Imprest Type":="Imprest Type"::"Project Imprest";
        "Document Type":="Document Type"::Surrender;
        "Created By":=USERID;
    end;

    trigger OnAfterGetCurrRecord()
    begin
        SetControlAppearance;
    end;
}

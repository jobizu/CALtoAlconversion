page 57012 "Imprest Requisition"
{
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    SourceTable = Payments;
    SourceTableView = where("Payment Type" = const(Imprest), Status = filter(Open | "Pending Approval"));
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
                field("Account Type"; "Account Type")
                {
                    Editable = false;
                }
                field("Account No."; "Account No.")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Account Name"; "Account Name")
                {
                    Editable = false;
                }
                field("Reference No."; "Reference No.")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Pay Mode"; "Pay Mode")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Cheque No"; "Cheque No")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Paying Bank Account"; "Paying Bank Account")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Bank Name"; "Bank Name")
                {
                    Visible = false;
                }
                field("Travel Date"; "Travel Date")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Payment Narration"; "Payment Narration")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Posting Date"; "Posting Date")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Created By"; "Created By")
                {
                    Editable = false;
                }
                field(Job; Job)
                {
                }
                field("Job Task No"; "Job Task No")
                {
                }
                field("Job Name"; "Job Name")
                {
                }
                field(Status; Status)
                {
                    Editable = true;
                }
                field("Imprest Memo No"; "Imprest Memo No")
                {
                    Visible = false;
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field(Project; Project)
                {
                    Visible = false;
                    Editable = false;
                }
                field("Project Description"; "Project Description")
                {
                    Caption = 'Program Description';
                    Visible = false;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Department Name"; "Department Name")
                {
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Project Name"; "Project Name")
                {
                    Caption = 'Program Name';
                }
                field("Imprest Amount"; "Imprest Amount")
                {
                }
                field("Imprest Deadline"; "Imprest Deadline")
                {
                }
            }
            part(Control1000000017; "Imprest Lines")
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

                        ApprovalEntries.SetRecordFilters(DATABASE::Payments,"Approval Document Type"::"Imprest","No.");
                        ApprovalEntries.RUN;
                    end;
                }
            }
        }
        area(Processing)
        {
            action("Attach from Imprest Memo")
            {
                Promoted = true;
                Visible = false;
                Enabled = ShowAttach;
                PromotedIsBig = true;
                Image = Import;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    AttachLines(Rec);
                end;
            }
            group(Action1000000040)
            {
                Caption = 'F&unctions';
                Image = Action;
                action(SendApprovalRequest)
                {
                    Caption = 'Send for Examination';
                    Promoted = true;
                    Enabled = false;
                    Image = SendApprovalRequest;
                    PromotedCategory = New;

                    trigger OnAction()
                    begin
                        TESTFIELD(Status,Status::Open);//status must be open.
                        TESTFIELD("Created By",USERID); //control so that only the initiator of the document can send for approval
                        //TESTFIELD("Imprest Memo No");
                        TESTFIELD("Payment Narration");
                        IF "Imprest Amount"=0 THEN
                          ERROR(Text001,"No.");
                        IF CustomApprovalsMgmt.CheckPaymentsApprovalsWorkflowEnabled(Rec) THEN
                          CustomApprovalsMgmt.OnSendPaymentsForApproval(Rec);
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
                        TESTFIELD(Status,Status::"Pending Approval");//status must be open.
                        TESTFIELD("Created By",USERID); //control so that only the initiator of the document can send for approval
                        CustomApprovalsMgmt.OnCancelPaymentsApprovalRequest(Rec);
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

                        // IF Status<>Status::Released THEN
                        // ERROR(Txt0001);
                        // IF Status=Status::Released THEN BEGIN
                        SETRANGE("No.","No.");
                        REPORT.RUN(57004,TRUE,TRUE,Rec)
                    end;
                }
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
            group(Action7)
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

                    trigger OnAction()
                    begin
                        //Control the posting of the imprest requisitions David
                        UserSetup.GET(USERID);
                        IF UserSetup."Post Requisition"=FALSE THEN
                        ERROR(Text001);
                        PaymentPost."Post Imprest"(Rec);
                    end;
                }
            }
            group(Action10)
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
            }
        }
    }

    var
        PaymentPost: Codeunit "Payments-Post";
        ShowAttach: Boolean;
        Committment: Codeunit Committment;
        OpenApprovalEntriesExist: Boolean;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
        Txt0001: Label 'You Can only Print Fully Approved Imprest Requisition';
        users: Record "User Setup";
        Text001: Label 'Imprest Amount for document number %1 cannot be 0. Kindly check the lines. Attach memo.';
        UserSetup: Record "User Setup";
        Text0001: Label 'You cannot Cancel document No. %1. Documents can only be cancelled by initiators ';
        OpenApprovalEntriesExistForCurrUser: Boolean;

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
        ShowAttach:=OpenEntries(Rec);
        SetControlAppearance;
    end;

    trigger OnAfterGetRecord()
    begin
        ShowAttach:=OpenEntries(Rec);
        SetControlAppearance;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Payment Type":="Payment Type"::Imprest;
        "Account Type":="Account Type"::Customer;
        "Imprest Type":="Imprest Type"::"Project Imprest";
        "Document Type":="Document Type"::Imprest;
        "Created By":=USERID;
    end;

    trigger OnAfterGetCurrRecord()
    begin
        SetControlAppearance
    end;
}

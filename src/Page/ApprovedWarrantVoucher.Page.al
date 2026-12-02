page 57101 "Approved  Warrant Voucher"
{
    InsertAllowed = true;
    DeleteAllowed = false;
    SourceTable = Payments;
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
                }
                field("Pay Mode"; "Pay Mode")
                {
                }
                field("Cheque No"; "Cheque No")
                {
                    Caption = 'Transaction No.';
                }
                field("Cheque Date"; "Cheque Date")
                {
                    Caption = 'Transaction Date';
                }
                field("Posting Date"; "Posting Date")
                {
                }
                field("Imprest Memo No"; "Imprest Memo No")
                {
                }
                field("Payment Narration"; "Payment Narration")
                {
                }
                field("Paying Bank Account"; "Paying Bank Account")
                {
                }
                field("Department Name"; "Department Name")
                {
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    Caption = 'Funding Source';
                }
                field("Project Name"; "Project Name")
                {
                    Caption = 'Source of Funds';
                    Visible = false;
                }
                field(Job; Job)
                {
                    Editable = false;
                }
                field("Job Name"; "Job Name")
                {
                    Editable = false;
                }
                field("Job Task No"; "Job Task No")
                {
                    Editable = false;
                }
                field("Job Task Name"; "Job Task Name")
                {
                }
                field("Job Task Budget"; "Job Task Budget")
                {
                    Editable = false;
                }
                field("Job Task Remaining Amount"; "Job Task Remaining Amount")
                {
                    Editable = false;
                }
                field("Reasons to Reopen"; "Reasons to Reopen")
                {
                }
                field("Reopened by"; "Reopened by")
                {
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field("Imprest Voucher Amount"; "Imprest Voucher Amount")
                {
                }
            }
            part(Control17; "Imprest Voucher Lines")
            {
                SubPageLink = No = field("No.");
            }
        }
        area(FactBoxes)
        {
            systempart(Control19; Notes)
            {
            }
            systempart(Control18; Links)
            {
            }
        }
    }

    actions
    {
        area(Creation)
        {
            group(Action29)
            {
                Caption = 'Payment Voucher';
                Image = Order;
                action(Action28)
                {
                    RunObject = page "Comment Sheet";
                    Caption = 'Co&mments';
                    RunPageLink = "Table Name" = const(56000), "No." = field("No.");
                    Image = ViewComments;
                }
                action(Dimensions)
                {
                    AccessByPermission = tabledata Dimension = R;
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';
                    ApplicationArea = Dimensions;
                    Promoted = true;
                    Enabled = "No." <> '';
                    Image = Dimensions;

                    trigger OnAction()
                    begin
                        ShowDocDim;
                        CurrPage.SAVERECORD;
                    end;
                }
            }
            group(Action26)
            {
                Caption = 'P&osting';
                Image = Post;
                action(Action25)
                {
                    RunObject = report "Warrant Voucher";
                    Ellipsis = true;
                    Caption = '&Print';
                    Promoted = true;
                    Visible = false;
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
                action("Post Voucher")
                {
                    Promoted = true;
                    Image = Post;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        UserSetup.GET(USERID);
                        IF UserSetup."Post Requisition"=FALSE THEN
                        ERROR(Text001);
                        PaymentPost.PostWarrantVoucher(Rec);
                        //ProcurementProcessing.FnDeCommitImprestWarrantVoucher(Rec);
                        //check if entries are in the register
                            BankAccountLedgerEntry.RESET;
                            BankAccountLedgerEntry.SETRANGE("External Document No.",Rec."No.");
                            IF BankAccountLedgerEntry.FINDSET THEN BEGIN
                                  Rec.Posted:=TRUE;
                                  Rec."Posted By":=USERID;
                                  Rec."Posted Date":=TODAY;
                                  Rec."Time Posted":=TIME;
                                  Rec.MODIFY(TRUE);

                            END;
                    end;
                }
                action(Action41)
                {
                    Ellipsis = true;
                    Caption = 'Print Bank Schedule';
                    Promoted = true;
                    Image = Print;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        //DocPrint.PrintPurchHeader(Rec);

                        RESET;
                        SETRANGE("No.","No.");
                        REPORT.RUN(57013,TRUE,FALSE,Rec)
                    end;
                }
                action(Action40)
                {
                    Ellipsis = true;
                    Caption = '&Print';
                    Promoted = true;
                    Visible = true;
                    Image = Print;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        //DocPrint.PrintPurchHeader(Rec);

                        // IF Status<>Status::Released THEN
                        // ERROR(Txt0001);
                        // IF Status=Status::Released THEN BEGIN
                        SETRANGE("No.","No.");
                        REPORT.RUN(57012,TRUE,TRUE,Rec)
                    end;
                }
            }
        }
        area(Processing)
        {
            group(Action34)
            {
                Caption = 'F&unctions';
                Image = Action;
                action(SendApprovalRequest)
                {
                    Caption = 'Send A&pproval Request';
                    Promoted = true;
                    Visible = false;
                    Enabled = NOT OpenApprovalEntriesExist;
                    Image = SendApprovalRequest;
                    PromotedCategory = New;

                    trigger OnAction()
                    begin
                        TESTFIELD(Status,Status::Open);//status must be open.
                        TESTFIELD("Payment Narration");
                        TESTFIELD("Posting Date");
                        TESTFIELD("Shortcut Dimension 1 Code");
                        TESTFIELD("Pay Mode");
                        TESTFIELD("Paying Bank Account");
                        TESTFIELD("Shortcut Dimension 2 Code");
                        TESTFIELD("Cheque No");
                        TESTFIELD("Cheque Date");

                        pvheader.RESET;
                        pvheader.SETRANGE(pvheader."No.","No.");
                        IF CustomApprovalsMgmt.CheckPaymentsApprovalsWorkflowEnabled(Rec) THEN
                          CustomApprovalsMgmt.OnSendPaymentsForApproval(Rec);
                    end;
                }
                action(CancelApprovalRequest)
                {
                    Caption = 'Cancel Approval Re&quest';
                    Promoted = true;
                    Visible = false;
                    Enabled = OpenApprovalEntriesExist;
                    Image = Cancel;
                    PromotedCategory = New;

                    trigger OnAction()
                    begin
                        TESTFIELD(Status,Status::"Pending Approval");//status must be open.
                        //TESTFIELD("Created By",USERID); //control so that only the initiator of the document can send for approval
                        CustomApprovalsMgmt.OnCancelPaymentsApprovalRequest(Rec);
                    end;
                }
                separator(Action31)
                {
                }
                action(Approvals)
                {
                    Caption = 'Approvals';
                    Promoted = true;
                    Visible = false;
                    PromotedIsBig = false;
                    Image = Approvals;
                    PromotedCategory = New;

                    trigger OnAction()
                    var
                        ApprovalEntries: Page "Approval Entries";
                    begin
                        ApprovalEntries.SetRecordFilters(DATABASE::Payments,"Approval Document Type"::"Standing Imprest Surrender","No.");
                        ApprovalEntries.RUN;
                    end;
                }
                action(ReOpen)
                {
                    Promoted = true;
                    Image = Post;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        UserSetup.GET(USERID);
                        IF UserSetup."Post Requisition"=FALSE THEN
                        ERROR(Text001);
                        //PaymentPost.PostWarrantVoucher(Rec);
                        IF CONFIRM('Are you sure you want to reopen this Warrant Voucher???',FALSE) =TRUE THEN BEGIN
                          TESTFIELD("Reasons to Reopen");
                         Rec.Status:= Rec.Status::Open;
                        Rec.MODIFY;
                          END;
                    end;
                }
            }
        }
    }

    var
        UserSetup: Record "User Setup";
        Text001: Label 'Kindly consult the System administrator to give you the relevant permissions';
        PaymentPost: Codeunit "Payments-Post";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
        OpenApprovalEntriesExist: Boolean;
        PaymentsPost: Codeunit "Payments-Post";
        pvLines: Record "PV Lines";
        pvheader: Record Payments;
        ReopenPV: Codeunit Payments;
        isFactBoxVisible: Boolean;
        text0001: Label 'The customer Account Number Must have a value. Cannot be empty If advance recovery is more than the user.';
        text0002: Label 'This Payment Voucher can only be edited by the initiator';
        ProcurementProcessing: Codeunit "Procurement Processing";
        BankAccountLedgerEntry: Record "Bank Account Ledger Entry";

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Payment Type":="Payment Type"::"Warrant Voucher";
    end;
}

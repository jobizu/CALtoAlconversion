page 57049 "Imprest Warrant Voucher"
{
    InsertAllowed = false;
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
                    Visible = false;
                }
                field("Cheque No"; "Cheque No")
                {
                    Caption = 'Transaction No.';
                    Visible = false;
                }
                field("Cheque Date"; "Cheque Date")
                {
                    Caption = 'Transaction Date';
                    Visible = false;
                }
                field("Posting Date"; "Posting Date")
                {
                    Visible = false;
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
                field("Directorate Code"; "Directorate Code")
                {
                }
                field("Department Code"; "Department Code")
                {
                    Visible = false;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                }
                field("Department Name"; "Department Name")
                {
                    Editable = true;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    Caption = 'Funding Source';
                }
                field("Shortcut Dimension 3 Code"; "Shortcut Dimension 3 Code")
                {
                }
                field("Shortcut Dimension 4 Code"; "Shortcut Dimension 4 Code")
                {
                }
                field("Imprest Voucher Amount"; "Imprest Voucher Amount")
                {
                    Editable = true;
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
                field(Status; Status)
                {
                }
                field("Archive Document"; "Archive Document")
                {
                    Editable = false;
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
                action("Post Voucher")
                {
                    Promoted = true;
                    Visible = false;
                    Image = Post;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        UserSetup.GET(USERID);
                        IF UserSetup."Post Requisition"=FALSE THEN
                        ERROR(Text001);
                        PaymentPost.PostWarrantVoucher(Rec);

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
                    Enabled = NOT OpenApprovalEntriesExist;
                    Image = SendApprovalRequest;
                    PromotedCategory = New;

                    trigger OnAction()
                    begin
                        TESTFIELD(Status,Status::Open);//status must be open.
                        //TESTFIELD("Payment Narration");
                        //TESTFIELD("Posting Date");
                        TESTFIELD("Shortcut Dimension 1 Code");
                        //TESTFIELD("Pay Mode");
                        TESTFIELD("Paying Bank Account");
                        TESTFIELD("Shortcut Dimension 2 Code");
                        //TESTFIELD("Cheque No");
                        //TESTFIELD("Cheque Date");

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
                    Image = Cancel;
                    PromotedCategory = New;

                    trigger OnAction()
                    begin
                        TESTFIELD(Status,Status::"Pending Approval");//status must not be open.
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
                    PromotedIsBig = false;
                    Image = Approvals;
                    PromotedCategory = New;

                    trigger OnAction()
                    var
                        ApprovalEntries: Page "Approval Entries";
                    begin

                        /*ApprovalEntries.SetRecordFilters(DATABASE::Payments,"Approval Document Type"::"Standing Imprest Surrender","No.");
                        ApprovalEntries.RUN;*/

                        //ApprovalsMgmt.OpenApprovalEntriesPage(RECORDID);

                        ///Approvals.......16.10.2019 Hunaina
                        ApprovalEntries.SetRecordFilters(DATABASE::Payments,BC14Compatibility.ApprovalDocumentType("Document Type"),"No.");
                        ApprovalEntries.SetRecordFilters(DATABASE::Payments,"Approval Document Type"::"Imprest Memo","No.");
                        ApprovalEntries.RUN;

                        ///End.......16.10.2019 Hunaina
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
                        ////21.10.2019...Hunaina
                        Purch.RESET;
                        Purch.SETRANGE("No.","No.");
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
                        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
                        RecRef: RecordRef;
                    begin
                        /*RecRef.GET("Record ID to Approve");
                        CLEAR(ApprovalsMgmt);
                        ApprovalsMgmt.GetApprovalCommentForWorkflowStepInstanceID(RecRef,"Workflow Step Instance ID");*/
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
        Purch: Record Payments;
        ShowRecCommentsEnabled: Boolean;
        BankAccountLedgerEntry: Record "Bank Account Ledger Entry";

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Payment Type":="Payment Type"::"Warrant Voucher";
    end;
}

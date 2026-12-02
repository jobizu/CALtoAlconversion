page 57015 "Approved Imprest Requisition"
{
    InsertAllowed = false;
    DeleteAllowed = false;
    SourceTable = Payments;
    SourceTableView = where("Payment Type" = const(Imprest), Status = filter(Released));
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("No."; "No.")
                {
                    Editable = false;
                }
                field(Date; Date)
                {
                    Editable = false;
                }
                field("Account Type"; "Account Type")
                {
                    Editable = false;
                }
                field("Account No."; "Account No.")
                {
                    Editable = false;
                }
                field("Account Name"; "Account Name")
                {
                    Editable = false;
                }
                field("Pay Mode"; "Pay Mode")
                {
                }
                field("Paying Bank Account"; "Paying Bank Account")
                {
                    Editable = true;
                }
                field("Bank Name"; "Bank Name")
                {
                }
                field("Cheque No"; "Cheque No")
                {
                    Caption = 'Transaction No';
                }
                field("Cheque Date"; "Cheque Date")
                {
                    Caption = 'Transaction Date';
                }
                field("Posting Date"; "Posting Date")
                {
                }
                field(Payee; Payee)
                {
                    Editable = false;
                }
                field("Reference No."; "Reference No.")
                {
                }
                field("Payment Narration"; "Payment Narration")
                {
                    Editable = false;
                }
                field("Created By"; "Created By")
                {
                    Editable = false;
                }
                field("Travel Date"; "Travel Date")
                {
                    Editable = false;
                }
                field("Reasons to Reopen"; "Reasons to Reopen")
                {
                    Caption = 'Reason to Reopen.';
                }
                field(Job; Job)
                {
                }
                field("Job Name"; "Job Name")
                {
                }
                field("Job Task No"; "Job Task No")
                {
                }
                field("Job Task Name"; "Job Task Name")
                {
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field(Project; Project)
                {
                    Visible = false;
                    Editable = false;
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
                }
                field("Project Name"; "Project Name")
                {
                }
                field("Currency Code"; "Currency Code")
                {
                    Editable = false;
                }
                field("Imprest Amount"; "Imprest Amount")
                {
                }
                field("Imprest Deadline"; "Imprest Deadline")
                {
                }
                field(Select; Select)
                {
                }
            }
            part(Control1000000017; "Imprest Lines")
            {
                SubPageLink = No = field("No.");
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
            group(Action1000000041)
            {
                Caption = 'Payment Voucher';
                Image = Order;
                action(Action1000000042)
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
                action(Action1000000039)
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

                        ApprovalEntries.SetRecordFilters(DATABASE::Payments,"Approval Document Type"::"staff Claims","No.");
                        ApprovalEntries.RUN;
                    end;
                }
            }
        }
        area(Processing)
        {
            group(Action1000000036)
            {
                Caption = 'F&unctions';
                Image = Action;
                action(SendApprovalRequest)
                {
                    Caption = 'Send A&pproval Request';
                    Promoted = true;
                    Visible = false;
                    Enabled = false;
                    Image = SendApprovalRequest;
                    PromotedCategory = New;

                    trigger OnAction()
                    begin
                        TESTFIELD("Shortcut Dimension 2 Code");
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
                        CustomApprovalsMgmt.OnCancelPaymentsApprovalRequest(Rec);
                    end;
                }
                separator(Action1000000033)
                {
                }
            }
            group(Action1000000032)
            {
                Caption = 'Print';
                Image = Print;
                action(Action1000000031)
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
                        REPORT.RUN(57004,TRUE,TRUE,Rec)
                    end;
                }
            }
            group(Action1000000030)
            {
                Caption = 'Release';
                Image = ReleaseDoc;
                action(Action1000000029)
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
                action(Action1000000028)
                {
                    Caption = 'Re&open';
                    Image = ReOpen;

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit "Release Purchase Document";
                    begin
                        Usersets.GET(USERID);
                        Usersets.TESTFIELD(Usersets."Reopen Document",Usersets."Reopen Document"=TRUE);
                        TESTFIELD("Reasons to Reopen");
                          ReOpenPayment.PerformManualReopen(Rec);
                    end;
                }
                separator(Action1000000020)
                {
                }
            }
            group(Action1000000019)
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
                        usersetup.GET(USERID);
                        IF usersetup."Post Requisition"=FALSE THEN
                        ERROR(Text001);
                        PaymentPost."Post Imprest"(Rec);
                    end;
                }
                action("Banked Imprest Requisition")
                {
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = SendTo;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        Select:=TRUE;
                        MODIFY;
                        MESSAGE('Banked Successfully');
                    end;
                }
            }
            action("Attach from Imprest Memo")
            {
                Promoted = true;
                PromotedIsBig = true;
                Image = Import;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    AttachLines(Rec);
                end;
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
        usersetup: Record "User Setup";
        Text001: Label 'You do not have sufficient rights to Post An Imprest Requisition! Please! contact System Administrator for Assistance.';
        ReOpenPayment: Codeunit Payments;
        Usersets: Record "User Setup";
        Text002: Label 'You have not granted permisions to reopen documents, Seek assistance from Accounts';

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
    begin
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);
    end;

    trigger OnOpenPage()
    begin
        ShowAttach:=OpenEntries(Rec);
        SetControlAppearance;
    end;

    trigger OnAfterGetRecord()
    begin
        ShowAttach:=OpenEntries(Rec);
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Payment Type":="Payment Type"::Imprest;
        "Account Type":="Account Type"::Customer;
        "Imprest Type":="Imprest Type"::"Project Imprest";
        "Created By":=USERID;
    end;
}

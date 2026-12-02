page 57019 "Approved Petty Cash Voucher"
{
    InsertAllowed = false;
    DeleteAllowed = false;
    SourceTable = Payments;
    DelayedInsert = false;
    SourceTableView = where(Posted = const(false), "Payment Type" = const("Petty Cash"));
    PageType = Card;
    CardPageId = "Approved Petty Cash Voucher";
    ShowFilter = false;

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
                field(Project; Project)
                {
                    Caption = 'Job No.';
                    Visible = false;
                    Enabled = true;
                    Editable = false;
                }
                field("Project Description"; "Project Description")
                {
                    Visible = false;
                    Enabled = false;
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Job Task No."; "Job Task No.")
                {
                    Visible = false;
                    Enabled = true;

                    trigger OnValidate()
                    begin
                        TESTFIELD("Job Task No.");
                    end;
                }
                field("Job Task Name"; "Job Task Name")
                {
                    Visible = false;
                }
                field(Date; Date)
                {
                    Enabled = false;
                    Editable = false;
                }
                field("Pay Mode"; "Pay Mode")
                {
                }
                field("Paying Bank Account"; "Paying Bank Account")
                {
                }
                field("Bank Name"; "Bank Name")
                {
                }
                field("Account Type"; "Account Type")
                {
                    Editable = false;

                    trigger OnValidate()
                    begin
                        TESTFIELD("Account Type");
                    end;
                }
                field("Account No."; "Account No.")
                {
                    TableRelation = Customer."Customer Posting Group" where("Customer Posting Group" = filter('PCASH'));
                    Editable = false;
                }
                field("Account Name"; "Account Name")
                {
                    Editable = false;
                }
                field(Payee; Payee)
                {
                    Editable = false;
                }
                field("Payment Narration"; "Payment Narration")
                {

                    trigger OnValidate()
                    begin
                        //"Payment Narration":=PCVLines.Description;
                    end;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                }
                field("Department Name"; "Department Name")
                {
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                }
                field("Project Name"; "Project Name")
                {
                    Caption = 'Program Name';
                    Visible = false;
                }
                field("Shortcut Dimension 3 Code"; "Shortcut Dimension 3 Code")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Unit  Name"; "Unit  Name")
                {
                    Caption = 'Section Name';
                    Visible = false;
                }
                field("Currency Code"; "Currency Code")
                {
                    Visible = false;
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Total Amount"; "Total Amount")
                {
                }
                field("Posting Date"; "Posting Date")
                {
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field("Reasons to Reopen"; "Reasons to Reopen")
                {
                    MultiLine = true;
                }
                field("Reopened by"; "Reopened by")
                {
                    Editable = false;
                }
                field(Job; Job)
                {
                    Editable = false;
                }
                field("Job Task No"; "Job Task No")
                {
                    Editable = false;
                }
                field("Archive Document"; "Archive Document")
                {
                }
            }
            part(Control1000000021; "PCV Lines")
            {
                SubPageLink = No = field("No.");
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000019; Notes)
            {
            }
            systempart(Control1000000020; Links)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1000000051)
            {
                Caption = 'Payment Voucher';
                Image = Order;
                action(Action1000000050)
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
                action(Action1000000048)
                {
                    ShortcutKey = 'F12';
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
            group(Action1000000046)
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
                separator(Action1000000043)
                {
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
            }
            group(Action1000000041)
            {
                Caption = 'Print';
                Image = Print;
                action(Action1000000040)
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
                        REPORT.RUN(57003,TRUE,TRUE,Rec)
                    end;
                }
            }
            group(Action1000000039)
            {
                Caption = 'Release';
                Image = ReleaseDoc;
                action(Action1000000038)
                {
                    ShortcutKey = 'Ctrl+F9';
                    Caption = 'Re&lease';
                    Visible = false;
                    Image = ReleaseDoc;

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit "Release Purchase Document";
                    begin
                        //ReleasePurchDoc.PerformManualRelease(Rec);
                    end;
                }
                action(Action1000000037)
                {
                    ShortcutKey = 'Ctrl+F9';
                    Caption = 'Re&open';
                    Promoted = true;
                    Image = ReOpen;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit "Release Purchase Document";
                    begin
                        //Manual Re-open
                        Usersetup.GET(USERID);
                        Usersetup.TESTFIELD(Usersetup."Reopen Document",Usersetup."Reopen Document"=TRUE);
                        TESTFIELD("Reasons to Reopen");
                        IF NOT CONFIRM('Are you sure you want to Re-Open this document?', TRUE) THEN BEGIN
                          ERROR('Document not Re-Opened!');
                          END;
                          Status:=Status::Open;
                          MODIFY;
                          MESSAGE('Re-Opened Successfuly!');
                        //ReleasePurchDoc.PerformManualReopen(Rec);
                          //ReleasePurchDoc.ReopenPV(Rec);
                    end;
                }
                separator(Action1000000036)
                {
                }
            }
            group(Action1000000035)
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
                        //Post(CODEUNIT::"Sales-Post (Yes/No)");

                        //PVPost."Post Payment Voucher"(Rec);
                        PaymentsPost.PostPettyCash(Rec);
                    end;
                }
            }
        }
    }

    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
        OpenApprovalEntriesExist: Boolean;
        PaymentsPost: Codeunit "Payments-Post";
        PCVLines: Record "PV Lines";
        Usersetup: Record "User Setup";
        Payments: Record Payments;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
    begin
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);
    end;

    trigger OnOpenPage()
    begin
        SetControlAppearance;
    end;

    trigger OnAfterGetRecord()
    begin
        SetControlAppearance;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Payment Type":="Payment Type"::"Petty Cash";
        "Account Type":="Account Type"::Customer;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        "Payment Narration":=PCVLines.Description;
    end;
}

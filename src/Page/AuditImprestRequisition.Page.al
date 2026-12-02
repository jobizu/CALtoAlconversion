page 57123 "Audit Imprest Requisition"
{
    Editable = false;
    DeleteAllowed = false;
    SourceTable = Payments;
    SourceTableView = where("Payment Type" = const(Imprest));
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
                    Editable = true;
                }
                field("Account Type"; "Account Type")
                {
                    Editable = false;
                }
                field("Account No."; "Account No.")
                {
                    Editable = true;
                }
                field("Account Name"; "Account Name")
                {
                    Editable = false;
                }
                field("Pay Mode"; "Pay Mode")
                {
                }
                field("Cheque No"; "Cheque No")
                {
                }
                field("Paying Bank Account"; "Paying Bank Account")
                {
                }
                field("Bank Name"; "Bank Name")
                {
                }
                field("Travel Date"; "Travel Date")
                {
                }
                field("Posting Date"; "Posting Date")
                {
                }
                field("Created By"; "Created By")
                {
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field(Project; Project)
                {
                    Editable = true;
                }
                field("Project Description"; "Project Description")
                {
                    Editable = true;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    Editable = true;
                }
                field("Department Name"; "Department Name")
                {
                    Editable = true;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    Editable = true;
                }
                field("Project Name"; "Project Name")
                {
                }
                field("Shortcut Dimension 3 Code"; "Shortcut Dimension 3 Code")
                {
                    Editable = true;
                }
                field("Unit  Name"; "Unit  Name")
                {
                }
                field("Shortcut Dimension 4 Code"; "Shortcut Dimension 4 Code")
                {
                    Editable = true;
                }
                field("Division Name"; "Division Name")
                {
                }
                field("Imprest Amount"; "Imprest Amount")
                {
                }
                field("Imprest Deadline"; "Imprest Deadline")
                {
                }
            }
            part(Control1000000017; "Data Imprest Lines")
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

                        ApprovalEntries.SetRecordFilters(DATABASE::Payments,"Approval Document Type"::"staff Claims","No.");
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
                    Caption = 'Send A&pproval Request';
                    Promoted = true;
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
                    Enabled = true;
                    Image = Cancel;
                    PromotedCategory = New;

                    trigger OnAction()
                    begin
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

                        IF Status<>Status::Released THEN
                        ERROR(Txt0001);
                        IF Status=Status::Released THEN BEGIN
                        SETRANGE("No.","No.");
                        REPORT.RUN(57004,TRUE,TRUE,Rec)
                        END;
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
            group(Action1000000030)
            {
                Caption = 'P&osting';
                Image = Post;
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

    trigger OnOpenPage()
    begin
        ShowAttach:=OpenEntries(Rec);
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
        "Document Type":="Document Type"::Imprest;
        "Created By":=USERID;
    end;
}

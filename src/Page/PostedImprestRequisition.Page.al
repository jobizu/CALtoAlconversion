page 57056 "Posted Imprest Requisition"
{
    Editable = false;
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
                field(Payee; Payee)
                {
                    Editable = false;
                }
                field("Bank Name"; "Bank Name")
                {
                }
                field("Pay Mode"; "Pay Mode")
                {
                }
                field("Cheque No"; "Cheque No")
                {
                }
                field("Cheque Date"; "Cheque Date")
                {
                }
                field("Travel Date"; "Travel Date")
                {
                    Editable = false;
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
                    Editable = false;
                }
                field("Project Name"; "Project Name")
                {
                }
                field("Shortcut Dimension 3 Code"; "Shortcut Dimension 3 Code")
                {
                    Editable = false;
                }
                field("Unit  Name"; "Unit  Name")
                {
                }
                field("Imprest Amount"; "Imprest Amount")
                {
                }
                field("Imprest Deadline"; "Imprest Deadline")
                {
                }
                field("Posting Date"; "Posting Date")
                {
                }
                field(Posted; Posted)
                {
                }
                field("Posted By"; "Posted By")
                {
                }
                field("Posted Date"; "Posted Date")
                {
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
            }
            part(Control1000000017; "Imprest Lines")
            {
                SubPageLink = No = field("No.");
                Editable = false;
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
                        //ReleasePurchDoc.PerformManualReopen(Rec);
                          //ReleasePurchDoc.ReopenPV(Rec);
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
                    Visible = false;
                    PromotedIsBig = true;
                    Image = PostOrder;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        //Post(CODEUNIT::"Sales-Post (Yes/No)");

                        //PVPost."Post Payment Voucher"(Rec);
                        //PaymentsPost.PostPettyCash(Rec);
                        //Committment.ImprestCommittment(Rec);
                        PaymentPost."Post Imprest"(Rec);
                    end;
                }
            }
            action(Action6)
            {
                Caption = '&Navigate';
                Promoted = true;
                Image = Navigate;
                PromotedCategory = Process;
                Scope = Repeater;

                trigger OnAction()
                var
                    Navigate: Page Navigate;
                    UserSetup: Record "User Setup";
                    GL: Record "G/L Entry";
                begin
                    Navigate.SetDoc(Date,"No.");
                    Navigate.RUN;
                end;
            }
            action("General Ledger Entries")
            {
                RunObject = page "General Ledger Entries";
                RunPageLink = "Document No." = field("No."), "Posting Date" = field("Cheque Date");
                Promoted = true;
                PromotedIsBig = true;
                Image = LedgerBook;
                PromotedCategory = Process;
            }
            action(ReverseTransaction)
            {
                Ellipsis = true;
                Caption = 'Reverse Transaction';
                ToolTip = 'Reverse a posted general ledger entry.';
                ApplicationArea = Basic, Suite;
                Image = ReverseRegister;
                Scope = Repeater;

                trigger OnAction()
                var
                    ReversalEntry: Record "Reversal Entry";
                    GL: Record "G/L Entry";
                begin
                    //check if receipt is allocated


                    CLEAR(ReversalEntry);
                    CALCFIELDS(Reversed);
                    GL.RESET;
                    GL.SETRANGE("Document No.","No.");
                    IF GL.FINDSET THEN BEGIN
                    IF Reversed THEN
                      ReversalEntry.AlreadyReversedEntry(TABLECAPTION,GL."Entry No.");
                    /*IF GL."Journal Batch Name" = '' THEN
                      ReversalEntry.TestFieldError;*/
                    GL.TESTFIELD("Transaction No.");
                    ReversalEntry.ReverseTransaction(GL."Transaction No.")
                    END;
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
        Text0001: Label 'Are you sure you want to generate a surender for imprest No. %1?';
        imprestLines: Record "Imprest Lines";
        imprestHeader: Record Payments;
        surrenderLines: Record "Imprest Lines";
        SurrenderHeader: Record Payments;
        CashMgt: Record "Cash Management Setup";
        Noseries: Code[20];
        NoSeriesMgt: Codeunit "No. Series";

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
        "Created By":=USERID;
    end;
}

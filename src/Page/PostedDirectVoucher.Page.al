page 57099 "Posted Direct Voucher"
{
    Editable = false;
    DeleteAllowed = false;
    SourceTable = "Receipts Header1";
    SourceTableView = where(Posted = const(true));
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
                    Visible = true;
                    Editable = false;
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
                field(Amount; Amount)
                {
                }
                field("Bank Code"; "Bank Code")
                {
                }
                field("Received From"; "Received From")
                {
                }
                field("On Behalf Of"; "On Behalf Of")
                {
                }
                field(Cashier; Cashier)
                {
                    Editable = false;
                }
                field("Posted Date"; "Posted Date")
                {
                    Editable = false;
                }
                field("Posted Time"; "Posted Time")
                {
                    Editable = false;
                }
                field("Posted By"; "Posted By")
                {
                    Editable = false;
                }
                field("Expense Account"; "Expense Account")
                {
                    Caption = 'Income Account';
                }
                field("Payment Reference"; "Payment Reference")
                {
                }
            }
            part(Control1000000017; "Receipt Lines")
            {
                SubPageLink = "Receipt No." = field("No.");
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000023; Outlook)
            {
            }
            systempart(Control1000000024; Notes)
            {
            }
            systempart(Control1000000025; MyNotes)
            {
            }
            systempart(Control1000000026; Links)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Post)
            {
                Promoted = true;
                Image = Post;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    PaymentPost.PostReceipt(Rec);
                end;
            }
            action("Print report")
            {
                Promoted = true;
                Image = Print;

                trigger OnAction()
                begin
                    SETRANGE("No.","No.");
                    REPORT.RUN(56003,TRUE,TRUE,Rec);
                end;
            }
            action(Action4)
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
        "Document-Print": Codeunit "Document-Print";
}

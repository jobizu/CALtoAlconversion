page 57023 "Posted Petty Cash Surrenders"
{
    Editable = false;
    DeleteAllowed = false;
    SourceTable = Payments;
    SourceTableView = where("Payment Type" = const("Petty Cash Surrender"), Status = const(Released), Posted = const(true), Surrendered = const(true));
    PageType = List;
    CardPageId = "Posted Petty Cash Surrender";

    layout
    {
        area(Content)
        {
            repeater("Group")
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
                    Visible = false;
                }
                field("Petty Cash No."; "Reference No.")
                {
                }
                field("Cheque Date"; "Cheque Date")
                {
                    Visible = false;
                }
                field("Paying Bank Account"; "Paying Bank Account")
                {
                }
                field(Payee; Payee)
                {
                }
                field("Total Amount"; "Total Amount")
                {
                }
                field("Actual Petty Cash Amount Spent"; "Actual Petty Cash Amount Spent")
                {
                }
                field("Remaining Petty Cash Amount"; "Remaining Petty Cash Amount")
                {
                    Caption = 'Receipted Amount';
                }
                field("Currency Code"; "Currency Code")
                {
                    Visible = false;
                }
                field("Created By"; "Created By")
                {
                }
                field(Status; Status)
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
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                }
                field("Petty Cash Amount"; "Petty Cash Amount")
                {
                }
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
        area(Processing)
        {
            action("Petty Cash Voucher")
            {
                Promoted = true;
                PromotedIsBig = true;
                Image = Print;
                PromotedCategory = Report;

                trigger OnAction()
                begin
                    SETRANGE("No.","No.");
                    REPORT.RUN(57003,TRUE,TRUE,Rec);
                    SETRANGE("No.");
                end;
            }
            action(Action7)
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
}

page 57097 "Direct Voucher Header"
{
    DeleteAllowed = false;
    SourceTable = "Receipts Header1";
    SourceTableView = where(Posted = const(false));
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
                    Editable = true;
                }
                field("Pay Mode"; "Pay Mode")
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
                field(Amount; Amount)
                {
                    Enabled = true;
                    Editable = false;
                }
                field("Amount(LCY)"; "Amount(LCY)")
                {
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field("Bank Code"; "Bank Code")
                {
                    Caption = 'Receiving bank';
                }
                field("Received From"; "Received From")
                {
                }
                field("On Behalf Of"; "On Behalf Of")
                {
                }
                field("Expense Account"; "Expense Account")
                {
                    Caption = 'Income Account';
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
            }
            part(Control1000000017; "Direct Voucher Lines")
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
            action(Dimensions)
            {
                AccessByPermission = tabledata Dimension = R;
                ShortcutKey = 'Shift+Ctrl+D';
                Caption = 'Dimensions';
                ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';
                ApplicationArea = Dimensions;
                Promoted = false;
                Enabled = "No." <> '';
                PromotedIsBig = false;
                Image = Dimensions;

                trigger OnAction()
                begin
                    ShowDocDim;
                    CurrPage.SAVERECORD;
                end;
            }
            action(Post)
            {
                Promoted = true;
                Image = Post;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    /*
                    usersetup.GET(USERID);
                    IF usersetup."Post Receipts"=FALSE THEN
                    ERROR(Text0001);
                    usersetup.RESET;
                    IF usersetup."User ID"=Cashier THEN
                     ERROR('You cannot create and post the receipt, Alternative Cashier should post');
                     */
                    TESTFIELD("Expense Account");
                    PaymentPost.PostDIV(Rec);
                end;
            }
            action(Action1000000019)
            {
                Ellipsis = true;
                Caption = '&Print';
                Promoted = true;
                Image = Print;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    SETRANGE("No.","No.");
                    REPORT.RUN(56003,TRUE,TRUE,Rec);
                end;
            }
            group(Action1000000020)
            {
                Caption = 'Print';
                Image = Print;
            }
        }
    }

    var
        PaymentPost: Codeunit "Payments-Post";
        usersetup: Record "User Setup";
        Text0001: Label 'You do not have permisions to post Receipts';

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Direct Income Voucher":=TRUE;
    end;
}

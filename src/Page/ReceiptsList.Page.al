page 57065 "Receipts List"
{
    Editable = false;
    DeleteAllowed = false;
    SourceTable = "Receipts Header1";
    SourceTableView = where(Posted = const(false));
    PageType = List;
    UsageCategory = Lists;
    CardPageId = Receipt;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Select; Select)
                {
                    Visible = false;
                }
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
                }
                field("Cheque Date"; "Cheque Date")
                {
                }
                field(Amount; Amount)
                {
                }
                field("Amount(LCY)"; "Amount(LCY)")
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
                }
                field(Posted; Posted)
                {
                }
                field("Posted Date"; "Posted Date")
                {
                }
                field("Posted Time"; "Posted Time")
                {
                }
                field("Posted By"; "Posted By")
                {
                }
                field("No. Series"; "No. Series")
                {
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                }
                field(Status; Status)
                {
                }
                field("Payment Reference"; "Payment Reference")
                {
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Post Batch")
            {
                Promoted = true;
                Visible = false;
                PromotedIsBig = true;
                Image = PostBatch;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    TXT001: Label 'Are you sure you want to Post the selected receipts?';
                    TXT0002: Label 'You have not selected any receipt. Please select atleast one.';
                begin

                    IF CONFIRM(TXT001, TRUE) THEN BEGIN
                    ReceiptsHeader.RESET;
                    ReceiptsHeader.SETRANGE(Select,TRUE);
                    ReceiptsHeader.SETRANGE(Posted,FALSE);
                    IF ReceiptsHeader.FINDSET THEN BEGIN
                      REPEAT
                        Window.OPEN('Posting...');
                        //MESSAGE('%1', ReceiptsHeader."No.");
                        PaymentPost.PostBatchReceipt(ReceiptsHeader);
                        //MESSAGE('%1', ReceiptsHeader."No.");
                        SLEEP(1000);
                        Window.CLOSE;
                        //PaymentPost.PostBatchReceipt(Rec);
                    //    PaymentPost.PostReceipt(Rec);
                       UNTIL ReceiptsHeader.NEXT=0;
                       //CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post Batch",GenJnLine);
                       MESSAGE('Posted Successfully');
                    END ELSE BEGIN
                    ERROR(TXT0002);
                      END;
                      END;
                    //CurrPage.UPDATE();
                    //CurrPage.CLOSE();
                end;
            }
        }
    }

    var
        PaymentPost: Codeunit "Payments-Post";
        ReceiptsHeader: Record "Receipts Header1";
        Window: Dialog;
        Windowisopen: Boolean;
        GenJnLine: Record "Gen. Journal Line";
        ReceiptsHeader4: Record "Receipts Header1";
}

page 57095 "Direct Income Voucher List"
{
    Editable = true;
    DeleteAllowed = false;
    SourceTable = "Receipts Header1";
    SourceTableView = where(Posted = const(false), "Direct Income Voucher" = const(true));
    PageType = List;
    UsageCategory = Lists;
    CardPageId = "Direct Voucher Header";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Select; Select)
                {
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
        area(Processing)
        {
            action("Post Batch")
            {
                Promoted = true;
                PromotedIsBig = true;
                Image = PostBatch;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    //Receipts Batch Posting ....Kisavi
                    IF CONFIRM(Txt009, TRUE) THEN BEGIN
                      ReceiptsHeader3.RESET;
                      ReceiptsHeader3.SETRANGE(Select,TRUE);
                      ReceiptsHeader3.SETRANGE(Posted, FALSE);
                      IF ReceiptsHeader3.FINDSET THEN BEGIN
                        REPEAT
                          Window.OPEN('Posting.....');
                          PaymentPost.PostBatchDiv(ReceiptsHeader3);
                          SLEEP(1000);
                          Window.CLOSE;
                          UNTIL ReceiptsHeader3.NEXT=0;
                          MESSAGE('Posted Successfully');
                          END ELSE BEGIN
                            ERROR(Txt010);
                            END;
                            END;
                end;
            }
        }
    }

    var
        PaymentPost: Codeunit "Payments-Post";
        usersetup: Record "User Setup";
        ReceiptsHeader3: Record "Receipts Header1";
        Txt009: Label 'Are you sure you want to post the selected receipts?';
        Txt010: Label 'You have not selected any receipt, Kindly select atleast one.';
        Window: Dialog;
        Windowisopen: Boolean;
}

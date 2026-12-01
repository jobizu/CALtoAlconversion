page 57098 "Posted Direct Voucher List"
{
    Editable = false;
    DeleteAllowed = false;
    SourceTable = "Receipts Header1";
    SourceTableView = where(Posted = const(true), "Direct Income Voucher" = const(true));
    PageType = List;
    CardPageId = "Posted Direct Voucher";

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
                Image = PostBatch;
            }
        }
    }
}

page 57069 "Posted Warrant Vouchers"
{
    SourceTable = Payments;
    SourceTableView = order(ascending) where("Payment Type" = filter("Warrant Voucher"), Posted = const(true));
    PageType = List;
    CardPageId = "Posted Warrant Voucher";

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
                field(Type; Type)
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
                field("Bank Code"; "Bank Code")
                {
                }
                field("Imprest Voucher Amount"; "Imprest Voucher Amount")
                {
                }
                field(Payee; Payee)
                {
                }
                field("On behalf of"; "On behalf of")
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                }
                field("Project Description"; "Project Description")
                {
                }
                field("Travel Date"; "Travel Date")
                {
                }
                field("Imprest Memo No"; "Imprest Memo No")
                {
                }
                field("Payment Narration"; "Payment Narration")
                {
                }
            }
        }
    }
}

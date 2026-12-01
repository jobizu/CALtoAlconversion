page 57169 "Archived Payment Documents"
{
    SourceTable = Payments;
    SourceTableView = where("Archive Document" = const(true));
    PageType = List;
    CardPageId = "Payment Voucher";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("No."; "No.")
                {
                }
                field(Type; Type)
                {
                }
                field("Cheque No"; "Cheque No")
                {
                }
                field("Cheque Date"; "Cheque Date")
                {
                }
                field(Payee; Payee)
                {
                }
                field("Pay Mode"; "Pay Mode")
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Paying Bank Account"; "Paying Bank Account")
                {
                }
                field("Payment Type"; "Payment Type")
                {
                }
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action("UnArchieve Document")
            {
                Promoted = true;
                PromotedIsBig = true;
                Image = CreateReminders;
                PromotedCategory = Process;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    IF CONFIRM('Are you Sure you want to UnArchieve this Document??', FALSE) = TRUE THEN
                      BEGIN
                        Rec."Archive Document":=FALSE;
                        Rec.MODIFY;
                        END;
                end;
            }
        }
    }
}

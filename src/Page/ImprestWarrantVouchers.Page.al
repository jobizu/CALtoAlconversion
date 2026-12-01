page 57048 "Imprest Warrant Vouchers"
{
    InsertAllowed = false;
    DeleteAllowed = false;
    SourceTable = Payments;
    SourceTableView = order(ascending) where("Payment Type" = filter("Warrant Voucher"), Status = filter(Open | "Pending Approval"), "Archive Document" = const(false));
    PageType = List;
    CardPageId = "Imprest Warrant Voucher";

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
                field("Payment Narration"; "Payment Narration")
                {
                }
                field(Type; Type)
                {
                    Visible = false;
                }
                field(Status; Status)
                {
                }
                field("Pay Mode"; "Pay Mode")
                {
                    Visible = false;
                }
                field("Cheque No"; "Cheque No")
                {
                    Visible = false;
                }
                field("Cheque Date"; "Cheque Date")
                {
                    Visible = false;
                }
                field("Bank Code"; "Bank Code")
                {
                    Visible = false;
                }
                field(Payee; Payee)
                {
                    Visible = false;
                }
                field("On behalf of"; "On behalf of")
                {
                    Visible = false;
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
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Action19)
            {
                action("Archieve Document")
                {
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = AddAction;
                    PromotedCategory = Process;
                    PromotedOnly = true;

                    trigger OnAction()
                    begin
                        IF CONFIRM('Are you sure you want to Archieve this Document??',FALSE) =TRUE THEN BEGIN
                          "Archive Document":=TRUE;
                          MESSAGE('Action Complete!');
                          END;
                    end;
                }
            }
        }
    }
}

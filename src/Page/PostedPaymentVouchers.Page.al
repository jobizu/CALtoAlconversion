page 57005 "Posted Payment Vouchers"
{
    Editable = false;
    DeleteAllowed = false;
    SourceTable = Payments;
    SourceTableView = where("Payment Type" = const("Payment Voucher"), Posted = const(true), Status = const(Released));
    PageType = List;
    CardPageId = "Posted Payment Voucher";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("No."; "No.")
                {
                }
                field("Applies- To Doc No."; "Applies- To Doc No.")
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
                field(Payee; Payee)
                {
                }
                field("Paying Bank Account"; "Paying Bank Account")
                {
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
                    Visible = false;
                }
                field("Total Amount"; "Total Amount")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Payment Voucher")
            {
                Promoted = true;
                PromotedIsBig = true;
                Image = Print;
                PromotedCategory = Report;

                trigger OnAction()
                begin
                    SETRANGE("No.","No.");
                    REPORT.RUN(57000,TRUE,TRUE,Rec)
                end;
            }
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

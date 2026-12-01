page 57000 "Payments Vouchers"
{
    Editable = false;
    SourceTable = Payments;
    SourceTableView = where("Payment Type" = const("Payment Voucher"), Posted = const(false), Status = filter(Open | "Pending Approval"), "Archive Document" = const(false));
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
                field(Payee; Payee)
                {
                    Visible = false;
                }
                field("On behalf of"; "On behalf of")
                {
                }
                field("Total Amount"; "Total Amount")
                {
                }
                field("Total Net Amount"; "Total Net Amount")
                {
                }
                field("Amount Paid"; "Amount Paid")
                {
                    Visible = false;
                }
                field("PV Remaining Amount"; "PV Remaining Amount")
                {
                    Caption = 'Remaining Amount';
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
                field("Created By"; "Created By")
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
                field(Status; Status)
                {
                }
                field(Project; Project)
                {
                }
                field("Project Description"; "Project Description")
                {
                }
            }
        }
    }

    var
        UserSetup: Record "User Setup";

    trigger OnOpenPage()
    begin
        IF UserSetup.GET(USERID) THEN BEGIN
        IF UserSetup."Accounts User"=FALSE THEN
        ERROR('You do not have permision to view Payment Vouchers');
        END
    end;
}

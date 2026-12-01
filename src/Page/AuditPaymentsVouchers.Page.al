page 57118 "Audit Payments Vouchers"
{
    Editable = false;
    SourceTable = Payments;
    SourceTableView = where("Payment Type" = const("Payment Voucher"));
    PageType = List;
    CardPageId = "Audit Payment Voucher";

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
                field(Payee; Payee)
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
                field("Total Amount"; "Total Amount")
                {
                }
                field(Status; Status)
                {
                }
                field("Imprest Amount"; "Imprest Amount")
                {
                }
                field("Petty Cash Amount"; "Petty Cash Amount")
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
        END;
    end;
}

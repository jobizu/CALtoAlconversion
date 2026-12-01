page 75182 "Posted Debarment Vouchers (Exp"
{
    Caption = 'Posted Debarment Vouchers (Expired)';
    SourceTable = "Vendor Debarment Voucher Line";
    SourceTableView = where("Document Type" = filter(Debarment), Posted = const(true));
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Document No"; "Document No")
                {
                }
                field("Firm Name"; "Firm Name")
                {
                }
                field("Debarment Reason Code"; "Debarment Reason Code")
                {
                }
                field(Description; Description)
                {
                }
                field("Ineligibility Start Date"; "Ineligibility Start Date")
                {
                }
                field("Ineligibility End Date"; "Ineligibility End Date")
                {
                }
                field("Reinstatement Date"; "Reinstatement Date")
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Tax Registration (PIN) No."; "Tax Registration (PIN) No.")
                {
                }
                field("Incorporation/Reg No."; "Incorporation/Reg No.")
                {
                }
                field(Address; Address)
                {
                }
                field("Address 2"; "Address 2")
                {
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                }
            }
        }
    }
}

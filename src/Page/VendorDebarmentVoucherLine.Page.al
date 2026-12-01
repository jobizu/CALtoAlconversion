page 75093 "Vendor Debarment Voucher Line"
{
    SourceTable = "Vendor Debarment Voucher Line";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Line No."; "Line No.")
                {
                }
                field("Firm Name"; "Firm Name")
                {
                }
                field("Debarment Reason Code"; "Debarment Reason Code")
                {
                    Caption = 'Reason Code';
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

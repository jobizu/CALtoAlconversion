page 75151 "Bid_Contract Security Register"
{
    SourceTable = "Bid_Contract Security Register";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Form of Security"; "Form of Security")
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Security Type"; "Security Type")
                {
                }
                field("Issuer Institution Type"; "Issuer Institution Type")
                {
                }
                field("Issuer/Guarantor Name"; "Issuer/Guarantor Name")
                {
                }
                field("Issuer Registered Offices"; "Issuer Registered Offices")
                {
                }
                field(Description; Description)
                {
                }
                field("Security Amount (LCY)"; "Security Amount (LCY)")
                {
                }
                field("Bid Security Effective Date"; "Bid Security Effective Date")
                {
                    Caption = 'Bid Security Effective Date';
                    Description = 'Bid Security Effective Date';
                }
                field("Bid Security Validity Expiry"; "Bid Security Validity Expiry")
                {
                }
            }
        }
    }
}

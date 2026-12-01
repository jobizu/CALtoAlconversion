page 75152 "Bid Insurance"
{
    SourceTable = "Bid Insurance";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Insurance Type"; "Insurance Type")
                {
                }
                field("Policy Cover Type"; "Policy Cover Type")
                {
                }
                field(Description; Description)
                {
                }
                field("Policy Start Date"; "Policy Start Date")
                {
                }
                field("Policy Expiry Date"; "Policy Expiry Date")
                {
                }
                field("Issuer Insurance Name"; "Issuer Insurance Name")
                {
                }
                field("Insurance Address"; "Insurance Address")
                {
                }
                field("Policy No."; "Policy No.")
                {
                }
                field("Policy Coverage (LCY)"; "Policy Coverage (LCY)")
                {
                }
            }
        }
    }
}

page 75042 "Vendor Certificate Expiry"
{
    SourceTable = "Vendor Certificate Expiry";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Entry No"; "Entry No")
                {
                }
                field("Vendor No"; "Vendor No")
                {
                }
                field("Certificate Type"; "Certificate Type")
                {
                }
                field(Description; Description)
                {
                }
                field("Valid From"; "Valid From")
                {
                }
                field("Expiry Date"; "Expiry Date")
                {
                }
                field(Blocked; Blocked)
                {
                }
            }
        }
    }
}

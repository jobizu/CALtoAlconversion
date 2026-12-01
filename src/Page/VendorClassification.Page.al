page 75034 "Vendor Classification"
{
    SourceTable = "Vendor Classification";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Vendor No"; "Vendor No")
                {
                }
                field("Vendor Category"; "Vendor Category")
                {
                }
                field("Certifying Agency"; "Certifying Agency")
                {
                }
                field("Certifcate No"; "Certifcate No")
                {
                }
                field("Certificate Expiry Date"; "Certificate Expiry Date")
                {
                }
                field("Effective Date"; "Effective Date")
                {
                }
                field("End Date"; "End Date")
                {
                }
                field(Blocked; Blocked)
                {
                }
            }
        }
    }
}

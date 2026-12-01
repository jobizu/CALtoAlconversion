page 59046 "Maintenance Qoutes"
{
    SourceTable = "Purchase Header";
    PageType = List;
    CardPageId = "Purchase Quote";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Document Type"; "Document Type")
                {
                }
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
                {
                }
                field("No."; "No.")
                {
                }
                field("Quote No."; "Quote No.")
                {
                }
                field("Pay-to Vendor No."; "Pay-to Vendor No.")
                {
                }
                field("Pay-to Name"; "Pay-to Name")
                {
                }
            }
        }
    }
}

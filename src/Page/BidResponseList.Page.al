page 75257 "Bid Response List"
{
    SourceTable = "Purchase Header";
    SourceTableView = where("Document Type" = filter(Quote));
    PageType = List;
    CardPageId = "Bid Response Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("No."; "No.")
                {
                }
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
                {
                }
                field("Primary Region"; "Primary Region")
                {
                }
                field("Primary Directorate"; "Primary Directorate")
                {
                }
                field("Primary Department"; "Primary Department")
                {
                }
                field("Invitation For Supply No"; "Invitation For Supply No")
                {
                }
                field("Invitation Notice Type"; "Invitation Notice Type")
                {
                }
                field("Bid Envelope Type"; "Bid Envelope Type")
                {
                }
                field("Bid Seal Type"; "Bid Seal Type")
                {
                }
                field("Tender Description"; "Tender Description")
                {
                }
                field("Bidder Representative Name"; "Bidder Representative Name")
                {
                }
                field("Bidder Representative Desgn"; "Bidder Representative Desgn")
                {
                }
                field("Bidder Representative Address"; "Bidder Representative Address")
                {
                }
                field("Bidder Witness Name"; "Bidder Witness Name")
                {
                }
                field("Bidder Witness Designation"; "Bidder Witness Designation")
                {
                }
                field("Bidder Witness Address"; "Bidder Witness Address")
                {
                }
                field("Tender Document Source"; "Tender Document Source")
                {
                }
                field("Bid Charge Code"; "Bid Charge Code")
                {
                }
            }
        }
    }
}

page 75341 "RFI Opening Register"
{
    Editable = false;
    Caption = 'IFP Opening Register';
    SourceTable = "Bid Opening Register";
    SourceTableView = where(Type = const(Technical), "Opening Type" = const(IFP));
    PageType = List;
    CardPageId = "RFI Opening Register Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field("IFS Code"; "IFS Code")
                {
                    Visible = false;
                }
                field(Description; Description)
                {
                }
                field("Tender Name"; "Tender Name")
                {
                }
                field("Bid Opening Date"; "Bid Opening Date")
                {
                }
                field("Bid Opening Start Time"; "Bid Opening Start Time")
                {
                }
                field("Bid Opening End Date"; "Bid Opening End Date")
                {
                }
                field("Bid Opening End Time"; "Bid Opening End Time")
                {
                }
                field("Pre-bid Purchaser Code"; "Pre-bid Purchaser Code")
                {
                }
                field("No. of Intention To Bid Vendor"; "No. of Intention To Bid Vendor")
                {
                }
                field("No. of Submitted Bids"; "No. of Submitted Bids")
                {
                }
                field("No. Series"; "No. Series")
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Created Date"; "Created Date")
                {
                }
                field("Created Time"; "Created Time")
                {
                }
                field("Primary Region"; "Primary Region")
                {
                }
                field("Appointed Bid Opening Com"; "Appointed Bid Opening Com")
                {
                }
                field("Bid Envelop Type"; "Bid Envelop Type")
                {
                }
                field("Bid Unsealing Type"; "Bid Unsealing Type")
                {
                }
                field("Final Opening Done"; "Final Opening Done")
                {
                }
                field("Tender Evaluation Deadline"; "Tender Evaluation Deadline")
                {
                }
                field("Bid Register No."; "Bid Register No.")
                {
                }
                field("Required Bid Security Amount"; "Required Bid Security Amount")
                {
                }
                field("Bid Opening Venue"; "Bid Opening Venue")
                {
                }
            }
        }
    }
}

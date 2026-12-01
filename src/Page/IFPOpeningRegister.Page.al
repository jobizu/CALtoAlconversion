page 75333 "IFP Opening Register"
{
    Editable = false;
    SourceTable = "Bid Opening Register";
    SourceTableView = where(Type = const(Technical), "Tender Number" = const('1'));
    PageType = List;
    CardPageId = "IFP Opening Register Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field("Opening Person 5"; "Opening Person 5")
                {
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
            }
        }
    }
}

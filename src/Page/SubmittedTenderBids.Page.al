page 90007 "Submitted Tender Bids"
{
    Editable = false;
    Caption = 'Submitted Tender Bids';
    SourceTable = "Tender Bids";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                field("Requisition No"; "Requisition No")
                {
                }
                field("Vendor No"; "Vendor No")
                {
                }
                field("Linked vendor"; "Linked vendor")
                {
                }
                field("Bidder Name"; "Bidder Name")
                {
                }
                field("Bidder Email"; "Bidder Email")
                {
                }
                field("Item No"; "Item No")
                {
                }
                field(Type; Type)
                {
                }
                field(Description; Description)
                {
                }
                field(Quantity; Quantity)
                {
                }
                field("Unit Price"; "Unit Price")
                {
                }
                field(Amount; Amount)
                {
                }
                field("Tender Document Source"; "Tender Document Source")
                {
                }
                field("Respresentative Name"; "Respresentative Name")
                {
                }
                field("Representative Designation"; "Representative Designation")
                {
                }
                field(Remarks; Remarks)
                {
                }
            }
        }
    }
}

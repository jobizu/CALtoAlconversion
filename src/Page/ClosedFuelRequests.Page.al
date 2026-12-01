page 59034 "Closed Fuel Requests"
{
    Editable = false;
    DeleteAllowed = false;
    SourceTable = "Fuel & Maintenance Requisition";
    SourceTableView = order(ascending) where(Type = filter(Fuel), Status = filter(Closed));
    PageType = List;
    CardPageId = "Fuel Requisition Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Requisition No"; "Requisition No")
                {
                }
                field("Vendor(Dealer)"; "Vendor(Dealer)")
                {
                }
                field("Request Date"; "Request Date")
                {
                }
                field(Status; Status)
                {
                }
                field("Prepared By"; "Prepared By")
                {
                }
                field("Closed By"; "Closed By")
                {
                }
                field("Date Closed"; "Date Closed")
                {
                }
                field("Total Price of Fuel"; "Total Price of Fuel")
                {
                }
                field("Vendor Name"; "Vendor Name")
                {
                }
                field("Posted Invoice No"; "Posted Invoice No")
                {
                }
            }
        }
    }
}

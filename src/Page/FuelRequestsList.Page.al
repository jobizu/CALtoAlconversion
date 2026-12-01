page 59025 "Fuel Requests List"
{
    DeleteAllowed = false;
    SourceTable = "Fuel & Maintenance Requisition";
    SourceTableView = where(Type = filter(Fuel));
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
                field("Quantity of Fuel(Litres)"; "Quantity of Fuel(Litres)")
                {
                }
                field("Total Price of Fuel"; "Total Price of Fuel")
                {
                }
                field("Request Date"; "Request Date")
                {
                }
                field("Date Taken for Fueling"; "Date Taken for Fueling")
                {
                }
                field(Status; Status)
                {
                }
                field("Prepared By"; "Prepared By")
                {
                }
            }
        }
    }
}

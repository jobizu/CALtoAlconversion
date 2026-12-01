page 59008 "Fuel and Maintenance List"
{
    DeleteAllowed = false;
    SourceTable = "Fuel & Maintenance Requisition";
    SourceTableView = order(ascending) where(Status = filter(Approved));
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Requisition No"; "Requisition No")
                {
                }
                field("Vehicle Reg No"; "Vehicle Reg No")
                {
                }
                field("Vendor(Dealer)"; "Vendor(Dealer)")
                {
                }
                field("Odometer Reading"; "Odometer Reading")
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
                field("Date Closed"; "Date Closed")
                {
                }
                field("Vendor Invoice No"; "Vendor Invoice No")
                {
                }
                field("Posted Invoice No"; "Posted Invoice No")
                {
                }
                field(Description; Description)
                {
                }
                field("Vendor Name"; "Vendor Name")
                {
                }
                field("Date Taken for Maintenance"; "Date Taken for Maintenance")
                {
                }
                field(Type; Type)
                {
                }
                field("Type of Maintenance"; "Type of Maintenance")
                {
                }
                field(Driver; Driver)
                {
                }
                field("Driver Name"; "Driver Name")
                {
                }
                field("Fixed Asset No"; "Fixed Asset No")
                {
                }
            }
        }
    }
}

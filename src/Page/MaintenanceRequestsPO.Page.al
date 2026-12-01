page 59058 "Maintenance Requests PO"
{
    Caption = 'Maintenance Requests with LSO';
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    SourceTable = "Fuel & Maintenance Requisition";
    SourceTableView = order(ascending) where(Status = filter(Approved), Type = filter(Maintenance), "PO Created" = filter(true));
    PageType = List;
    CardPageId = "Maintenance Request";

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
                field(Status; Status)
                {
                }
                field("Cheque No"; "Cheque No")
                {
                }
                field("Date Taken for Maintenance"; "Date Taken for Maintenance")
                {
                }
                field("Type of Maintenance"; "Type of Maintenance")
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
                field("Vendor Invoice No"; "Vendor Invoice No")
                {
                }
                field("Posted Invoice No"; "Posted Invoice No")
                {
                }
            }
        }
    }
}

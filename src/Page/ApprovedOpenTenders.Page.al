page 70144 "Approved Open Tenders"
{
    Editable = false;
    Caption = 'Approved RFPs';
    InsertAllowed = false;
    SourceTable = "Procurement Request";
    SourceTableView = where("Process Type" = const(Tender), Status = filter(Released), "Quotation Pending Opening" = const(false));
    PageType = List;
    CardPageId = "Tender Card";

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                field(No; No)
                {
                }
                field(Title; Title)
                {
                    Caption = 'Procurement Title';
                }
                field("Requisition No"; "Requisition No")
                {
                }
                field("Procurement Plan No"; "Procurement Plan No")
                {
                }
                field("Creation Date"; "Creation Date")
                {
                }
                field("User ID"; "User ID")
                {
                }
                field("Procurement Method"; "Procurement Method")
                {
                }
            }
        }
    }
}

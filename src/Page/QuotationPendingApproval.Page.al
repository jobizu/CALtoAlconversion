page 70069 "Quotation Pending Approval"
{
    Editable = false;
    Caption = 'New Quotation';
    SourceTable = "Procurement Request";
    SourceTableView = where("Process Type" = const(RFQ), Status = filter("Pending Approval"));
    PageType = List;
    CardPageId = Quotation;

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

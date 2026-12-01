page 70072 "Awarded Quotations"
{
    Editable = false;
    SourceTable = "Procurement Request";
    SourceTableView = where("Process Type" = const(RFQ), Status = filter(Released), "Quotation Pending Opening" = const(true), "Quotation Evaluation" = const(true), "Pending LPO?" = const(true), "Quotation Finished?" = const(false));
    PageType = List;
    CardPageId = "Awarded Quotation";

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

page 70140 "Archived RFPs"
{
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    SourceTable = "Procurement Request";
    SourceTableView = where("Process Type" = const(RFP), "Quotation Finished?" = filter(true));
    PageType = List;
    CardPageId = "RFP Card";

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

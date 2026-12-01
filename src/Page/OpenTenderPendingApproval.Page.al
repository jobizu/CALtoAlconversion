page 70143 "Open Tender Pending Approval"
{
    Editable = false;
    Caption = 'RFP Pending Approval';
    SourceTable = "Procurement Request";
    SourceTableView = where("Process Type" = const(Tender), Status = filter("Pending Approval"));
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

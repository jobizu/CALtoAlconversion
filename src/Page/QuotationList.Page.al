page 70025 "Quotation List"
{
    Editable = false;
    Caption = 'New Quotation';
    SourceTable = "Procurement Request";
    SourceTableView = where("Process Type" = const(RFQ), Status = filter(Open));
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

    trigger OnOpenPage()
    begin
        SETFILTER("User ID",USERID);
    end;
}

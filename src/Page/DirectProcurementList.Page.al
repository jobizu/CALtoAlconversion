page 70037 "Direct Procurement List"
{
    Editable = false;
    SourceTable = "Procurement Request";
    SourceTableView = where("Process Type" = const(Direct));
    PageType = List;
    CardPageId = "Direct RFQ";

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
            }
        }
    }

    trigger OnOpenPage()
    begin
        SETFILTER("User ID",USERID);
    end;
}

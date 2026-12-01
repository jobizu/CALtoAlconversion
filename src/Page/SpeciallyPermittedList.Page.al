page 70044 "Specially Permitted List"
{
    Editable = false;
    SourceTable = "Procurement Request";
    SourceTableView = where("Process Type" = const("Specially Permitted"));
    PageType = List;
    CardPageId = "Specially Permitted Procuremen";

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

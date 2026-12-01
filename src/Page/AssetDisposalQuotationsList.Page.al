page 70104 "Asset Disposal Quotations List"
{
    Editable = false;
    SourceTable = "Procurement Request";
    SourceTableView = where("Process Type" = const("Low Value"));
    PageType = List;
    CardPageId = "Asset Disposal Quotation";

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
                field("Return Date"; "Return Date")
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
}

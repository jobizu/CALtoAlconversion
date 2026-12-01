page 70081 "RFP Evaluation"
{
    Editable = false;
    SourceTable = "Procurement Request";
    SourceTableView = where("Process Type" = const(RFP), Status = filter(Released), "Evaluation Started?" = const(true), "Award Started" = const(false));
    PageType = List;
    CardPageId = "RFP Evaluation Card";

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
                field("Return Date"; "Return Date")
                {
                }
                field("Return Time"; "Return Time")
                {
                }
            }
        }
    }
}

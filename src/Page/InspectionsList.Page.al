page 70055 "Inspections List"
{
    SourceTable = "Inspection Header1";
    PageType = List;
    CardPageId = "Inspection Header";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Inspection No"; "Inspection No")
                {
                }
                field("Order No"; "Order No")
                {
                }
                field("Commitee Appointment No"; "Commitee Appointment No")
                {
                }
                field("Inspection Date"; "Inspection Date")
                {
                }
                field("Supplier Name"; "Supplier Name")
                {
                }
                field("No. Series"; "No. Series")
                {
                }
                field(Status; Status)
                {
                }
            }
        }
    }
}

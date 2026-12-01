page 70007 "Procurement Plan Listing"
{
    Editable = false;
    DeleteAllowed = false;
    SourceTable = "Procurement Plan 1";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                field("Plan Item No"; "Plan Item No")
                {
                }
                field("Procurement Type"; "Procurement Type")
                {
                }
                field("Item Description"; "Item Description")
                {
                }
                field(Quantity; Quantity)
                {
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                }
                field("Unit Cost"; "Unit Cost")
                {
                }
                field("Estimated Cost"; "Estimated Cost")
                {
                }
            }
        }
    }
}

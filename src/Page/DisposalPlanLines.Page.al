page 70109 "Disposal Plan Lines"
{
    SourceTable = "Disposal Plan Lines";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Type; Type)
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field("Description of Item"; "Description of Item")
                {
                }
                field("Unit of Issue"; "Unit of Issue")
                {
                }
                field(Quantity; Quantity)
                {
                }
                field("Date Of Purchase"; "Date Of Purchase")
                {
                }
                field("Purchase Unit Price"; "Purchase Unit Price")
                {
                }
                field("Total Purchase Price"; "Total Purchase Price")
                {
                }
                field("General Condition"; "General Condition")
                {
                }
                field("Disposal committee Recommend"; "Disposal committee Recommend")
                {
                    Visible = false;
                }
                field("Estimated current value"; "Estimated current value")
                {
                }
                field("Accounting Officer Decision"; "Accounting Officer Decision")
                {
                }
                field("Disposal Type"; "Disposal Type")
                {
                    Caption = 'Disposal Method';
                }
                field("Disposal Methods"; "Disposal Methods")
                {
                    Visible = false;
                }
            }
        }
    }
}

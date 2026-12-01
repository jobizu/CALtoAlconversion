page 51001 "Assign Inspection Team"
{
    SourceTable = "Goods & Services Inspection";
    SourceTableView = sorting("No.", "User ID") order(ascending) where(Decision = filter(" "));
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("User ID"; "User ID")
                {
                }
                field("Committee Role"; "Committee Role")
                {
                }
                field("No."; "No.")
                {
                    Editable = false;
                }
                field("Vendor Shipment No."; "Vendor Shipment No.")
                {
                }
                field("Vendor Invoice No."; "Vendor Invoice No.")
                {
                }
                field("Assigned By"; "Assigned By")
                {
                }
                field("Assignment Date-Time"; "Assignment Date-Time")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000009; Notes)
            {
            }
            systempart(Control1000000010; MyNotes)
            {
            }
            systempart(Control1000000011; Links)
            {
            }
        }
    }
}

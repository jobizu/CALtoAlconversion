page 51000 "Goods & Services Inspection"
{
    Editable = false;
    Caption = 'Goods & Services Inspection';
    SourceTable = "Goods & Services Inspection";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Document Type"; "Document Type")
                {
                }
                field("No."; "No.")
                {
                    Editable = false;
                }
                field("Vendor Shipment No."; "Vendor Shipment No.")
                {
                    Caption = 'Vendor Shipment No.';
                }
                field("Vendor Invoice No."; "Vendor Invoice No.")
                {
                }
                field("User ID"; "User ID")
                {
                }
                field("Committee Role"; "Committee Role")
                {
                }
                field(Decision; Decision)
                {
                    Editable = false;
                }
                field(Comments; Comments)
                {
                    Editable = false;
                }
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
                {
                }
                field("Buy-from Vendor Name"; "Buy-from Vendor Name")
                {
                }
                field("Date-Time Sent for Approval"; "Date-Time Sent for Approval")
                {
                    Editable = false;
                }
                field("Assigned By"; "Assigned By")
                {
                }
                field("Assignment Date-Time"; "Assignment Date-Time")
                {
                }
                field(Approved; Approved)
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

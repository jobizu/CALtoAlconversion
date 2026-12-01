page 56133 "ICT Inventory"
{
    SourceTable = "ICT Inventory";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group("Group")
            {
                Caption = 'General Details';
                field(Code; Code)
                {
                    Editable = false;
                }
                field("Sub-Type"; "Sub-Type")
                {
                    Visible = false;
                }
                field("Sub Type No."; "Sub Type No.")
                {
                    Visible = false;
                }
                field(Category; Category)
                {
                }
                field("ICT Asset Category"; "ICT Asset Category")
                {
                    Caption = 'ICT Sub Category';
                }
                field("Sub Type Description"; "Sub Type Description")
                {
                    Visible = false;
                }
                field(Manufacturer; Manufacturer)
                {
                }
                field(Model; Model)
                {
                }
                field(Description; Description)
                {
                }
                field("Location Code"; "Location Code")
                {
                    Visible = false;
                }
                field("Serial No."; "Serial No.")
                {
                }
                field("Tag No."; "Tag No.")
                {
                }
                field("Warranty Date"; "Warranty Date")
                {
                }
                field("Maintenance Vendor No."; "Maintenance Vendor No.")
                {
                    Visible = false;
                }
                field("Under Maintenance"; "Under Maintenance")
                {
                    Visible = false;
                }
                field("Current Assigned Employee"; "Current Assigned Employee")
                {
                }
                field("Current Assigned Division/Unit"; "Current Assigned Division/Unit")
                {
                    Caption = 'Department';
                }
                field("Leasing/Issuing"; "Leasing/Issuing")
                {
                }
                field("Shared Inventory"; "Shared Inventory")
                {
                }
                field(Blocked; Blocked)
                {
                }
                field("Has Expiry Date"; "Has Expiry Date")
                {
                }
                field("Expiry Date"; "Expiry Date")
                {
                }
                field(Status; Status)
                {
                }
            }
            group("Laptop & CPU")
            {
                Caption = 'Laptop & CPU';
                field("Operating System"; "Operating System")
                {
                }
                field(Processor; Processor)
                {
                }
                field("Hard Disk Type"; "Hard Disk Type")
                {
                }
                field("Hard Disk (GB)"; "Hard Disk (GB)")
                {
                }
                field("RAM (GB)"; "RAM (GB)")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control22; Outlook)
            {
            }
            systempart(Control23; Notes)
            {
            }
            systempart(Control24; MyNotes)
            {
            }
            systempart(Control25; Links)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Issuance Entries")
            {
                RunObject = page "ICT Issuance Entries";
                RunPageLink = Code = field(Code), Type = const(Issuance);
                Promoted = true;
                Image = ShipmentLines;
                PromotedCategory = Category4;
            }
            action("Movement Entries")
            {
                RunObject = page "ICT Issuance Entries";
                RunPageLink = Code = field(Code), Type = const(Movement);
                Promoted = true;
                PromotedIsBig = true;
                Image = ViewDocumentLine;
                PromotedCategory = Category4;
            }
            action("Helpdesk entries")
            {
                RunObject = page "ICT Helpdesk History List";
                RunPageLink = "ICT Inventory" = field(Code);
            }
        }
    }
}

page 75028 "Procurement Categories"
{
    SourceTable = "Procurement Category";
    SourceTableView = where(Blocked = const(false));
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Procurement Type"; "Procurement Type")
                {
                }
                field("Preferred Vendor Cluster"; "Preferred Vendor Cluster")
                {
                }
                field("Applicable Location"; "Applicable Location")
                {
                }
                field("Specific Responsibility Center"; "Specific Responsibility Center")
                {
                }
                field("Responsibility Center Type"; "Responsibility Center Type")
                {
                }
                field("Responsibility Center Code"; "Responsibility Center Code")
                {
                }
                field("Category Type"; "Category Type")
                {
                }
                field(Blocked; Blocked)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control14; Outlook)
            {
            }
            systempart(Control15; Notes)
            {
            }
            systempart(Control16; MyNotes)
            {
            }
            systempart(Control17; Links)
            {
            }
            // TODO: chart part not supported in AL: Q5402-01
            // TODO: chart part not supported in AL: Q9150-01
        }
    }

    actions
    {
        area(Navigation)
        {
            action(Products)
            {
                RunObject = page "Procurement Category Product";
                RunPageLink = "Category ID" = field(Code);
                Promoted = true;
                Image = Item;
                PromotedCategory = Process;
            }
            action("Registered Vendors")
            {
                RunObject = page "Vendor List";
                Promoted = true;
                Image = Vendor;
                PromotedCategory = Process;
            }
            action("Specific Category Requirement")
            {
                RunObject = page "RFI Category Requirement";
                RunPageLink = "Category ID" = field(Code);
                Promoted = true;
                Image = ServiceAccessories;
                PromotedCategory = Process;
            }
            action("Procurement Planning")
            {
                RunObject = page "Procurement Plan Lines";
                RunPageLink = "Planning Category" = field(Code);
                Promoted = true;
                Image = AbsenceCategory;
                PromotedCategory = Process;
            }
            action("Invitation For Prequalification")
            {
                RunObject = page "Request For Information";
                Promoted = true;
                Image = Info;
                PromotedCategory = Category4;
            }
            action("Invitation For Supply")
            {
                RunObject = page "Draft Invitation For Supply";
                Promoted = true;
                Image = InwardEntry;
                PromotedCategory = Category4;
            }
        }
    }
}

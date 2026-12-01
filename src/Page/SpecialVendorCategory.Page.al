page 75031 "Special Vendor Category"
{
    SourceTable = "Special Vendor Category";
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
                field("Vendor Group"; "Vendor Group")
                {
                }
                field("Vendor Type"; "Vendor Type")
                {
                }
                field("Default Certifiying Agency"; "Default Certifiying Agency")
                {
                }
                field("Certifiying Agency URL"; "Certifiying Agency URL")
                {
                }
                field("No of Active Vendors"; "No of Active Vendors")
                {
                }
                field(Blocked; Blocked)
                {
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action12)
            {
                action(Vendors)
                {
                    RunObject = page "Vendor List";
                    RunPageLink = "Current Vendor Class" = field(Code);
                    Promoted = true;
                    Image = Vendor;
                    PromotedCategory = Process;
                }
            }
        }
    }
}

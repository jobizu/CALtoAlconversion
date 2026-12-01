page 75083 "Company Size Code"
{
    SourceTable = "Company Size Code";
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
                field("Min No. Of Employees"; "Min No. Of Employees")
                {
                }
                field("Max No. Of Employees"; "Max No. Of Employees")
                {
                }
                field("No. of Vendors"; "No. of Vendors")
                {
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action10)
            {
                Caption = 'Company Size';
                Image = IndustryGroups;
                action(Vendors)
                {
                    RunObject = page "Vendor List";
                    RunPageLink = "Company Size" = field(Code);
                    Promoted = true;
                    Image = Vendor;
                    PromotedCategory = Process;
                }
            }
        }
    }
}

page 75022 "Business Types"
{
    SourceTable = "Business Types";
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
                field(Blocked; Blocked)
                {
                }
                field("Ownership Type"; "Ownership Type")
                {
                }
                field("No. of Active Vendors"; "No. of Active Vendors")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control9; Outlook)
            {
            }
            systempart(Control10; Notes)
            {
            }
            systempart(Control11; MyNotes)
            {
            }
            systempart(Control12; Links)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action14)
            {
                action(Vendors)
                {
                    RunObject = page "Vendor List";
                    RunPageLink = "Business Type" = field(Code);
                    Promoted = true;
                    Image = Vendor;
                    PromotedCategory = Process;
                }
            }
        }
    }
}

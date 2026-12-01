page 75111 "Procurement Committee Types"
{
    SourceTable = "Procurement Committee Types";
    PageType = List;
    CardPageId = "Procurement Comm Types Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Committee Type"; "Committee Type")
                {
                }
                field("Title of Appointing Officer"; "Title of Appointing Officer")
                {
                }
                field("Non-Staff Allowed"; "Non-Staff Allowed")
                {
                }
                field("Min. No. of Members"; "Min. No. of Members")
                {
                }
                field("Mandate Type"; "Mandate Type")
                {
                }
                field(Description; Description)
                {
                }
                field("No. of Appointments Made"; "No. of Appointments Made")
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
            group(Action9)
            {
                action("Procurement Committe Composition")
                {
                    RunObject = page "Procurement Comm Composition";
                    RunPageLink = "Committee Type" = field("Committee Type");
                    Promoted = true;
                    Image = TeamSales;
                    PromotedCategory = Process;
                }
                action("Procurement Committee Function")
                {
                    RunObject = page "Procurement Committee Function";
                    RunPageLink = "Committee Type" = field("Committee Type");
                    Promoted = true;
                    Image = WorkCenterLoad;
                    PromotedCategory = Process;
                }
            }
        }
    }
}

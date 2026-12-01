page 75026 "Procurement Activity Code"
{
    SourceTable = "Procurement Activity Code";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Activity Code"; "Activity Code")
                {
                }
                field(Description; Description)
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
            action("Procurement Plan Schedule")
            {
                RunObject = page "PP Purchase Activity Schedule";
                RunPageLink = "Activity Code" = field("Activity Code");
                Promoted = true;
                Image = Planning;
                PromotedCategory = Process;
            }
        }
    }
}

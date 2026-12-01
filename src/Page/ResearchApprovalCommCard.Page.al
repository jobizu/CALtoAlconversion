page 65028 "Research Approval Comm Card"
{
    SourceTable = "Research Approval Committee";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Contact  ID"; "Contact  ID")
                {
                }
                field(Name; Name)
                {
                }
                field("Core Mandate"; "Core Mandate")
                {
                }
                field("No of Research Submissions"; "No of Research Submissions")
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
                action("GFO Approval Comm Entry List")
                {
                    RunObject = page "GFO Approval Comm Entry List";
                    RunPageLink = "RAC ID" = field("Contact  ID");
                }
            }
        }
    }
}

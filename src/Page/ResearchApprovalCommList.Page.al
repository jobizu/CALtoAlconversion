page 65027 "Research Approval Comm List"
{
    Editable = false;
    SourceTable = "Research Approval Committee";
    PageType = List;
    CardPageId = "Research Approval Comm Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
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
            group(Action8)
            {
                action("GFO Approval Comm Entry List")
                {
                    RunObject = page "GFO Approval Comm Entry List";
                    RunPageLink = "RAC ID" = field("Contact  ID");
                    Promoted = true;
                    Image = Approvals;
                    PromotedCategory = Process;
                }
                action("Contact Card")
                {
                    RunObject = page "Contact Card";
                    RunPageLink = "No." = field("Contact  ID");
                    Promoted = true;
                    Image = ContactPerson;
                    PromotedCategory = Process;
                }
                action("Research Submissions")
                {
                    Promoted = true;
                    Image = Post;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        MESSAGE('Test');
                    end;
                }
            }
        }
    }
}

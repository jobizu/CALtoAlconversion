page 65033 "Grant Types List"
{
    SourceTable = "Grant Types";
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
                field(Type; Type)
                {
                }
            }
        }
    }

    actions
    {
        area(Creation)
        {
            group(Action7)
            {
                action("Funding Sources")
                {
                    RunObject = page "Funding Source List";
                    RunPageLink = Code = field(Code);
                    Promoted = true;
                    Image = ResourceCost;
                    PromotedCategory = Process;
                }
                action("Grants Profile")
                {
                    Promoted = true;
                    Image = GiroPlus;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        MESSAGE('Testing %1');
                    end;
                }
                action("Projects Profile")
                {
                    RunObject = page "Job List";
                    RunPageLink = "Grant Type" = field(Code);
                    Promoted = true;
                    Image = Job;
                    PromotedCategory = Process;
                }
                action(Statistics)
                {
                }
            }
        }
    }
}

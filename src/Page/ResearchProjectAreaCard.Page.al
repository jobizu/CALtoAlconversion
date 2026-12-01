page 65011 "Research Project Area Card"
{
    SourceTable = "Research Project Area";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Research Program ID"; "Research Program ID")
                {
                    Editable = false;
                }
                field(Code; Code)
                {
                }
                field("Program Name"; "Program Name")
                {
                    Editable = false;
                }
                field("Project Area Description"; "Project Area Description")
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
                action("Grants Profile")
                {
                }
                action("Projects Profile")
                {
                    RunObject = page "Job List";
                    RunPageLink = "Research Project Area" = field(Code);
                }
                action(Statistics)
                {
                }
            }
        }
    }
}

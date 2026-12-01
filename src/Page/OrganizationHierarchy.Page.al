page 80023 "Organization Hierarchy"
{
    SourceTable = "Organization Hierarchy";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Level; Level)
                {
                }
                field(Description; Description)
                {
                }
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action("Organization Units")
            {
                RunObject = page "Organizational Units  List";
                RunPageLink = "Hierarchical  Level ID" = field(Level);
                Promoted = true;
                Image = Hierarchy;
            }
        }
    }
}

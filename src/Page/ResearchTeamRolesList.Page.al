page 65036 "Research Team Roles List"
{
    SourceTable = "Research Team Roles";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Role ID"; "Role ID")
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
}

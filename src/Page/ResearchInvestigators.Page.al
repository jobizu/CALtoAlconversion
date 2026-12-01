page 65071 "Research Investigators"
{
    Editable = false;
    SourceTable = "Project Research Team";
    SourceTableView = where("Primary Role" = const('PI'));
    PageType = List;
    CardPageId = "Project Research Team Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Job No"; "Job No")
                {
                }
                field("Project Name"; "Project Name")
                {
                }
                field("Researcher ID"; "Researcher ID")
                {
                }
                field(Name; Name)
                {
                }
                field("Primary Role"; "Primary Role")
                {
                }
                field("Role Description"; "Role Description")
                {
                }
            }
        }
    }
}

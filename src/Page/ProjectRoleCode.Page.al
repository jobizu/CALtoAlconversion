page 75102 "Project Role Code"
{
    SourceTable = "Project Role Code";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Project Role Code"; "Project Role Code")
                {
                }
                field("Title/Designation Description"; "Title/Designation Description")
                {
                }
                field(Blocked; Blocked)
                {
                }
            }
        }
    }
}

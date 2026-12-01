page 69232 "Leave Planner List"
{
    SourceTable = "HR Leave Planner Header";
    PageType = List;
    CardPageId = "Leave Planner Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Application Code"; "Application Code")
                {
                }
                field("Employee No"; "Employee No")
                {
                }
                field(Names; Names)
                {
                }
                field("Job Tittle"; "Job Tittle")
                {
                }
            }
        }
    }
}

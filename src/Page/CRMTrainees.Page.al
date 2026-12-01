page 69519 "CRM Trainees"
{
    SourceTable = "CRM Traineees";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Member No"; "Member No")
                {
                }
                field("Member Name"; "Member Name")
                {
                }
                field("Member ID No"; "Member ID No")
                {
                }
                field("Member Phone No"; "Member Phone No")
                {
                }
                field(Attended; Attended)
                {
                }
            }
        }
    }
}

page 55009 "Board Meeting Attendance"
{
    SourceTable = "Board Meeting Attendance";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Meeting Code"; "Meeting Code")
                {
                    Visible = false;
                }
                field("Meeting Name"; "Meeting Name")
                {
                    Visible = false;
                }
                field("Commitee No"; "Commitee No")
                {
                    Visible = false;
                }
                field("Member No"; "Member No")
                {
                }
                field("Member Name"; "Member Name")
                {
                }
                field(Email; Email)
                {
                }
                field("Committee  Name"; "Committee  Name")
                {
                    Visible = false;
                }
                field("Meeting Date"; "Meeting Date")
                {
                    Visible = false;
                }
                field(Venue; Venue)
                {
                    Visible = false;
                }
                field(Attendance; Attendance)
                {
                }
            }
        }
    }
}

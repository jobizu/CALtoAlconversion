page 55024 "Board Meeting In-Attendance"
{
    SourceTable = "Board Meeting In Attendance1";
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
                    Visible = false;
                }
                field("Member Name"; "Member Name")
                {
                    Caption = 'Name';
                    Editable = true;
                }
                field("Committee  Name"; "Committee  Name")
                {
                    Caption = 'Designation';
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
                    Visible = false;
                }
            }
        }
    }
}

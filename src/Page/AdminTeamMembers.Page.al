page 65092 "Admin Team Members"
{
    Caption = 'Admin Team Members';
    SourceTable = "AdminTeam Members";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field("Admin Code"; "Admin Code")
                {
                }
                field("Admin Name"; "Admin Name")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = false;
            }
        }
    }
}

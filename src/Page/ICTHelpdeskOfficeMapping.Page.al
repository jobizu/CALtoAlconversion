page 56115 "ICT Helpdesk Office Mapping"
{
    SourceTable = "ICT Officers Category Mapping";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(UserName; UserName)
                {
                }
                field("Help Desk Category"; "Help Desk Category")
                {
                }
                field("Region Code"; "Region Code")
                {
                }
                field("Region Name"; "Region Name")
                {
                }
                field("User Feedbback Duration"; "User Feedbback Duration")
                {
                }
                field("Assined Issue Duration"; "Assined Issue Duration")
                {
                }
            }
        }
    }
}

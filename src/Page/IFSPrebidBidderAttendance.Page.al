page 75137 "IFS Prebid Bidder Attendance"
{
    SourceTable = "IFS Prebid Bidder Attendance";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Prebid Register ID"; "Prebid Register ID")
                {
                }
                field("IFS Code"; "IFS Code")
                {
                }
                field("Bidder No"; "Bidder No")
                {
                }
                field("Representative Name"; "Representative Name")
                {
                }
                field("Representative Email"; "Representative Email")
                {
                }
                field("Representative Tel No"; "Representative Tel No")
                {
                }
                field("Date/Time Notified"; "Date/Time Notified")
                {
                }
                field("Line No."; "Line No.")
                {
                }
                field(Designation; Designation)
                {
                }
            }
        }
    }
}

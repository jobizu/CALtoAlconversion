page 75136 "IFS Prebid Register Line"
{
    SourceTable = "IFS Prebid Register Line";
    PageType = ListPart;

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
                field("Name of Participating Bidder"; "Name of Participating Bidder")
                {
                }
                field("Primary Email"; "Primary Email")
                {
                }
                field("No. of Representatives"; "No. of Representatives")
                {
                }
                field(Notified; Notified)
                {
                }
                field("Date/Time Notified"; "Date/Time Notified")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Line)
            {
                action(Representative)
                {
                    RunObject = page "IFS Prebid Bidder Attendance";
                    RunPageLink = "Prebid Register ID" = field("Prebid Register ID"), "IFS Code" = field("IFS Code"), "Bidder No" = field("Bidder No");
                }
            }
        }
    }
}

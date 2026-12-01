page 75156 "Bid Opening Register Line"
{
    SourceTable = "Bid Opening Register Line";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("IFS Code"; "IFS Code")
                {
                }
                field("Bidder Name"; "Bidder Name")
                {
                }
                field("Bid No."; "Bid No.")
                {
                }
                field("External Bid Reference No"; "External Bid Reference No")
                {
                }
                field("Valid Bid Security Provided"; "Valid Bid Security Provided")
                {
                }
                field("Bid Security Issuer"; "Bid Security Issuer")
                {
                }
                field("Bid Security Amount (LCY)"; "Bid Security Amount (LCY)")
                {
                }
                field("Bid Security Amount Pass"; "Bid Security Amount Pass")
                {
                }
                field("Total Tender Price (LCY)"; "Total Tender Price (LCY)")
                {
                }
                field("Complete Bid Doc Submitted"; "Complete Bid Doc Submitted")
                {
                }
                field("Late Bid"; "Late Bid")
                {
                }
                field("Late Bid Submission Time"; "Late Bid Submission Time")
                {
                }
                field("Bid Withdrawal Notice No."; "Bid Withdrawal Notice No.")
                {
                }
                field("Bid Modification Notice No."; "Bid Modification Notice No.")
                {
                }
                field("Bid Withdrawal Exists"; "Bid Withdrawal Exists")
                {
                }
                field("Bid Modification Exists"; "Bid Modification Exists")
                {
                }
                field("Final Bid Opening Result"; "Final Bid Opening Result")
                {
                }
                field("Tender Opening Com Remarks"; "Tender Opening Com Remarks")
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
            group(Action27)
            {
                Caption = 'Line';
                action("Bidder Attendance")
                {
                    RunObject = page "Bid Opening Bidder Attendance";
                    RunPageLink = Code = field(Code), "IFS Code" = field("IFS Code"), "Vendor No." = field("Vendor No.");
                }
                action("Technical Attachments")
                {
                    RunObject = page "Bid Filed Document";
                    Caption = 'Attachments';
                    RunPageLink = "Vendor No" = field("Vendor No.");
                    Promoted = true;
                    Image = Documents;
                    PromotedCategory = Category4;
                }
            }
        }
    }
}

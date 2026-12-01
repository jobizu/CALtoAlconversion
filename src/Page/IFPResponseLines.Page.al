page 75340 "IFP Response Lines"
{
    SourceTable = "RFI Response";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Vendor Name"; "Vendor Name")
                {
                }
                field("RFI Document No."; "RFI Document No.")
                {
                }
                field("Vendor Representative Name"; "Vendor Representative Name")
                {
                }
                field("Vendor Repr Designation"; "Vendor Repr Designation")
                {
                }
                field("Vendor Address"; "Vendor Address")
                {
                }
                field("Vendor Address 2"; "Vendor Address 2")
                {
                }
                field(City; City)
                {
                }
                field("Phone No."; "Phone No.")
                {
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                }
                field("Post Code"; "Post Code")
                {
                }
                field(County; County)
                {
                }
                field("E-Mail"; "E-Mail")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("IFR Lines")
            {
                RunObject = page "IFP Response Line Requirement";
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

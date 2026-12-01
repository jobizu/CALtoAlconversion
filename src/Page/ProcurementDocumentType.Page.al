page 75014 "Procurement Document Type"
{
    SourceTable = "Procurement Document Type";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Document Class"; "Document Class")
                {
                }
                field("Document Category"; "Document Category")
                {
                }
                field("Track Certificate Expiry"; "Track Certificate Expiry")
                {
                }
                field("Issuing Agency Code"; "Issuing Agency Code")
                {
                }
                field("Local Verification URL"; "Local Verification URL")
                {
                }
                field("Special Group Requirement"; "Special Group Requirement")
                {
                }
                field("No. of Filed RFI-Response"; "No. of Filed RFI-Response")
                {
                }
                field("No. of Filed Bid Response"; "No. of Filed Bid Response")
                {
                }
                field(Blocked; Blocked)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control12; Outlook)
            {
            }
            systempart(Control13; Notes)
            {
            }
            systempart(Control14; MyNotes)
            {
            }
            systempart(Control15; Links)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Vendor Registration Document")
            {
                RunObject = page "Vendor Registration Document";
                RunPageLink = Code = field(Code);
                Promoted = true;
                Visible = false;
                Image = RegisteredDocs;
                PromotedCategory = Process;
            }
        }
    }
}

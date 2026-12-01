page 75140 "Bid Key Staff"
{
    SourceTable = "Bid Key Staff";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Document Type"; "Document Type")
                {
                }
                field("No."; "No.")
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Staff No."; "Staff No.")
                {
                }
                field("Staff Name"; "Staff Name")
                {
                }
                field(Nationality; Nationality)
                {
                }
                field("Proposed Project Role ID"; "Proposed Project Role ID")
                {
                }
                field("Required Project Role"; "Required Project Role")
                {
                }
                field("Staff Category"; "Staff Category")
                {
                }
                field(Profession; Profession)
                {
                }
                field("Date of Birth"; "Date of Birth")
                {
                }
                field("Years with Firm"; "Years with Firm")
                {
                }
                field("Phone No."; "Phone No.")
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
        area(Navigation)
        {
            group(Action18)
            {
                action("Bid Key Staff Qualification")
                {
                    RunObject = page "Bid Key Staff Qualification";
                    RunPageLink = "Staff No." = field("Staff No.");
                    Promoted = true;
                    Image = QualificationOverview;
                    PromotedCategory = Process;
                }
                action("Bid Key Staff Experience")
                {
                    RunObject = page "Bid Key Staff Experience";
                    RunPageLink = "Staff No." = field("Staff No.");
                    Promoted = true;
                    Image = FileContract;
                    PromotedCategory = Process;
                }
            }
        }
    }
}

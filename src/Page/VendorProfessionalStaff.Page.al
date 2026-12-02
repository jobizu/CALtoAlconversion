page 75037 "Vendor Professional Staff"
{
    SourceTable = "Vendor Professional Staff";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Entry No."; "Entry No.")
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Staff Name"; "Staff Name")
                {
                }
                field(Proffesion; Proffesion)
                {
                }
                field("Current Designation"; "Current Designation")
                {
                }
                field("Address 2"; "Address 2")
                {
                }
                field(City; City)
                {
                }
                field("Phone No."; "Phone No.")
                {
                }
                field(Nationality; Nationality)
                {
                }
                field("Citizenship Type"; "Citizenship Type")
                {
                }
                field("Date of Birth"; "Date of Birth")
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
                field(Blocked; Blocked)
                {
                }
                field("No. Series"; "No. Series")
                {
                }
                field("Joining Date"; "Joining Date")
                {
                }
                field("Years With the Firm"; "Years With the Firm")
                {
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Vendor Staff Qualification")
            {
                Promoted = true;
                Image = QualificationOverview;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    LinkedRec: Record "Vendor Staff Qualification";
                begin
                    LinkedRec.SetRange("Staff ID", Format(Rec."Entry No."));
                    Page.Run(Page::"Vendor Staff Qualification", LinkedRec);
                end;
            }
            action("Vendor Staff Experience")
            {
                Promoted = true;
                Image = Skills;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    LinkedRec: Record "Vendor Staff Experience";
                begin
                    LinkedRec.SetRange("Staff ID", Format(Rec."Entry No."));
                    Page.Run(Page::"Vendor Staff Experience", LinkedRec);
                end;
            }
            action("Vendor Staff Employment")
            {
                Promoted = true;
                Image = EmployeeAgreement;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    LinkedRec: Record "Vendor Staff Employment";
                begin
                    LinkedRec.SetRange("Staff ID", Format(Rec."Entry No."));
                    Page.Run(Page::"Vendor Staff Employment", LinkedRec);
                end;
            }
        }
    }
}

page 75158 "Bid Opening Tender Committee"
{
    SourceTable = "Bid Opening Tender Committee";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Document No."; "Document No.")
                {
                }
                field("Line No"; "Line No")
                {
                }
                field("Appointed Bid Opening Com"; "Appointed Bid Opening Com")
                {
                }
                field("Role Type"; "Role Type")
                {
                }
                field("Member No."; "Member No.")
                {
                }
                field("Member Name"; "Member Name")
                {
                }
                field(Designation; Designation)
                {
                    Visible = false;
                }
                field("ID/Passport No"; "ID/Passport No")
                {
                    Visible = false;
                }
                field("Tax Registration (PIN) No."; "Tax Registration (PIN) No.")
                {
                    Visible = false;
                }
                field(Email; Email)
                {
                }
                field("Telephone No."; "Telephone No.")
                {
                    Visible = false;
                }
                field("Staff  No."; "Staff  No.")
                {
                    Visible = false;
                }
                field("IFS Code"; "IFS Code")
                {
                    Visible = false;
                }
                field("Nominated Bid Opening"; "Nominated Bid Opening")
                {
                }
            }
        }
    }
}

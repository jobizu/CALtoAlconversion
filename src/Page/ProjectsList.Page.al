page 65077 "Projects List"
{
    Editable = false;
    Caption = 'Project  Funding Contracts';
    SourceTable = "Project Contract Header";
    PageType = List;
    CardPageId = "Project Contract Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Project Contract No"; "Project Contract No")
                {
                }
                field("Grant Application ID"; "Grant Application ID")
                {
                }
                field("Primary Contract Customer No"; "Primary Contract Customer No")
                {
                }
                field("Contact No."; "Contact No.")
                {
                }
                field(Name; Name)
                {
                }
                field(Address; Address)
                {
                }
                field("Address 2"; "Address 2")
                {
                }
                field("Post Code"; "Post Code")
                {
                }
                field(City; City)
                {
                }
                field(Contact; Contact)
                {
                }
                field("Phone No."; "Phone No.")
                {
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                }
                field("Principal Investigator"; "Principal Investigator")
                {
                }
                field("Grant Administrator"; "Grant Administrator")
                {
                }
                field("Award Type"; "Award Type")
                {
                }
                field("Primary Funding Sponsor ID"; "Primary Funding Sponsor ID")
                {
                }
                field("Primary Sponsor Name"; "Primary Sponsor Name")
                {
                }
                field("Contract Start Date"; "Contract Start Date")
                {
                }
                field("Contract End Date"; "Contract End Date")
                {
                }
                field("Contract Status"; "Contract Status")
                {
                }
                field("Approval Status"; "Approval Status")
                {
                }
            }
        }
    }
}

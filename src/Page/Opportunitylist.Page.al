page 69503 "Opportunity list."
{
    Editable = false;
    DeleteAllowed = false;
    SourceTable = "Lead Management";
    PageType = List;
    CardPageId = "Opportunity card.";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("No."; "No.")
                {
                }
                field(Name; Name)
                {
                }
                field("Search Name"; "Search Name")
                {
                }
                field(Address; Address)
                {
                }
                field(City; City)
                {
                }
                field("Phone No."; "Phone No.")
                {
                }
                field("Salesperson Code"; "Salesperson Code")
                {
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                }
                field(Comment; Comment)
                {
                }
                field(status; status)
                {
                }
                field("Lead Type"; "Lead Type")
                {
                }
                field("member no"; "member no")
                {
                }
            }
        }
    }
}

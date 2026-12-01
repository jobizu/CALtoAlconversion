page 69512 "Potential Opportunity list"
{
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    SourceTable = "Lead Management";
    SourceTableView = where(status = const(Opportunity));
    PageType = List;
    CardPageId = "Potential Opportunity Card";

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
                field("Lead Status"; "Lead Status")
                {
                    Editable = false;
                }
            }
        }
    }
}

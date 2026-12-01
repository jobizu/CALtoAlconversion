page 56035 "Complaints Listing"
{
    DeleteAllowed = false;
    SourceTable = "Complaints Table";
    PageType = List;
    CardPageId = "Complaints Card Page";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Complain ID"; "Complain ID")
                {
                }
                field("Complaint Type"; "Complaint Type")
                {
                }
                field("Complainant Name"; "Complainant Name")
                {
                }
                field("Complainant Phone No"; "Complainant Phone No")
                {
                }
                field(Category; Category)
                {
                }
                field(Date; Date)
                {
                }
                field("Investigating Officer"; "Investigating Officer")
                {
                }
                field("Investigating officer  Name"; "Investigating officer  Name")
                {
                }
                field(Description; Description)
                {
                }
                field("Action"; Action)
                {
                }
                field(Responsiblity; Responsiblity)
                {
                }
                field(Status; Status)
                {
                }
                field("Expected Resolution Date"; "Expected Resolution Date")
                {
                }
                field("Actual Resolution Date"; "Actual Resolution Date")
                {
                }
                field("No. Series"; "No. Series")
                {
                }
                field("Date Created"; "Date Created")
                {
                }
                field("Time Created"; "Time Created")
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Case file No"; "Case file No")
                {
                }
                field("Case description"; "Case description")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control24; Outlook)
            {
            }
            systempart(Control25; Notes)
            {
            }
            systempart(Control26; Links)
            {
            }
        }
    }
}

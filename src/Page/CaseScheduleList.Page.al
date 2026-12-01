page 56039 "Case Schedule List"
{
    SourceTable = "Document registration";
    SourceTableView = where("Court Date" = filter(<> ''));
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Case ID"; "Case ID")
                {
                }
                field("Court Date"; "Court Date")
                {
                }
                field("Case Title"; "Case Title")
                {
                }
                field("Accused Name"; "Accused Name")
                {
                }
                field("Assigned Investigator"; "Assigned Investigator")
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
                field("No. Series"; "No. Series")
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
            systempart(Control14; Links)
            {
            }
        }
    }
}

page 56147 "Helpdesk request List"
{
    Editable = false;
    SourceTable = "ICT Helpdesk";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Job No."; "Job No.")
                {
                }
                field("HelpDesk Category"; "HelpDesk Category")
                {
                }
                field("Description of the issue"; "Description of the issue")
                {
                }
                field("ICT Inventory"; "ICT Inventory")
                {
                }
                field("ICT Inventory Name"; "ICT Inventory Name")
                {
                }
                field(Status; Status)
                {
                }
                field("Assigned To"; "Assigned To")
                {
                }
                field("Assigned Date"; "Assigned Date")
                {
                }
                field("Assigned Time"; "Assigned Time")
                {
                }
                field("Requesting Officer"; "Requesting Officer")
                {
                }
                field("Requesting Officer Name"; "Requesting Officer Name")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control9; Outlook)
            {
            }
            systempart(Control10; Notes)
            {
            }
            systempart(Control11; MyNotes)
            {
            }
            systempart(Control12; Links)
            {
            }
        }
    }
}

page 56071 "ICT Helpdesk Assign List"
{
    Caption = 'ICT Helpdesk Status';
    SourceTable = "ICT Helpdesk";
    SourceTableView = where(Status = filter(Assigned));
    PageType = List;
    CardPageId = "ICT Helpdesk Assign";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Job No."; "Job No.")
                {
                }
                field("Requesting Officer"; "Requesting Officer")
                {
                }
                field("Requesting Officer Name"; "Requesting Officer Name")
                {
                }
                field("Request Date"; "Request Date")
                {
                }
                field("Request Time"; "Request Time")
                {
                }
                field(Email; Email)
                {
                }
                field("Physical Station"; "Physical Station")
                {
                }
                field("Nature of Service"; "Nature of Service")
                {
                }
                field("Assigned To"; "Assigned To")
                {
                }
                field("Attended By"; "Attended By")
                {
                }
                field(Status; Status)
                {
                }
            }
        }
    }
}

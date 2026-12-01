page 56073 "ICT Helpdesk History List"
{
    Caption = 'ICT Helpdesk History';
    SourceTable = "ICT Helpdesk";
    SourceTableView = where(Status = const(Closed));
    PageType = List;
    CardPageId = "ICT Helpdesk Historyyy";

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
                field("Employee No"; "Employee No")
                {
                }
            }
        }
    }
}

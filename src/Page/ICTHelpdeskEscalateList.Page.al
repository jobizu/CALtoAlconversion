page 56118 "ICT Helpdesk Escalate List"
{
    Caption = 'ICT Helpdesk Attend';
    SourceTable = "ICT Helpdesk";
    SourceTableView = where(Status = filter(Escalated));
    PageType = List;
    CardPageId = "ICT Helpdesk Escalated";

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

    trigger OnOpenPage()
    begin
        SETFILTER("Assigned To",UPPERCASE(USERID));
    end;
}

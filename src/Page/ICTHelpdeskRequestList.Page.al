page 56070 "ICT Helpdesk Request List"
{
    SourceTable = "ICT Helpdesk";
    SourceTableView = where(Status = const(Open));
    PageType = List;
    CardPageId = "ICT Helpdesk Request";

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
                field("ICT Issue Category"; "ICT Issue Category")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        //SETFILTER("Requesting Officer",UPPERCASE(USERID));
        SETRANGE("Requesting Officer",UPPERCASE(USERID));
        FILTERGROUP(0);
    end;
}

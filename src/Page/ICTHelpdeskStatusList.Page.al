page 56074 "ICT Helpdesk Status List"
{
    Caption = 'ICT Helpdesk Status';
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    SourceTable = "ICT Helpdesk";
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
            }
        }
    }

    trigger OnOpenPage()
    begin
        //SETFILTER("Requesting Officer",UPPERCASE(USERID));
        SETFILTER(Status,'<>%1',Status::" ");
    end;

    trigger OnAfterGetRecord()
    begin
        SETFILTER(Status,'<>%1',Status::" ");
    end;

    trigger OnAfterGetCurrRecord()
    begin
        SETFILTER(Status,'<>%1',Status::" ");
    end;
}

page 56217 "Helpdesk Requisition Allocatio"
{
    Caption = 'Helpdesk Requisition Allocation';
    SourceTable = "ICT Helpdesk";
    SourceTableView = where(Status = filter(Pending));
    PageType = List;
    CardPageId = "ICT HelpdeskAllocation";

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

    actions
    {
        area(Processing)
        {
            action(Print)
            {
                Promoted = true;
                Image = Print;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    SETFILTER("Job No.","Job No.");
                    REPORT.RUN(56238,TRUE,TRUE,Rec);
                end;
            }
            action(Resolve)
            {
                Promoted = true;
                Image = Close;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    TESTFIELD("Action Taken");
                    IF CONFIRM('Are you sure you want to Close the ICT helpdesk issue?') =TRUE THEN
                    BEGIN
                      "Attended Date":=TODAY;
                      "Attended By":=UPPERCASE(USERID);
                      "Attended Time":=TIME;
                      Status:=Status::Resolved;
                      MODIFY;
                    END;
                end;
            }
            action(Escalate)
            {
                Promoted = true;
                Image = Forecast;
                PromotedCategory = Process;
            }
            action("Assign Task")
            {
                Promoted = true;
                Image = Forecast;
                PromotedCategory = Process;
            }
        }
    }
}

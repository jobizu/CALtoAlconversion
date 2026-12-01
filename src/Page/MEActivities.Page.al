page 59060 "M&E  Activities"
{
    Caption = 'Activities';
    SourceTable = "Finance Cue";
    PageType = CardPart;
    RefreshOnActivate = true;

    layout
    {
        area(Content)
        {
            cuegroup(Control33)
            {
                Caption = 'Document Approvals';
                field("Requests to Approve"; ApprovalsCue."Requests to Approve")
                {
                    DrillDownPageId = "Requests to Approve";
                }
                field("Requests Sent for Approval"; ApprovalsCue."Requests Sent for Approval")
                {
                    DrillDownPageId = "Approval Entries";
                }
            }
            cuegroup(Control2)
            {
                Caption = 'Incoming Documents';
                field("New Incoming Documents"; "New Incoming Documents")
                {
                    ToolTip = 'Specifies the number of new incoming documents in the company. The documents are filtered by today''s date.';
                    ApplicationArea = Basic, Suite;
                    DrillDownPageId = "Incoming Documents";
                }
                field("Approved Incoming Documents"; "Approved Incoming Documents")
                {
                    ToolTip = 'Specifies the number of approved incoming documents in the company. The documents are filtered by today''s date.';
                    ApplicationArea = Suite;
                    DrillDownPageId = "Incoming Documents";
                }
                actions
                {
                    action(CheckForOCR)
                    {
                        RunObject = codeunit "OCR - Receive from Service";
                        Caption = 'Receive from OCR Service';
                        ToolTip = 'Process new incoming electronic documents that have been created by the OCR service and that you can convert to, for example, purchase invoices.';
                        ApplicationArea = Basic, Suite;
                        Visible = ShowCheckForOCR;
                        RunPageMode = View;
                    }
                }
            }
        }
    }

    var
        OCRServiceMgt: Codeunit "OCR Service Mgt.";
        ShowCheckForOCR: Boolean;

    var
        ApprovalsCue: Record "Approvals Activities Cue";

    trigger OnOpenPage()
    begin
        ApprovalsCue.Reset();
        if not ApprovalsCue.Get() then begin
            ApprovalsCue.Init();
            ApprovalsCue.Insert();
        end;
        ApprovalsCue.SetRange("User ID Filter", UserId());
        ApprovalsCue.CalcFields("Requests to Approve", "Requests Sent for Approval");
        RESET;
        IF NOT GET THEN BEGIN
          INIT;
          INSERT;
        END;


        SETFILTER("User ID Filter",USERID);

        SETFILTER("User ID Filter",'=%1',USERID);
        ShowCheckForOCR := OCRServiceMgt.OcrServiceIsEnable;
    end;
}

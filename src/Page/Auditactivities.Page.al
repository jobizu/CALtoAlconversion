page 57122 "Audit activities"
{
    Caption = 'Activities';
    SourceTable = "Finance Cue";
    PageType = CardPart;

    layout
    {
        area(Content)
        {
            cuegroup(Control7)
            {
                Caption = 'Payments';
                field("Posted Payment Vouchers"; "Posted Payment Vouchers")
                {
                    Caption = 'Posted Payment Vouchers';
                    DrillDownPageId = "Posted Payment Vouchers";
                }
            }
            cuegroup(Control8)
            {
                Caption = 'Receivables';
                field("Posted Surrenders"; "Posted Surrenders")
                {
                    DrillDownPageId = "Imprest Voucher Lines";
                }
            }
            cuegroup(Control2)
            {
                Caption = 'Approvals';
                field("Requests Sent for Approval"; ApprovalsCue."Requests Sent for Approval")
                {
                    DrillDownPageId = "Approval Entries";
                }
                field("Requests to Approve"; ApprovalsCue."Requests to Approve")
                {
                    DrillDownPageId = "Requests to Approve";
                }
            }
        }
    }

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

        SETFILTER("Due Date Filter",'<=%1',WORKDATE);
        SETFILTER("Overdue Date Filter",'<%1',WORKDATE);
        SETFILTER("User ID Filter",USERID);
    end;
}

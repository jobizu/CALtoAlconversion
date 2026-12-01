page 56214 "Employee service Activities"
{
    Caption = 'Activities';
    SourceTable = "Service Cue";
    PageType = CardPart;

    layout
    {
        area(Content)
        {
            cuegroup(Control12)
            {
                Caption = 'Imprest Applications & Processing';
                field("Imprest Request-Inprocess"; "Imprest Request-Inprocess")
                {
                    DrillDownPageId = "Imprest Requisitions";
                }
                field("Imprest Request-P"; "Imprest Request-P")
                {
                    Caption = 'Posted Imprest Requisitions';
                }
                actions
                {
                    action(Action4)
                    {
                        RunObject = page "Imprest Memo";
                        Caption = 'New Imprest Memo';
                        Image = Document;
                        RunPageMode = Create;
                    }
                    action(Action1)
                    {
                        RunObject = page "Imprest Surr Memo card";
                        Caption = 'New Imprest Surrender Memo';
                        Visible = false;
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup(Control18)
            {
                Caption = 'Leave Applications ';
                field("Leave Application-Inprocess"; "Leave Application-Inprocess")
                {
                    DrillDownPageId = "Leave Applications";
                }
                actions
                {
                    action(Action17)
                    {
                        RunObject = page "Imprest Surrender";
                        Caption = 'New Imprest Surrender';
                        Image = Document;
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup(Control19)
            {
                Caption = 'Document Approvals';
                field("Requests to Approve"; "Requests to Approve")
                {
                    DrillDownPageId = "Requests to Approve";
                }
                field("Requests Sent for Approval"; "Requests Sent for Approval")
                {
                    DrillDownPageId = "Approval Entries";
                }
                actions
                {
                    action(Action25)
                    {
                        RunObject = page "Purchase Requisition";
                        Caption = 'New Purchase Requisition';
                        RunPageMode = Create;
                    }
                    action(Action26)
                    {
                        RunObject = page "Leave Application Card";
                        Caption = 'New Leave Application';
                        RunPageMode = Create;
                    }
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        RESET;
        IF NOT GET THEN BEGIN
          INIT;
          INSERT;
        END;

        SetRespCenterFilter;
        SETRANGE("Date Filter",0D,WORKDATE);
        SETFILTER("User ID Filter",'=%1',USERID);
    end;
}

page 65134 "Grant Activities"
{
    Caption = 'Activities';
    SourceTable = "Grants Cue";
    PageType = CardPart;

    layout
    {
        area(Content)
        {
            cuegroup(Control1)
            {
                Caption = 'Actual Amounts(LCY)';
                field("Anouncement Amount(LCY)"; "Anouncement Amount(LCY)")
                {
                    Caption = 'Funding Announcements';
                }
                field("Successfull Proposals(LCY)"; "Successfull Proposals(LCY)")
                {
                }
                field("UnSuccessful Proposals(LCY)"; "UnSuccessful Proposals(LCY)")
                {
                }
            }
            cuegroup(Control12)
            {
                Caption = 'Funding Announcements';
                field("Funding Accouncement-Open"; "Funding Accouncement-Open")
                {
                    Caption = 'Open Funding Announcements';
                }
                field("Funding Accouncement-Closed"; "Funding Accouncement-Closed")
                {
                    Caption = 'Closed Funding Announcements';
                }
            }
            cuegroup(Control18)
            {
                Caption = 'Grant Proposals';
                field("Grant Proposal-Approved"; "Grant Proposal-Approved")
                {
                    Caption = 'Approved Grant Proposals';
                }
                field("Grant Proposal-InProgress"; "Grant Proposal-InProgress")
                {
                    Caption = 'InProgress Grant Proposals';
                }
                field("Grant Proposal-Succesful"; "Grant Proposal-Succesful")
                {
                    Caption = 'successful Grant Proposals';
                }
                field("Grant Proposal-NotSuccesful"; "Grant Proposal-NotSuccesful")
                {
                    Caption = 'UnSuccessful Grant Proposals';
                }
                actions
                {
                    action(Action17)
                    {
                        RunObject = page "My Research Proposals";
                        Caption = 'New Research Proposals';
                        Image = Document;
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup(Control19)
            {
                Caption = 'Projects';
                field("Project-Ongoing"; "Project-Ongoing")
                {
                    Caption = 'Ongoing Projects';
                }
                field("Project Closed"; "Project Closed")
                {
                    Caption = 'Closed Projects';
                }
            }
            cuegroup(Control15)
            {
                Caption = 'Approvals';
                field("Requests to Approve"; "Requests to Approve")
                {
                    ToolTip = 'Specifies the number of approval requests that require your approval.';
                    ApplicationArea = Suite;
                    DrillDownPageId = "Requests to Approve";
                }
            }
            cuegroup(Control20)
            {
                Caption = 'My User Tasks';
                field(Control16; UserTaskManagement.GetMyPendingUserTasksCount)
                {
                    Caption = 'Pending User Tasks';
                    ToolTip = 'Specifies the number of pending tasks that are assigned to you or to a group that you are a member of.';
                    ApplicationArea = Basic, Suite;
                    Image = Checklist;

                    trigger OnDrillDown()
                    var
                        UserTaskList: Page "User Task List";
                    begin
                        UserTaskList.SetPageToShowMyPendingUserTasks;
                        UserTaskList.RUN;
                    end;
                }
            }
        }
    }

    var
        UserTaskManagement: Codeunit "User Task Management";

    trigger OnOpenPage()
    begin
        RESET;
        IF NOT GET THEN BEGIN
          INIT;
          INSERT;
        END;

        //SetRespCenterFilter;
        SETRANGE("Date Filter",0D,WORKDATE);
        SETFILTER("User ID Filter",'=%1',USERID);
    end;
}

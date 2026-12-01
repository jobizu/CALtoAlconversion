page 69105 Position
{
    SourceTable = "Company Jobs";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Job ID"; "Job ID")
                {
                }
                field("Job Description"; "Job Description")
                {
                }
                field("Dimension 1"; "Dimension 1")
                {
                }
                field("Dimension 2"; "Dimension 2")
                {
                }
                field(Grade; Grade)
                {
                }
                field(Objective; Objective)
                {
                }
                field("Position Reporting to"; "Position Reporting to")
                {
                }
                field("Supervisor/Manager"; "Supervisor/Manager")
                {
                }
                field("Supervisor Name"; "Supervisor Name")
                {
                }
                field("No of Posts"; "No of Posts")
                {
                }
                field("Occupied Positions"; "Occupied Positions")
                {
                }
                field("Vacant Positions"; "Vacant Positions")
                {
                }
                field(Status; Status)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000009; Links)
            {
            }
            systempart(Control1000000010; Notes)
            {
            }
            systempart(Control1000000011; MyNotes)
            {
            }
            systempart(Control1000000012; Outlook)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Job)
            {
                action(Action10)
                {
                    RunObject = page "Hr Jobs Documents";
                    Caption = 'Attachments';
                    RunPageLink = "Doc No." = field("Job ID");
                    Promoted = true;
                    Visible = false;
                    Image = Attachments;
                    PromotedCategory = Category6;
                }
                action(Action11)
                {
                    RunObject = page "Employee Requisitions List";
                    Caption = 'Raise Requisition';
                    RunPageLink = "Job ID" = field("Job ID");
                    Promoted = true;
                    Image = Job;
                    PromotedCategory = Category5;
                }
                action(Action5)
                {
                    RunObject = page "Training Needs";
                    Caption = 'Training Needs';
                    RunPageLink = "No." = field("Job ID");
                    Promoted = true;
                    Image = TaskList;
                    PromotedCategory = Category5;
                }
                action(Action4)
                {
                    RunObject = page "Job Requirement Lines";
                    Caption = 'Requirements';
                    RunPageLink = "Job Id" = field("Job ID");
                    Promoted = true;
                    Image = Card;
                    PromotedCategory = Category5;
                }
                action(Action3)
                {
                    RunObject = page "Job Responsibilites";
                    Caption = 'Responsibilities';
                    RunPageLink = "Job ID" = field("Job ID");
                    Promoted = true;
                    Image = JobResponsibility;
                    PromotedCategory = Category5;
                }
                action(Action2)
                {
                    RunObject = page "Employee List-HR";
                    Caption = 'Occupants';
                    RunPageLink = "Job ID" = field("Job ID");
                    Promoted = true;
                    Image = ContactPerson;
                    PromotedCategory = Category5;
                }
                action(Action1)
                {
                    RunObject = page "Job Working Relationship";
                    Caption = 'Work Relationship';
                    RunPageLink = "Job ID" = field("Job ID");
                }
                action("Advertise Position")
                {
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = AddToHome;

                    trigger OnAction()
                    begin
                        Advertised:=TRUE;
                        MESSAGE('Job Position Has been advertised successfuly')
                    end;
                }
            }
            group(Action18)
            {
                Caption = 'Request Approval';
                action(SendApprovalRequest)
                {
                    Caption = 'Send A&pproval Request';
                    ToolTip = 'Request approval of the document.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = SendApprovalRequest;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        /*IF ApprovalsMgmt.CheckPurchaseApprovalPossible(Rec) THEN
                          ApprovalsMgmt.OnSendPurchaseDocForApproval(Rec);*/
                          Status:=Status::Approved;
                          MODIFY;
                          MESSAGE('Document No %1, has been approved successfuly',"Job ID");
                    end;
                }
                action(CancelApprovalRequest)
                {
                    Caption = 'Cancel Approval Re&quest';
                    ToolTip = 'Cancel the approval request.';
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    Image = CancelApprovalRequest;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        WorkflowWebhookMgt: Codeunit "Workflow Webhook Management";
                    begin
                        /*ApprovalsMgmt.OnCancelPurchaseApprovalRequest(Rec);
                        WorkflowWebhookMgt.FindAndCancel(RECORDID);*/
                         Status:=Status::New;
                          MODIFY;
                          MESSAGE('Document No %1, has been reopened successfuly',"Job ID");
                    end;
                }
            }
        }
    }
}

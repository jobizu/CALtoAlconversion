page 59114 "APP Deprt Evaluation Card"
{
    Caption = 'User Planning Card';
    SourceTable = Planning;
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(No; No)
                {
                }
                field(Directorate; Directorate)
                {
                }
                field("Directorate Head"; "Directorate Head")
                {
                }
                field("Accounting Period"; "Accounting Period")
                {
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                }
                field("Responsible Employee"; "Responsible Employee")
                {
                }
                field("Employee Name"; "Employee Name")
                {
                    Editable = false;
                }
                field(Division; Division)
                {
                }
                field(Section; Section)
                {
                }
                field(Unit; Unit)
                {
                }
                field(Status; Status)
                {
                    TableRelation = Planning where(Status = const(Released));
                }
            }
            part(Control23; "Planning Matrix List")
            {
                SubPageLink = No = field(No);
                Editable = false;
            }
            part(Control7; "SubActivity Matrix")
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action22)
            {
                action(SendApprovalRequest)
                {
                    Caption = 'Send For Approval';
                    Promoted = true;
                    Enabled = true;
                    Image = SendApprovalRequest;
                    PromotedCategory = New;

                    trigger OnAction()
                    begin
                        /*TESTFIELD(Status,Status::Open);//status must be open.
                        TESTFIELD("Created By",USERID); //control so that only the initiator of the document can send for approval
                        //TESTFIELD("Imprest Memo No");
                        TESTFIELD("Payment Narration");
                        IF "Imprest Amount"=0 THEN
                          ERROR(Text001,"No.");
                        IF ApprovalsMgmt.CheckPaymentsApprovalsWorkflowEnabled(Rec) THEN
                          ApprovalsMgmt.OnSendPaymentsForApproval(Rec);*/
                          MESSAGE('Approved successfully');
                    end;
                }
                action(CancelApprovalRequest)
                {
                    Caption = 'Cancel Approval Re&quest';
                    Promoted = true;
                    Enabled = true;
                    Image = Cancel;
                    PromotedCategory = New;

                    trigger OnAction()
                    begin
                        /*TESTFIELD(Status,Status::"Pending Approval");//status must be open.
                        TESTFIELD("Created By",USERID); //control so that only the initiator of the document can send for approval
                        ApprovalsMgmt.OnCancelPaymentsApprovalRequest(Rec);*/
                        MESSAGE('Canceled successfully');
                    end;
                }
            }
        }
    }
}

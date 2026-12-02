page 69231 "Leave Planner Card"
{
    SourceTable = "HR Leave Planner Header";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Application Code"; "Application Code")
                {
                }
                field("Employee No"; "Employee No")
                {
                }
                field(Names; Names)
                {
                }
                field("Job Tittle"; "Job Tittle")
                {
                }
                field(Status; Status)
                {
                }
            }
            part(Control1000000002; "Leave Planner Lines")
            {
                SubPageLink = "Application Code" = field("Application Code");
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1000000012)
            {
                Caption = 'F&unctions';
            }
            action(Action1000000011)
            {
                Caption = '&Approvals';
                Promoted = true;
                PromotedIsBig = true;
                Image = Approvals;
                PromotedCategory = Category4;

                trigger OnAction()
                begin

                    DocumentType:=DocumentType::LeavePlanner;
                    ApprovalEntries.SetRecordFilters(DATABASE::"HR Leave Planner Header",BC14Compatibility.ApprovalDocumentType(DocumentType),"Application Code");
                    ApprovalEntries.RUN;
                end;
            }
            action(Action1000000010)
            {
                Caption = '&Send Approval Request';
                Promoted = true;
                PromotedIsBig = true;
                Image = SendApprovalRequest;
                PromotedCategory = Category4;

                trigger OnAction()
                begin


                    IF CONFIRM('Send this Leave schedule for Approval?',TRUE)=FALSE THEN EXIT;
                    "User ID":=USERID;
                    //ApprovalMgt.(Rec);
                end;
            }
            action(Action1000000001)
            {
                Caption = '&Cancel Approval Request';
                Promoted = true;
                PromotedIsBig = true;
                Image = Cancel;
                PromotedCategory = Category4;

                trigger OnAction()
                begin
                    //ApprovalMgt.SendFATRANSFERRequest(Rec,TRUE,TRUE);
                end;
            }
            action(Action1000000000)
            {
                Caption = 'Print';
                Promoted = true;
                Image = PrintForm;
                PromotedCategory = Category4;
            }
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
        ApprovalMgt: Codeunit "Approvals Mgmt.";
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",None,"Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,Receipt,"Staff Claim","Staff Advance",AdvanceSurrender,"Store Requisition","Employee Requisition","Leave Application","Transport Requisition","Training Requisition","Job Approval","Induction Approval","Disciplinary Approvals","Activity Approval","Exit Approval","Medical Claim Approval",Jv,"BackToOffice ","Training Needs",EmpTransfer,LeavePlanner;
        ApprovalEntries: Page "Approval Entries";
}

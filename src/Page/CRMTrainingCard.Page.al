page 69518 "CRM Training Card"
{
    SourceTable = "CRM Trainings";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(Code; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Start Date"; "Start Date")
                {
                }
                field("End Date"; "End Date")
                {
                }
                field("Duration Units"; "Duration Units")
                {
                }
                field(Duration; Duration)
                {
                }
                field("Cost Of Training"; "Cost Of Training")
                {
                }
                field(Location; Location)
                {
                }
                field("Re-Assessment Date"; "Re-Assessment Date")
                {
                }
                field("Need Source"; "Need Source")
                {
                }
                field(Provider; Provider)
                {
                }
                field("Provider Name"; "Provider Name")
                {
                }
                field(Posted; Posted)
                {
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                }
                field(Closed; Closed)
                {
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field("Training Status"; "Training Status")
                {
                    Editable = false;
                }
            }
            part(Control19; "CRM Trainees")
            {
                SubPageLink = "Training Code" = field(Code);
            }
        }
    }

    actions
    {
        area(Creation)
        {
            // BC29: XmlPort 'Missing XMLport 51516056' is missing
            // action(ImportTrainees)
            // {
                // RunObject = xmlport "Missing XMLport 51516056";
                // Promoted = true;
                // Image = Import;
                // PromotedCategory = Process;
            // }
            action("Close Training")
            {
                Promoted = true;
                Enabled = EnableActivateTraining;
                PromotedIsBig = true;
                Image = Customer;
                PromotedCategory = Category4;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    IF CONFIRM('Are you sure you want to close this training?',FALSE)=TRUE THEN
                      BEGIN
                      "Training Status":="Training Status"::Closed;
                    END;
                end;
            }
            action("Send Approval Request")
            {
                Caption = 'Send Approval Request';
                Promoted = true;
                Enabled = (NOT OpenApprovalEntriesExist) AND EnabledApprovalWorkflowsExist;
                Image = SendApprovalRequest;
                PromotedCategory = Category4;
                PromotedOnly = true;

                trigger OnAction()
                var
                    Text001: Label 'This request is already pending approval';
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                begin

                    /*IF ApprovalsMgmt.CheckCRMTrainingApprovalsWorkflowEnabled(Rec) THEN
                            ApprovalsMgmt.OnSendCRMTrainingForApproval(Rec);*/
                end;
            }
            action("Cancel Approval Request")
            {
                Caption = 'Cancel Approval Request';
                Promoted = true;
                Enabled = CanCancelApprovalForRecord;
                Image = CancelApprovalRequest;
                PromotedCategory = Category4;
                PromotedOnly = true;

                trigger OnAction()
                var
                    Approvalmgt: Codeunit "Approvals Mgmt.";
                begin
                    /*IF CONFIRM('Are you sure you want to cancel this approval request',FALSE)=TRUE THEN
                     ApprovalsMgmt.OnCancelCRMTrainingApprovalRequest(Rec);
                      Status:=Status::Open;
                      MODIFY;
                      */
                end;
            }
            action(Approval)
            {
                Caption = 'Approvals';
                Promoted = true;
                Image = Approvals;
                PromotedCategory = Category4;
                PromotedOnly = true;

                trigger OnAction()
                var
                    ApprovalEntries: Page "Approval Entries";
                    DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order"," ","Purchase Requisition",RFQ,"Store Requisition","Payment Voucher",MembershipApplication,LoanApplication,LoanDisbursement,ProductApplication,StandingOrder,MembershipWithdrawal,ATMCard,GuarantorRecovery,ChangeRequest,TreasuryTransactions,FundsTransfer,SaccoTransfers,ChequeDiscounting,ImprestRequisition,ImprestSurrender,LeaveApplication,BulkWithdrawal,PackageLodging,PackageRetrieval,HouseChange,CRMTraining;
                begin
                    /*DocumentType:=DocumentType::HouseChange;
                    ApprovalEntries.SetRecordFilters(DATABASE::"House Group Change Request",BC14Compatibility.ApprovalDocumentType(DocumentType),Code);
                    ApprovalEntries.RUN;*/
                end;
            }
            action("Training Cost/Suppliers")
            {
                RunObject = page "CRM Training Suppliers";
                RunPageLink = "CRM Training No" = field(Code);
                Promoted = true;
                Image = Form;
                PromotedCategory = Process;
            }
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
        EnableActivateTraining: Boolean;
        OpenApprovalEntriesExist: Boolean;
        CanCancelApprovalForRecord: Boolean;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        EnabledApprovalWorkflowsExist: Boolean;
}

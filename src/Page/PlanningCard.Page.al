page 69160 "Planning Card"
{
    InsertAllowed = false;
    DeleteAllowed = false;
    SourceTable = "Training Needs";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Editable = false;
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                }
                field("Category Code"; "Category Code")
                {
                }
                field("Category Description"; "Category Description")
                {
                }
                field("Cadre Code"; "Cadre Code")
                {
                }
                field("Cadre Description"; "Cadre Description")
                {
                }
                field("No to be Trained"; "No to be Trained")
                {
                }
                field("Duration Units"; "Duration Units")
                {
                }
                field(Duration; Duration)
                {
                }
                field("Total Cost"; "Total Cost")
                {
                }
                field(Location; Location)
                {
                }
                field(Qualification; Qualification)
                {
                }
                field("Qualification Description"; "Qualification Description")
                {
                }
                field("Re-Assessment Date"; "Re-Assessment Date")
                {
                }
                field(Source; Source)
                {
                }
                field("Need Source"; "Need Source")
                {
                }
                field(Provider; Provider)
                {
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                }
                field(Status; Status)
                {
                }
            }
            group("Committee Resolution")
            {
                Editable = false;
                field(Committee; Committee)
                {
                }
                field("Committee Name"; "Committee Name")
                {
                }
                field("Prioritized Training"; "Prioritized Training")
                {
                }
                field("Cost Of Training"; "Cost Of Training")
                {
                }
                field("Committee Verdict"; "Committee Verdict")
                {
                }
            }
            group(Planning)
            {
                field("Type of Training"; "Type of Training")
                {
                }
                field("Training Dates"; "Training Dates")
                {
                }
                field("Start Date"; "Start Date")
                {
                }
                field("End Date"; "End Date")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000019; Notes)
            {
            }
            systempart(Control1000000020; MyNotes)
            {
            }
            systempart(Control1000000021; Links)
            {
            }
            systempart(Control1000000022; Outlook)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action25)
            {
                Caption = '&Functions';
                action(Action24)
                {
                    Caption = '&Plan';
                    Promoted = true;
                    Image = StepInto;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        IF CONFIRM('Are you sure you want to plan for the Training Need No. '+"No."+' ?')=TRUE THEN
                        BEGIN
                          "Planned By" := USERID;
                          Planned := TRUE;
                          "Date Planned" := TODAY;
                          "Time Planned" := TIME;
                          MESSAGE('Training need :: %1 :: has been Planned',Description);
                          MODIFY;
                        END;
                    end;
                }
            }
        }
        area(Processing)
        {
            group(Action22)
            {
                Caption = '&Functions';
                action(Action21)
                {
                    RunObject = page "Training Cost";
                    Caption = 'Training Costs';
                    RunPageLink = "Training ID" = field("No.");
                    Promoted = true;
                    Visible = false;
                    Image = TaskList;
                    PromotedCategory = Category4;
                }
                action("Page HR Training Participants List")
                {
                    RunObject = page "Training Participants List";
                    Caption = 'Training Participants';
                    RunPageLink = "Training Code" = field("No.");
                }
                action(Action19)
                {
                    RunObject = page "Training Bonding List";
                    Caption = 'Training Bonding Conditions';
                    RunPageLink = "Training Bonding Code" = field("No.");
                    Promoted = true;
                    Visible = false;
                    Image = BOM;
                    PromotedCategory = Category4;
                }
            }
            group(Functions)
            {
                Caption = 'Functions';
                action(Action17)
                {
                    Caption = 'Approvals';
                    Promoted = true;
                    Visible = false;
                    Image = Approvals;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    var
                        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",None,JV,"Member Closure","Account Opening",Batch,"Payment Voucher","Petty Cash",Requisition,Loan,Interbank,Imprest,Checkoff,"FOSA Account Opening",StandingOrder,HRJob,HRLeave,HRTraining,"HREmp Requsition",MicroTrans,"Account Reactivation","Overdraft ",BLA,"Benevolent Fund","Staff Claim",TransportRequisition,FuelRequisition,DailyWorkTicket,StaffLoan,HRBatch,Overtime,FTransfer,"Edit Member","Loan Officer",HREmp,FuelCard,Appraisal,HRNeed,HRExit;
                        ApprovalEntries: Page "Approval Entries";
                    begin
                        DocumentType:=DocumentType::HRNeed;
                        ApprovalEntries.SetRecordFilters(DATABASE::"Training Needs",BC14Compatibility.ApprovalDocumentType(DocumentType),"No.");
                        ApprovalEntries.RUN;
                    end;
                }
                action(Action16)
                {
                    Caption = 'Send Approval Request';
                    Promoted = true;
                    Visible = false;
                    Image = SendApprovalRequest;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        IF CONFIRM('Send Approval Request?',TRUE)=FALSE THEN EXIT;
                        //AppMgmt.;
                    end;
                }
                action(Action15)
                {
                    Caption = 'Cancel Approval Request';
                    Promoted = true;
                    Visible = false;
                    Image = CancelAllLines;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        IF CONFIRM('Cancel Approval Request?',TRUE)=FALSE THEN EXIT;
                        //AppMgmt.CancelNeedRequest(Rec,TRUE,TRUE);
                    end;
                }
            }
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
        EnableField: Boolean;
        HRTrainingBondingCond: Record "Training Participants";
        AppMgmt: Codeunit "Approvals Mgmt.";
        FieldEditable: Boolean;

    procedure UpdateControls()
    begin
        IF "Budget Controlled" THEN
        BEGIN
            EnableField:=TRUE;
        END ELSE
        BEGIN
            EnableField:=FALSE;
            "G/L Account":='';
            "Expense Code":='';
        END;
    end;

    trigger OnOpenPage()
    begin
        UpdateControls;
    end;

    trigger OnAfterGetRecord()
    begin
        UpdateControls;
    end;
}

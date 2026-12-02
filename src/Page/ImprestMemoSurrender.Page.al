page 57084 "Imprest Memo Surrender"
{
    SourceTable = "Imprest Memo";
    SourceTableView = where(Status = filter(Open | "Pending Approval"), Posted = const(false), "Document Type" = const("Imprest Surr Memo"));
    PageType = Card;

    layout
    {
        area(Content)
        {
            group("Imprest Request Memo")
            {
                field("No."; "No.")
                {
                }
                field(Date; Date)
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Imprest Memo Doc. No."; "Imprest Memo Doc. No.")
                {
                    Editable = true;
                }
                field("Imprest No."; "Imprest No.")
                {
                }
                field(Project; Project)
                {
                    Importance = Promoted;
                    Editable = false;
                    ShowMandatory = true;
                }
                field("Project Description"; "Project Description")
                {
                    Editable = false;
                }
                field(Objective; ObjText)
                {
                    Importance = Standard;
                    Editable = false;
                    MultiLine = true;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CALCFIELDS(Objective);
                        Objective.CREATEINSTREAM(ObjInstr);
                        Obj.READ(ObjInstr);

                        IF ObjText<>FORMAT(Obj) THEN
                        BEGIN
                         CLEAR(Objective);
                         CLEAR(Obj);
                         Obj.ADDTEXT(ObjText);
                         Objective.CREATEOUTSTREAM(ObjOutStr);
                         Obj.WRITE(ObjOutStr);
                         //MODIFY;
                        END;
                    end;
                }
                field("Terms of Reference"; TORText)
                {
                    Importance = Standard;
                    Editable = false;
                    MultiLine = true;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin

                        CALCFIELDS("Terms of Reference");
                        "Terms of Reference".CREATEINSTREAM(Instr);
                        TOR.READ(Instr);

                        IF TORText<>FORMAT(TOR) THEN
                        BEGIN
                         CLEAR("Terms of Reference");
                         CLEAR(TOR);
                         TOR.ADDTEXT(TORText);
                         "Terms of Reference".CREATEOUTSTREAM(OutStr);
                         TOR.WRITE(OutStr);
                         //MODIFY;
                        END;
                    end;
                }
                field("User ID"; "User ID")
                {
                    Caption = 'Raised By';
                    Editable = false;
                }
                field(Requestor; Requestor)
                {
                }
                field("Requestor Name"; "Requestor Name")
                {
                }
                field("Shortcut Dimension 5 Code"; "Shortcut Dimension 5 Code")
                {
                    Caption = 'Destination Code:';
                    Editable = false;
                }
                field("Destination Name"; "Destination Name")
                {
                    Editable = false;
                }
                field("Actual Subsistence Allowance"; "Actual Subsistence Allowance")
                {
                }
                field("Actual Fuel Costs"; "Actual Fuel Costs")
                {
                }
                field("Actual Maintenance Costs"; "Actual Maintenance Costs")
                {
                }
                field("Actual Casuals Cost"; "Actual Casuals Cost")
                {
                }
                field("Actual Other Costs"; "Actual Other Costs")
                {
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                    Editable = false;
                }
                field("Department Name"; "Department Name")
                {
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                    Editable = false;
                }
                field("Project Name"; "Project Name")
                {
                }
                field("Shortcut Dimension 3 Code"; "Shortcut Dimension 3 Code")
                {
                    Editable = false;
                }
                field("Unit  Name"; "Unit  Name")
                {
                }
                field("Shortcut Dimension 4 Code"; "Shortcut Dimension 4 Code")
                {
                    Editable = false;
                }
                field("Division Name"; "Division Name")
                {
                }
                field("Project Budget"; "Project Budget")
                {
                    Visible = false;
                }
                field("Actual Project Costs"; "Actual Project Costs")
                {
                    Visible = false;
                }
                field("PO Commitments"; "PO Commitments")
                {
                    Visible = false;
                }
                field("Store Requisition Commitments"; "Store Requisition Commitments")
                {
                    Visible = false;
                }
                field("Imprest Application Commitment"; "Imprest Application Commitment")
                {
                    Visible = false;
                }
                field("Total Budget Commitments"; "Total Budget Commitments")
                {
                    Visible = false;
                }
            }
            part(Control1000000020; "Project Surrender Team")
            {
                SubPageLink = "Imprest Memo No." = field("No."), Type = const(Person);
                Editable = NOT OpenApprovalEntriesExist;
            }
            part("Fuel/Maintenance"; "Fuel Surrender")
            {
                SubPageLink = "Imprest Memo No." = field("No."), Type = const(Machine);
                Editable = NOT OpenApprovalEntriesExist;
            }
            part(Control1000000021; "Execution Surrender Plan")
            {
                SubPageLink = "Imprest Memo No." = field("No.");
                Editable = NOT OpenApprovalEntriesExist;
            }
            part(Control1000000022; "Casuals Surrender")
            {
                SubPageLink = "Imprest Memo No." = field("No.");
                Editable = NOT OpenApprovalEntriesExist;
            }
            part(Control1000000023; "Other Costs Surrender")
            {
                SubPageLink = "Imprest Memo No." = field("No.");
                Editable = NOT OpenApprovalEntriesExist;
            }
            part("Casual Labours List"; "Casual Labours")
            {
                SubPageLink = "Imprest Memo No." = field("No.");
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000017; Notes)
            {
            }
            systempart(Control1000000018; MyNotes)
            {
            }
            systempart(Control1000000019; Links)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(SendApprovalRequest)
            {
                Caption = 'Send A&pproval Request';
                Promoted = true;
                Enabled = NOT OpenApprovalEntriesExist;
                Image = SendApprovalRequest;
                PromotedCategory = Category9;

                trigger OnAction()
                begin
                    //Daudi
                    //check if the requester is part of the team
                    ProjectTeam.RESET;
                    ProjectTeam.SETRANGE(ProjectTeam."No.",Requestor);
                    IF ProjectTeam.FINDFIRST= FALSE THEN
                      ERROR(Text001);
                    TESTFIELD(Objective);
                    TESTFIELD("Terms of Reference");
                    TESTFIELD("Project Description");
                    TESTFIELD(Date);

                    IF CustomApprovalsMgmt.CheckImpMemoApprovalsWorkflowEnabled(Rec) THEN
                      CustomApprovalsMgmt.OnSendImpMemoForApproval(Rec);
                end;
            }
            action(CancelApprovalRequest)
            {
                Caption = 'Cancel Approval Re&quest';
                Promoted = true;
                Enabled = OpenApprovalEntriesExist;
                Image = Cancel;
                PromotedCategory = Category9;

                trigger OnAction()
                begin
                    CustomApprovalsMgmt.OnCancelImpMemoApprovalRequest(Rec);
                end;
            }
            action(Post)
            {
                Promoted = true;
                Visible = false;
                Enabled = Show;
                PromotedIsBig = true;
                Image = Post;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    PaymentPost.PostImprestMemoSurr(Rec);
                end;
            }
            action(Print)
            {
                Promoted = true;
                Visible = true;
                PromotedIsBig = true;
                Image = Report;
                PromotedCategory = Report;

                trigger OnAction()
                begin
                    //Ushindi changes

                     SETRANGE("No.","No.");
                     REPORT.RUN(57010,TRUE,TRUE,Rec);
                     RESET;
                end;
            }
            action(Action1000000047)
            {
                Caption = 'Approvals';
                Promoted = true;
                PromotedIsBig = false;
                Image = Approvals;
                PromotedCategory = New;

                trigger OnAction()
                var
                    ApprovalEntries: Page "Approval Entries";
                begin

                    ApprovalEntries.SetRecordFilters(DATABASE::"Imprest Memo","Approval Document Type"::"Imprest Memo","No.");
                    ApprovalEntries.RUN;
                end;
            }
        }
    }

    var
        OpenApprovalEntriesExist: Boolean;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
        PaymentPost: Codeunit "Payments-Post";
        Show: Boolean;
        TOR: BigText;
        Instr: InStream;
        OutStr: OutStream;
        TORText: Text;
        Obj: BigText;
        ObjInstr: InStream;
        ObjOutStr: OutStream;
        ObjText: Text;
        ProjectTeam: Record "Project Members";
        Text001: Label 'The Requestor Must Be Part Of the Project  Team on The Memo';

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
    begin
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);
    end;

    trigger OnOpenPage()
    begin
        Show:=((Status=Status::Released));
        SetControlAppearance;
    end;

    trigger OnAfterGetRecord()
    begin
        Show:=((Status=Status::Released));
        SetControlAppearance;
        CALCFIELDS("Terms of Reference",Objective);
        "Terms of Reference".CREATEINSTREAM(Instr);
        TOR.READ(Instr);
        TORText:=FORMAT(TOR);


        Objective.CREATEINSTREAM(ObjInstr);
        Obj.READ(ObjInstr);
        ObjText:=FORMAT(Obj);
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Document Type":="Document Type"::"Imprest Surr Memo";
    end;
}

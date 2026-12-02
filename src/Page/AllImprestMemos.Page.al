page 57053 "All Imprest Memos"
{
    SourceTable = "Imprest Memo";
    PageType = List;
    CardPageId = "Posted Imprest Memo";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("No."; "No.")
                {
                }
                field(Date; Date)
                {
                }
                field(Job; Job)
                {
                }
                field("Job Name"; "Job Name")
                {
                }
                field("Job  Task"; "Job  Task")
                {
                }
                field("Job Task Name"; "Job Task Name")
                {
                }
                field("Job Task Budget"; "Job Task Budget")
                {
                }
                field("Job Task Remaining Amount"; "Job Task Remaining Amount")
                {
                }
                field(Subject; Subject)
                {
                }
                field(Objective; ObjText)
                {
                    MultiLine = true;

                    trigger OnValidate()
                    begin
                        CALCFIELDS(Objective);
                        Objective.CREATEINSTREAM(ObjInstr);
                        Obj.READ(ObjInstr);

                        IF ObjText<>FORMAT(TOR) THEN
                        BEGIN
                         CLEAR(Objective);
                         CLEAR(Obj);
                         Obj.ADDTEXT(ObjText);
                         Objective.CREATEOUTSTREAM(ObjOutStr);
                         Obj.WRITE(ObjOutStr);
                        END;
                    end;
                }
                field(Requestor; Requestor)
                {
                }
                field("Requestor Name"; "Requestor Name")
                {
                }
                field("Total Subsistence Allowance"; "Total Subsistence Allowance")
                {
                }
                field("Total Fuel Costs"; "Total Fuel Costs")
                {
                }
                field("Total Maintenance Costs"; "Total Maintenance Costs")
                {
                }
                field("Total Casuals Cost"; "Total Casuals Cost")
                {
                }
                field("Total Other Costs"; "Total Other Costs")
                {
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000012; Notes)
            {
            }
            systempart(Control1000000013; MyNotes)
            {
            }
            systempart(Control1000000014; Links)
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
                    ApprovalsMgmt.OnCancelSalesApprovalRequest(SalesRec);
                end;
            }
        }
    }

    var
        Instr: InStream;
        TOR: BigText;
        Outstr: OutStream;
        TermsText: Text;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
        SalesRec: Record "Sales Header";
        OpenApprovalEntriesExist: Boolean;
        TOR1: BigText;
        TermsText1: Text;
        ApprovalsMgmt1: Codeunit "Approvals Mgmt.";
        SalesRec1: Record "Sales Header";
        OpenApprovalEntriesExist1: Boolean;
        UserSetup: Record "User Setup";
        ObjText: Text;
        TORText: Text;
        ObjInstr: InStream;
        ObjOutStr: OutStream;
        Obj: BigText;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
    begin
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);
    end;

    trigger OnOpenPage()
    begin
        /*
        CALCFIELDS("Terms of Reference");
        "Terms of Reference".CREATEINSTREAM(Instr);
        TOR.READ(Instr);
        TOR.GETSUBTEXT(TermsText,1) ;
        */
    end;

    trigger OnAfterGetRecord()
    begin
        /*
        CALCFIELDS("Terms of Reference");
        "Terms of Reference".CREATEINSTREAM(Instr);
        TOR.READ(Instr);
        TOR.GETSUBTEXT(TermsText,1) ;
        */
    end;
}

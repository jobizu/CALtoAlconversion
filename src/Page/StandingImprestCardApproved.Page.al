page 57141 "Standing Imprest Card-Approved"
{
    SourceTable = "Imprest Memo";
    SourceTableView = where(Status = filter(Released), Posted = const(false));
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
                field(Subject; Subject)
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("User ID"; "User ID")
                {
                    Caption = 'Raised By';
                    Editable = false;
                }
                field(Requestor; Requestor)
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Requestor Name"; "Requestor Name")
                {
                }
                field(Status; Status)
                {
                    Editable = true;
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                    Caption = 'Center/Dept  Code';
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Department Name"; "Department Name")
                {
                    Caption = 'Center/Dept Name';
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                    Caption = 'Program Code';
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Total Other Costs"; "Total Other Costs")
                {
                }
                field("Paying Bank Account"; "Paying Bank Account")
                {
                }
                field("Bank Name"; "Bank Name")
                {
                    Editable = false;
                }
                field("Payment Type"; "Payment Type")
                {
                }
                field("Pay Mode"; "Pay Mode")
                {
                }
                field("Cheque No"; "Cheque No")
                {
                    Caption = 'Transaction No.';
                }
                field("Cheque Date"; "Cheque Date")
                {
                    Caption = 'Transaction Date';
                }
                field(Currency; Currency)
                {
                }
                field(Cashier; Cashier)
                {
                    Editable = false;
                }
                field("Cheque Type"; "Cheque Type")
                {
                }
                field("Payment Narration"; "Payment Narration")
                {
                }
            }
            part(Control1000000023; "Standing Expenses")
            {
                SubPageLink = "Imprest Memo No." = field("No.");
                Caption = 'Expenses';
                Editable = NOT OpenApprovalEntriesExist;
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
                    editTransport:=FALSE;
                    TESTFIELD(Status,Status::Open);//status must be open.
                    //TESTFIELD("User ID",USERID); //control so that only the initiator of the document can send for approval
                    TESTFIELD(Objective);
                    TESTFIELD(Subject);
                    TESTFIELD(Date);
                    TESTFIELD("Imprest Naration");
                    IF "Vote Amount"<"Total Subsistence Allowance" THEN
                      ERROR('Budgeted Amount is less than the Amount requested');

                    //check if the requester is part of the team
                    ProjectTeam.RESET;
                    ProjectTeam.SETRANGE(ProjectTeam."No.",Requestor);
                    IF ProjectTeam.FINDFIRST= FALSE THEN
                      ERROR(Text001);
                    IF Status=Status::"Pending Approval" THEN BEGIN
                          IF "User ID"='DYNASOFT' THEN
                            editTransport:=TRUE;

                            END ELSE BEGIN
                            editTransport:=FALSE;
                            END;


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
                    TESTFIELD(Status,Status::"Pending Approval");//status must be open.
                    //TESTFIELD("User ID",USERID); //control so that only the initiator of the document can send for approval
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

                    PaymentPost.PostImprestMemo(Rec);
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

                    SETRANGE("No.","No.");
                    REPORT.RUN(57001,TRUE,TRUE,Rec);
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
            action(Action1000000048)
            {
                ShortcutKey = 'Ctrl+F9';
                Caption = 'Re&lease';
                Image = ReleaseDoc;

                trigger OnAction()
                var
                    ReleasePurchDoc: Codeunit "Release Purchase Document";
                begin
                    TESTFIELD("Reason to Reopen");
                    Releasememo.PerformManualRelease(Rec);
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
        Text002: Label 'The Imprest Memo must be fully approved before printing';
        Text003: Label 'You do no have rights to post Imprest memo surrender. Please Seek Assistance from Accounts';
        usersetup: Record "User Setup";
        Releasememo: Codeunit "Imprest Memo";
        pteam: Record "Project Members";
        impmemo: Record "Imprest Memo";
        exeplan: Record "Execution Plan";
        editTransport: Boolean;
        safariteam: Page "Safari Team";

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
        "Document Type":="Document Type"::"Standing Imprest";
    end;
}

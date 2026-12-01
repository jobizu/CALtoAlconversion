page 57039 "Approved Imprest Memo"
{
    Editable = false;
    InsertAllowed = true;
    DeleteAllowed = false;
    ModifyAllowed = false;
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
                }
                field(Project; Project)
                {
                }
                field("Project Description"; "Project Description")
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

                        IF ObjText<>FORMAT(Obj) THEN
                        BEGIN
                         CLEAR(Objective);
                         CLEAR(Obj);
                         Obj.ADDTEXT(ObjText);
                         Objective.CREATEOUTSTREAM(ObjOutStr);
                         Obj.WRITE(ObjOutStr);
                        END;
                    end;
                }
                field("Terms of Reference"; TORText)
                {
                    MultiLine = true;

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
            group("Travel Details")
            {
                Visible = false;
                field(From; From)
                {
                }
                field(Destination; Destination)
                {
                }
                field("Time Out"; "Time Out")
                {
                }
                field("Journey Route"; "Journey Route")
                {
                }
            }
            part(Control1000000020; "Safari Team")
            {
                SubPageLink = "Imprest Memo No." = field("No.");
            }
            part("Fuel/Maintenance"; Fuel)
            {
                SubPageLink = "Imprest Memo No." = field("No."), Type = const(Machine);
            }
            part(Control1000000021; "Execution Plan")
            {
                SubPageLink = "Imprest Memo No." = field("No.");
            }
            part(Control1000000022; Casuals)
            {
                SubPageLink = "Imprest Memo No." = field("No.");
            }
            part(Control1000000023; "Other Costs")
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
            action(Post)
            {
                Promoted = true;
                Enabled = Show;
                PromotedIsBig = true;
                Image = Post;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    //*Added to limit posting of a memo rights*David*
                    usersetup.GET(USERID);
                    IF usersetup."Post Memo"=FALSE THEN
                    ERROR('You do not have sufficient rights to Post An Imprest Memo! Please! contact System Administrator for Assistance.');
                    PaymentPost.PostImprestMemo(Rec);
                end;
            }
            action(Print)
            {

                trigger OnAction()
                begin
                    //Ushindi changes

                     SETRANGE("No.","No.");
                     REPORT.RUN(57001,TRUE,TRUE,Rec);
                     RESET;
                end;
            }
        }
    }

    var
        OpenApprovalEntriesExist: Boolean;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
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
        usersetup: Record "User Setup";

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);
    end;

    trigger OnOpenPage()
    begin
        Show:=((Status=Status::Released) AND NOT Posted);
    end;

    trigger OnAfterGetRecord()
    begin
        Show:=((Status=Status::Released) AND NOT Posted);

        CALCFIELDS("Terms of Reference",Objective);
        "Terms of Reference".CREATEINSTREAM(Instr);
        TOR.READ(Instr);
        TORText:=FORMAT(TOR);


        Objective.CREATEINSTREAM(ObjInstr);
        Obj.READ(ObjInstr);
        ObjText:=FORMAT(Obj);
    end;
}

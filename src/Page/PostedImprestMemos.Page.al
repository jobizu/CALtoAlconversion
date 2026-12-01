page 57040 "Posted Imprest Memos"
{
    Editable = false;
    DeleteAllowed = false;
    SourceTable = "Imprest Memo";
    SourceTableView = where(Status = filter(Released), Posted = const(true));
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
        TOR: BigText;
        TermsText: Text;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        SalesRec: Record "Sales Header";
        OpenApprovalEntriesExist: Boolean;
        UserSetup: Record "User Setup";
        ObjText: Text;
        Instr: InStream;
        OutStr: OutStream;
        TORText: Text;
        ObjInstr: InStream;
        ObjOutStr: OutStream;
        Obj: BigText;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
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
        IF UserSetup.GET(USERID) THEN BEGIN
        IF UserSetup."Accounts User"=FALSE THEN
        SETRANGE("User ID",USERID);
        END
    end;

    trigger OnAfterGetRecord()
    begin
        /*
        CALCFIELDS("Terms of Reference");
        "Terms of Reference".CREATEINSTREAM(Instr);
        TOR.READ(Instr);
        TOR.GETSUBTEXT(TermsText,1) ;
        */
        IF UserSetup.GET(USERID) THEN BEGIN
        IF UserSetup."Accounts User"=FALSE THEN
        SETRANGE("User ID",USERID);
        END
    end;
}

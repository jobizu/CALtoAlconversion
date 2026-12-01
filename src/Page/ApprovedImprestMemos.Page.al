page 57038 "Approved Imprest Memos"
{
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = true;
    SourceTable = "Imprest Memo";
    SourceTableView = where(Status = filter(Released), Posted = const(false));
    PageType = List;
    CardPageId = "Imprest Memo-p";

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
                field(Project; Project)
                {
                    Visible = false;
                }
                field("Project Description"; "Project Description")
                {
                    Visible = false;
                }
                field(Objective; Objective)
                {
                    Visible = false;
                }
                field("Terms of Reference"; TermsText)
                {
                    Visible = false;
                }
                field(Subject; Subject)
                {
                }
                field(Requestor; Requestor)
                {
                }
                field("Requestor Name"; "Requestor Name")
                {
                }
                field(Status; Status)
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
            action("Archieve Document")
            {
                Promoted = true;
                PromotedIsBig = true;
                Image = AddAction;
                PromotedCategory = Process;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    IF CONFIRM('Are you sure you want to Archieve this Document??',FALSE) =TRUE THEN BEGIN
                      "Archive Document":=TRUE;
                      MESSAGE('Action Complete!');
                      END;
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
        SalesRec: Record "Sales Header";
        OpenApprovalEntriesExist: Boolean;
        UserSetup: Record "User Setup";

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
        // IF UserSetup.GET(USERID) THEN BEGIN
        // IF UserSetup."Accounts User"=FALSE THEN
        // SETRANGE("User ID",USERID);
        // END
    end;
}

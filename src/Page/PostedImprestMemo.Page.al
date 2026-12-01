page 57041 "Posted Imprest Memo"
{
    DeleteAllowed = false;
    SourceTable = "Imprest Memo";
    SourceTableView = where(Status = filter(Released), Posted = const(true));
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
                SubPageLink = "Imprest Memo No." = field("No."), Type = const(Person);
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
            action(DocAttach)
            {
                Caption = 'Attachments';
                ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';
                ApplicationArea = All;
                Promoted = true;
                Image = Attach;
                PromotedCategory = Category8;

                trigger OnAction()
                var
                    DocumentAttachmentDetails: Page "Document Attachment Details";
                    RecRef: RecordRef;
                begin
                    ////21.10.2019...Hunaina
                    Purch.RESET;
                    Purch.SETRANGE("No.","No.");
                    IF Purch.FINDSET THEN BEGIN
                    RecRef.GETTABLE(Purch);
                    DocumentAttachmentDetails.OpenForRecRef(RecRef);
                    DocumentAttachmentDetails.RUN;
                    END
                    ELSE
                    RecRef.GETTABLE(Rec);
                    DocumentAttachmentDetails.OpenForRecRef(RecRef);
                    DocumentAttachmentDetails.RUN;

                    /*RecRef.GETTABLE(Rec);
                    DocumentAttachmentDetails.OpenForRecRef(RecRef);
                    DocumentAttachmentDetails.RUNMODAL;*/
                end;
            }
            action(Dimensions)
            {
                AccessByPermission = tabledata Dimension = R;
                ShortcutKey = 'Shift+Ctrl+D';
                Caption = 'Dimensions';
                ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';
                ApplicationArea = Dimensions;
                Promoted = true;
                Enabled = "No." <> '';
                Image = Dimensions;

                trigger OnAction()
                begin
                    ShowDocDim;
                    CurrPage.SAVERECORD;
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
        Purch: Record Payments;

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

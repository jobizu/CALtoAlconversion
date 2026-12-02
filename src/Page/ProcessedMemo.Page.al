page 57134 "Processed  Memo"
{
    Editable = true;
    InsertAllowed = false;
    DeleteAllowed = false;
    SourceTable = "Imprest Memo";
    SourceTableView = where(Status = const(Released), Posted = const(false));
    PageType = Card;

    layout
    {
        area(Content)
        {
            group("Imprest Request Memo")
            {
                Editable = false;
                field("No."; "No.")
                {
                }
                field(Date; Date)
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field(Project; Project)
                {
                    Importance = Promoted;
                    Visible = false;
                    Editable = NOT OpenApprovalEntriesExist;
                    ShowMandatory = true;
                }
                field("Project Description"; "Project Description")
                {
                    Visible = false;
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field(Subject; Subject)
                {
                }
                field(Objective; ObjText)
                {
                    Importance = Standard;
                    Editable = NOT OpenApprovalEntriesExist;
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
                    Visible = false;
                    Editable = NOT OpenApprovalEntriesExist;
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
                    Visible = false;
                }
                field("Destination Name"; "Destination Name")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Imprest Naration"; "Imprest Naration")
                {
                    Caption = 'Destination Narations';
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
                    Visible = false;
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
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Department Name"; "Department Name")
                {
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field("Project Name"; "Project Name")
                {
                }
                field("Shortcut Dimension 3 Code"; "Shortcut Dimension 3 Code")
                {
                }
                field("Unit  Name"; "Unit  Name")
                {
                }
                field("Shortcut Dimension 4 Code"; "Shortcut Dimension 4 Code")
                {
                    Editable = true;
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
            group(Control1000000053)
            {
                Caption = 'Reasons';
                field("Reason to Reopen"; "Reason to Reopen")
                {
                }
            }
            part(Control1000000020; "Safari Team")
            {
                SubPageLink = "Imprest Memo No." = field("No."), Type = const(Person);
                Editable = NOT OpenApprovalEntriesExist;
            }
            part("Fuel/Maintenance"; Fuel)
            {
                SubPageLink = "Imprest Memo No." = field("No."), Type = const(Machine);
                Editable = NOT OpenApprovalEntriesExist;
            }
            part(Control1000000021; "Execution Plan")
            {
                SubPageLink = "Imprest Memo No." = field("No.");
                Visible = false;
                Editable = NOT OpenApprovalEntriesExist;
            }
            part(Control1000000022; Casuals)
            {
                SubPageLink = "Imprest Memo No." = field("No.");
                Visible = false;
                Editable = NOT OpenApprovalEntriesExist;
            }
            part(Control1000000023; "Other Costs")
            {
                SubPageLink = "Imprest Memo No." = field("No.");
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
                Visible = false;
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

                    IF CustomApprovalsMgmt.CheckImpMemoApprovalsWorkflowEnabled(Rec) THEN
                      CustomApprovalsMgmt.OnSendImpMemoForApproval(Rec);
                end;
            }
            action(CancelApprovalRequest)
            {
                Caption = 'Cancel Approval Re&quest';
                Promoted = true;
                Visible = false;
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
                    PaymentPost.PostImprestMemo(Rec);
                end;
            }
            action(Print)
            {
                Promoted = true;
                PromotedIsBig = true;
                Image = Report;
                PromotedCategory = Report;

                trigger OnAction()
                begin
                    //Ushindi changes
                    IF Status<>Status::Released THEN
                    ERROR(Text002);
                    IF Status=Status::Released THEN BEGIN
                     SETRANGE("No.","No.");
                     REPORT.RUN(57001,TRUE,TRUE,Rec);
                     RESET;
                     END;
                end;
            }
            action("Create Imprest")
            {
                Promoted = true;
                Image = CreateForm;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    //add pv from claims
                    //added on 27/04/2017
                    Usersetup.GET(USERID);
                    Usersetup.TESTFIELD(Usersetup."Process Claims",Usersetup."Process Claims"=TRUE);
                    IF CONFIRM(Text004,FALSE,"No.") THEN
                    BEGIN
                        Memoheaders.RESET;
                        Memoheaders.SETRANGE(Memoheaders."No.","No.");
                        IF Memoheaders.FIND('-') THEN
                        BEGIN

                          SafariMembers.RESET;
                          SafariMembers.SETRANGE("Imprest Memo No.",Memoheaders."No.");
                          SafariMembers.SETRANGE(SafariMembers.Type,SafariMembers.Type::Person);
                          IF SafariMembers.FIND('-') THEN
                          //BEGIN
                          //IF SafariMembers.Type = SafariMembers.Type::Person THEN
                          BEGIN
                            REPEAT
                                    //get the no. series
                              CashMgt.RESET;
                              IF CashMgt.FIND('-') THEN
                              BEGIN
                                  Noseries := CashMgt."Imprest Nos";
                              END;

                              LineNo:=1000;
                              Imprestheaders.INIT;
                              Imprestheaders."No.":=NoSeriesMgt.GetNextNo(Noseries, Imprestheaders.Date);
                              Imprestheaders.Date:=TODAY;
                              Imprestheaders."Account Type" := Imprestheaders."Account Type"::Customer;
                              Imprestheaders."Account No." := SafariMembers."No.";
                              Imprestheaders."Account Name" := SafariMembers.Name;
                              Imprestheaders."Payment Type":= Imprestheaders."Payment Type"::Imprest;

                              //add the userid of the safari members
                              Usersetup.RESET;
                              Usersetup.SETRANGE("Resource No",Imprestheaders."Account No.");
                              IF Usersetup.FIND('-') THEN
                              BEGIN
                                Imprestheaders."Created By":=Usersetup."User ID";
                              END;

                              Imprestheaders."Travel Date" := Memoheaders."Start Date";
                              Imprestheaders."Document Type" := Imprestheaders."Document Type"::Imprest;
                              Imprestheaders."Imprest Memo No" := Memoheaders."No.";
                              Imprestheaders."On behalf of":=SafariMembers.Name;
                              Imprestheaders."Shortcut Dimension 1 Code":=Memoheaders."Global Dimension 1 Code";
                              //Imprestheaders.VALIDATE(Imprestheaders."Shortcut Dimension 1 Code");
                              Imprestheaders."Shortcut Dimension 2 Code":=Memoheaders."Global Dimension 2 Code";
                              //Imprestheaders.VALIDATE(Imprestheaders."Shortcut Dimension 2 Code");
                              Imprestheaders."Shortcut Dimension 3 Code":=Memoheaders."Shortcut Dimension 3 Code";
                              //Imprestheaders.VALIDATE(Imprestheaders."Shortcut Dimension 3 Code");
                              Imprestheaders."Shortcut Dimension 4 Code":=Memoheaders."Shortcut Dimension 4 Code";
                              //Imprestheaders.VALIDATE(Imprestheaders."Shortcut Dimension 4 Code");
                              Imprestheaders.INSERT;


                              Imprestlines.INIT;
                              Imprestlines."Line No":=LineNo;
                              Imprestlines.No := Imprestheaders."No.";
                              Imprestlines."Account Type":=Imprestlines."Account Type"::"G/L Account";
                              Imprestlines."Account No.":= SafariMembers."G/L Account";
                              Imprestlines.VALIDATE(Imprestlines."Account No.");
                              Imprestlines.Purpose := SafariMembers."Work Type";
                              Imprestlines.Amount:=SafariMembers."Entitlement";
                              Imprestlines.INSERT;
                              LineNo := LineNo+10;

                              IF SafariMembers."Project Lead" = TRUE THEN
                              BEGIN
                                ProjectTeam.RESET;
                                ProjectTeam.SETRANGE(ProjectTeam."Imprest Memo No.","No.");
                                ProjectTeam.SETRANGE(ProjectTeam.Type,ProjectTeam.Type::Machine);
                                IF ProjectTeam.FIND('-') THEN
                                //IF ProjectTeam.Type = ProjectTeam.Type::Machine THEN
                                BEGIN
                                  REPEAT
                                    Imprestlines.INIT;
                                    Imprestlines."Line No":=LineNo;
                                    Imprestlines.No := Imprestheaders."No.";
                                    Imprestlines."Account Type":=Imprestlines."Account Type"::"G/L Account";
                                    Imprestlines."Account No.":= ProjectTeam."G/L Account";
                                    Imprestlines.VALIDATE(Imprestlines."Account No.");
                                    Imprestlines.Purpose := ProjectTeam."Work Type";
                                    Imprestlines.Amount:=ProjectTeam."Expected Maintenance Cost";
                                    Imprestlines.INSERT;
                                    LineNo := LineNo+10;

                                UNTIL ProjectTeam.NEXT=0;
                                END;

                              Othercost.RESET;
                              Othercost.SETRANGE(Othercost."Imprest Memo No.","No.");
                              IF Othercost.FIND('-') THEN
                              BEGIN
                                REPEAT
                                  Imprestlines.INIT;
                                  Imprestlines."Line No":=LineNo;
                                  Imprestlines.No := Imprestheaders."No.";
                                  Imprestlines."Account Type":=Imprestlines."Account Type"::"G/L Account";
                                  Imprestlines."Account No.":= Othercost."No.";
                                  Imprestlines.VALIDATE(Imprestlines."Account No.");
                                  Imprestlines.Purpose := Othercost."Required For";
                                  Imprestlines.Amount:=Othercost."Line Amount";
                                  Imprestlines.INSERT;
                                  LineNo := LineNo+10;

                                UNTIL Othercost.NEXT=0;
                              END;
                              END;

                            UNTIL SafariMembers.NEXT = 0;
                          END;

                          Memoheaders."Imprest Created":=TRUE;
                          Memoheaders."Date converted" := TODAY;
                          Memoheaders."Time converted" := TIME;
                          Memoheaders."Converted By" := USERID;
                          Memoheaders.MODIFY;

                          END;
                         MESSAGE('Imprest (s) for the imprest memo No. %1 has been processed, Kindly send for approval',"No.");
                    END ELSE
                    ERROR('The payment for claim No. %1 has already been processed.',Memoheaders."No.");
                    //END;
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
        area(Navigation)
        {
            action(Action1000000051)
            {
                ShortcutKey = 'Ctrl+F9';
                Caption = 'Re&lease';
                Image = ReleaseDoc;

                trigger OnAction()
                var
                    ReleasePurchDoc: Codeunit "Release Purchase Document";
                begin
                    Releasememo.PerformManualRelease(Rec);
                end;
            }
            action(Action1000000050)
            {
                Caption = 'Re&open';
                Image = ReOpen;

                trigger OnAction()
                var
                    ReleasePurchDoc: Codeunit "Release Purchase Document";
                begin
                    //added on 20/04/2016
                    Usersetup.GET(USERID);
                    Usersetup.TESTFIELD(Usersetup."Reopen Document",Usersetup."Reopen Document"=TRUE);
                    TESTFIELD("Reason to Reopen");
                      ReopenMemo.PerformManualReopen(Rec);

                    //added on 20/04/2016
                    //increase frequency of reopening to be only once
                    IF "Frequency of Reopen" > 0 THEN
                    BEGIN
                      ERROR('The memo already reopened you can only reopen once');
                    END ELSE
                    BEGIN
                      "Frequency of Reopen" := 1;
                      "Reopened by" := USERID;
                      "Reopened Date" := CURRENTDATETIME;
                      MODIFY;
                    END;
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
        ReopenMemo: Codeunit "Imprest Memo";
        memo: Record "Imprest Memo";
        Releasememo: Codeunit "Imprest Memo";
        Usersetup: Record "User Setup";
        Imprestlines: Record "Imprest Lines";
        Imprestheaders: Record Payments;
        Memolines: Record "PV Lines";
        Memoheaders: Record "Imprest Memo";
        NoSeriesMgt: Codeunit "No. Series";
        CashMgt: Record "Cash Management Setup";
        Noseries: Code[20];
        Text004: Label 'Are you sure you want to create imprest for memo No. %1?';
        SafariMembers: Record "Project Members";
        Othercost: Record "Other Costs";
        LineNo: Integer;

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
        "Document Type":="Document Type"::"Imprest Memo";
    end;
}

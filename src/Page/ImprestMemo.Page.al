page 57033 "Imprest Memo"
{
    DeleteAllowed = false;
    SourceTable = "Imprest Memo";
    SourceTableView = where(Status = filter(Open | "Pending Approval"), Posted = const(false));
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
                field(Project; Project)
                {
                    Importance = Promoted;
                    Visible = false;
                    ShowMandatory = true;
                }
                field("Project Description"; "Project Description")
                {
                    Visible = false;
                    Editable = NOT OpenApprovalEntriesExist;
                }
                field(Subject; Subject)
                {
                    Editable = NOT OpenApprovalEntriesExist;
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
                field("Imprest Naration"; "Imprest Naration")
                {
                    Caption = 'Destination Narations';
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
                field(HOD; HOD)
                {
                    Visible = false;
                    Editable = false;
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
                field("Start Date"; "Start Date")
                {
                    Caption = 'Travel Date';
                    Visible = true;
                }
                field("No. of days"; "No. of days")
                {
                    NotBlank = true;
                }
                field("End Date"; "End Date")
                {
                    Visible = false;
                }
                field("Return Date"; "Return Date")
                {
                    Visible = true;
                }
                field("Due Date"; "Due Date")
                {
                }
                field("Total Subsistence Allowance"; "Total Subsistence Allowance")
                {
                }
                field("Total Transport Costs"; "Total Transport Costs")
                {
                    Editable = false;
                }
                field("Total Fuel Costs"; "Total Fuel Costs")
                {
                }
                field("Total Maintenance Costs"; "Total Maintenance Costs")
                {
                }
                field("Total Casuals Cost"; "Total Casuals Cost")
                {
                    Visible = true;
                }
                field("Total Other Costs"; "Total Other Costs")
                {
                }
                field(Job; Job)
                {
                    NotBlank = true;
                }
                field("Job Name"; "Job Name")
                {
                    Editable = false;
                }
                field("Job  Task"; "Job  Task")
                {
                    NotBlank = true;
                }
                field("Job Task Name"; "Job Task Name")
                {
                    Editable = false;
                }
                field("Job Task Budget"; "Job Task Budget")
                {
                    Editable = false;
                }
                field(Commitments; Commitments)
                {
                }
                field("Job Task Remaining Amount"; "Job Task Remaining Amount")
                {
                    Editable = false;
                }
                field("Vote Item"; "Vote Item")
                {
                    Editable = true;
                }
                field("Vote Amount"; "Vote Amount")
                {
                }
                field("Actual to Date"; "Actual to Date")
                {
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    Visible = false;
                }
                field("Unit  Name"; "Unit  Name")
                {
                    Caption = 'Section Name';
                    Visible = false;
                }
                field("Department Code"; "Department Code")
                {
                    Editable = false;
                }
                field("Department Name"; "Department Name")
                {
                    Visible = false;
                }
                field("Directorate Code"; "Directorate Code")
                {
                    NotBlank = true;
                    Editable = false;
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                    NotBlank = true;
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                    NotBlank = true;
                }
                field("Shortcut Dimension 3 Code"; "Shortcut Dimension 3 Code")
                {
                    NotBlank = true;
                }
                field("Shortcut Dimension 4 Code"; "Shortcut Dimension 4 Code")
                {
                    NotBlank = true;
                }
                field(Division; Division)
                {
                    Editable = false;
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
                field(Status; Status)
                {
                    Editable = false;
                }
                field("Archive Document"; "Archive Document")
                {
                    Editable = false;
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
                SubPageLink = "Imprest Memo No." = field("No."), Type = const(Person);
                Caption = 'Team';
                UpdatePropagation = Both;
            }
            part("Fuel/Maintenance"; Fuel)
            {
                SubPageLink = "Imprest Memo No." = field("No."), Type = const(Machine);
                Editable = NOT OpenApprovalEntriesExist;
                UpdatePropagation = Both;
            }
            part(Control1000000021; "Execution Plan")
            {
                SubPageLink = "Imprest Memo No." = field("No.");
                Visible = false;
                Editable = NOT OpenApprovalEntriesExist;
                UpdatePropagation = Both;
            }
            part(Control1000000022; Casuals)
            {
                SubPageLink = "Imprest Memo No." = field("No.");
                Visible = true;
                Editable = NOT OpenApprovalEntriesExist;
                UpdatePropagation = Both;
            }
            part(Control1000000023; "Other Costs")
            {
                SubPageLink = "Imprest Memo No." = field("No.");
                Editable = NOT OpenApprovalEntriesExist;
                UpdatePropagation = Both;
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
                    TESTFIELD("Shortcut Dimension 1 Code");
                    TESTFIELD("Shortcut Dimension 4 Code");
                    TESTFIELD("Return Date");
                    TESTFIELD("Imprest Naration");
                    TESTFIELD(Job);
                    TESTFIELD("Job  Task");
                    Safari.RESET;
                    Safari.SETRANGE("Imprest Memo No.","No.");
                    IF Safari.FINDSET THEN BEGIN
                      IF Safari."Vote Item"=''
                        THEN BEGIN
                          //ERROR('Kindly fill in the Vote Item before Sending Document for Approval');
                          END
                      END;

                    //Check if employees under other cost are on the safari team
                    OtherCosts.RESET;
                    OtherCosts.SETRANGE("Imprest Memo No.","No.");
                    IF OtherCosts.FINDSET THEN BEGIN
                      REPEAT
                        Safari.RESET;
                        Safari.SETRANGE("Imprest Memo No.","No.");
                        Safari.SETRANGE("No.",OtherCosts."Employee No.");
                        IF NOT Safari.FINDSET THEN BEGIN
                          ERROR('Employee %1 under other cost must be included in the safari team',OtherCosts."Employee No.");

                        END;
                        UNTIL OtherCosts.NEXT=0;
                        END;

                    //check if the requester is part of the team


                    //****Commented by Morris*****//
                    ProjectTeam.RESET;
                    ProjectTeam.SETRANGE(ProjectTeam."No.",Requestor);
                    IF ProjectTeam.FINDFIRST= FALSE THEN
                      ERROR(Text001);

                      //ensure at least one safari team exists to do the surrender

                      //

                    CALCFIELDS("Total Subsistence Allowance","Total Fuel Costs","Total Maintenance Costs","Total Casuals Cost","Total Other Costs");
                    TotalImprestAmount:="Total Subsistence Allowance"+"Total Fuel Costs"+"Total Maintenance Costs"+"Total Casuals Cost"+"Total Other Costs";
                     // CashMgmtSetup.GET;
                     // IF (CashMgmtSetup."Check Budget Vailability"=TRUE) THEN BEGIN
                      IF (TotalImprestAmount>"Job Task Remaining Amount") THEN
                         ERROR('Applied imprest Memo of Amount (%1) is more than Available Amount (%2)',TotalImprestAmount,"Job Task Remaining Amount");
                     // END;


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
            action(DocAttach)
            {
                Caption = 'Attachments';
                ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';
                ApplicationArea = All;
                Promoted = true;
                PromotedIsBig = true;
                Image = Attach;
                PromotedCategory = Category5;
                PromotedOnly = true;

                trigger OnAction()
                var
                    DocumentAttachmentDetails: Page "Document Attachment Details";
                    RecRef: RecordRef;
                begin
                    RecRef.GETTABLE(Rec);
                    DocumentAttachmentDetails.OpenForRecRef(RecRef);
                    DocumentAttachmentDetails.RUN;
                    /*
                    ELSE
                    RecRef.GETTABLE(Rec);
                    DocumentAttachmentDetails.OpenForRecRef(RecRef);
                    DocumentAttachmentDetails.RUN;
                    //*/
                    /*RecRef.GETTABLE(Rec);
                    DocumentAttachmentDetails.OpenForRecRef(RecRef);
                    DocumentAttachmentDetails.RUNMODAL;
                    */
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
                    ///Showing Approvals 16.10.2019 Hunaina
                    ApprovalEntries.SetRecordFilters(DATABASE::"Imprest Memo",BC14Compatibility.ApprovalDocumentType("Document Type"),"No.");
                    ApprovalEntries.SetRecordFilters(DATABASE::"Imprest Memo","Approval Document Type"::"Imprest Memo","No.");
                    ApprovalEntries.RUN;
                    ///End 16.10.2019 Hunaina

                    /*ApprovalEntries.SetRecordFilters(DATABASE::"Imprest Memo","Approval Document Type"::"Imprest Memo","No.");
                    ApprovalEntries.RUN;*/
                     //ApprovalsMgmt.OpenApprovalEntriesPage(RECORDID);
                end;
            }
            action(Action1000000048)
            {
                ShortcutKey = 'Ctrl+F9';
                Caption = 'Re&lease';
                Promoted = true;
                Image = ReleaseDoc;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    ReleasePurchDoc: Codeunit "Release Purchase Document";
                begin
                    TESTFIELD("Reason to Reopen");
                    usersetup.GET(USERID);
                    usersetup.TESTFIELD(usersetup."Reopen Document",usersetup."Reopen Document"=TRUE);
                    TESTFIELD("Reason to Reopen");
                    IF NOT CONFIRM('Are you sure you want to Release this document?', TRUE) THEN BEGIN
                      ERROR('Document not Released!');
                      END;
                      Status:=Status::Released;
                      MODIFY;
                      MESSAGE('Released Successfully!');
                    //Releasememo.PerformManualRelease(Rec);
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
            group(Action33)
            {
                Caption = 'Approval';
                action(Approve)
                {
                    Caption = 'Approve';
                    ToolTip = 'Approve the requested changes.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;
                    PromotedIsBig = true;
                    Image = Approve;
                    PromotedCategory = Category4;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.ApproveRecordApprovalRequest(RECORDID);
                    end;
                }
                action(Reject)
                {
                    Caption = 'Reject';
                    ToolTip = 'Reject the requested changes.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;
                    PromotedIsBig = true;
                    Image = Reject;
                    PromotedCategory = Category4;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.RejectRecordApprovalRequest(RECORDID);
                    end;
                }
                action(Delegate)
                {
                    Caption = 'Delegate';
                    ToolTip = 'Delegate the requested changes to the substitute approver.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;
                    Image = Delegate;
                    PromotedCategory = Category4;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.DelegateRecordApprovalRequest(RECORDID);
                    end;
                }
                action(Comment)
                {
                    Caption = 'Comments';
                    ToolTip = 'View or add comments for the record.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Visible = NOT OpenApprovalEntriesExist;
                    Image = ViewComments;
                    PromotedCategory = Category4;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.GetApprovalComment(Rec);
                    end;
                }
                action(DocAttach1)
                {
                    Caption = 'Attach Documents';
                    ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';
                    ApplicationArea = All;
                    Promoted = true;
                    Visible = false;
                    PromotedIsBig = true;
                    Image = Attach;
                    PromotedCategory = Category5;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        DocumentAttachmentDetails: Page "Document Attachment Details";
                        RecRef: RecordRef;
                    begin
                        /*RecRef.GETTABLE(Rec);
                        DocumentAttachmentDetails.OpenForRecRef(RecRef);
                        DocumentAttachmentDetails.RUN;*/
                        /*
                        ELSE
                        RecRef.GETTABLE(Rec);
                        DocumentAttachmentDetails.OpenForRecRef(RecRef);
                        DocumentAttachmentDetails.RUN;
                        //*/
                        /*RecRef.GETTABLE(Rec);
                        DocumentAttachmentDetails.OpenForRecRef(RecRef);
                        DocumentAttachmentDetails.RUNMODAL;
                        */
                        DMSManagement.UploadImprestDocuments("No.",'Imprest Applications',RECORDID)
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
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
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
        TotalImprestAmount: Decimal;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        Purch: Record "Imprest Memo";
        Safari: Record "Project Members";
        CashMgmtSetup: Record "Cash Management Setup";
        DocumentServiceManagement: Codeunit "Document Service Management";
        DMSManagement: Codeunit "DMS Management";
        OtherCosts: Record "Other Costs";

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
    begin
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(RECORDID);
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

    trigger OnAfterGetCurrRecord()
    begin
        SetControlAppearance;
    end;
}

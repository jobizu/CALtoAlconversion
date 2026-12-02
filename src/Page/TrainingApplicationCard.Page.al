page 69221 "Training Application Card"
{
    DeleteAllowed = false;
    SourceTable = "Training Requests";
    PageType = Card;
    PromotedActionCategories = 'New,Process,Reports,Functions,Show';

    layout
    {
        area(Content)
        {
            group(Control1102755000)
            {
                Caption = 'General';
                field(Code; Code)
                {
                    Editable = "Application NoEditable";
                }
                field("Application Date"; "Application Date")
                {
                }
                field("Employee No."; "Employee No.")
                {
                }
                field("Employee Name"; "Employee Name")
                {
                }
                field("Date of First Appointment"; "Date of First Appointment")
                {
                }
                field(Designation; Designation)
                {
                }
                field("Course Title"; "Course Title")
                {
                    TableRelation = "Training Needs";
                    Editable = "Course TitleEditable";
                }
                field(Description; Description)
                {
                }
                field("Purpose of Training"; "Purpose of Training")
                {
                    Editable = false;
                    MultiLine = false;
                }
                field(Location; Location)
                {
                }
                field(Provider; Provider)
                {
                }
                field("Provider Name"; "Provider Name")
                {
                    Editable = false;
                }
                field("Tentative Start DateTime"; "Start DateTime")
                {
                }
                field("Tentative End DateTime"; "End DateTime")
                {
                }
                field(Duration; Duration)
                {
                }
                field("Duration Units"; "Duration Units")
                {
                }
                field("Approved Cost"; "Approved Cost")
                {
                    Editable = false;
                }
                field("Actual Start Date"; "Actual Start Date")
                {
                }
                field("Actual End Date"; "Actual End Date")
                {
                }
                field("Mode of study"; "Mode of study")
                {
                }
                field("Bondage Period"; "Bondage Period")
                {
                    Caption = 'Training Bond Period';
                }
                field("Bondage End Date"; "Bondage End Date")
                {
                }
                field("No. of Participants"; "No. of Participants")
                {
                    Editable = false;
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                    Editable = "Responsibility CenterEditable";
                }
                field(Status; Status)
                {
                    Editable = true;
                    Style = StrongAccent;
                    StyleExpr = TRUE;
                }
            }
        }
        area(FactBoxes)
        {
            part(Control1102755004; "Trainings Factbox")
            {
                SubPageLink = Code = field(Code);
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1102755033)
            {
                Caption = '&Show';
                action(Action1102755053)
                {
                    Caption = 'Comments';
                    Promoted = true;
                    Image = Comment;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    var
                        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",None,"Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,Receipt,"Staff Claim","Staff Advance",AdvanceSurrender,"Bank Slip",Grant,"Grant Surrender","Employee Requisition","Leave Application","Training Application","Transport Requisition";
                    begin
                        DocumentType:=DocumentType::"Training Application";

                        /*ApprovalComments.Setfilters(DATABASE::"HR Training Applications",DocumentType,Code);
                        ApprovalComments.SetUpLine(DATABASE::"HR Training Applications",DocumentType,Code);
                        ApprovalComments.RUN;*/
                    end;
                }
            }
            group(Action1102755036)
            {
                Caption = 'F&unctions';
                action(Action1102755037)
                {
                    Caption = '&Approvals';
                    Promoted = true;
                    Image = Approvals;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    var
                        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",None,"Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,Receipt,"Staff Claim","Staff Advance",AdvanceSurrender,"Bank Slip",Grant,"Grant Surrender","Employee Requisition","Leave Application","Training Application","Transport Requisition";
                        ApprovalEntries: Page "Approval Entries";
                    begin
                        /*DocumentType:=DocumentType::"Training Application";
                        ApprovalEntries.SetRecordFilters(DATABASE::"HR Training Applications",BC14Compatibility.ApprovalDocumentType(DocumentType),Code);
                        ApprovalEntries.RUN;*/
                    end;
                }
                action(Action1102755038)
                {
                    Caption = '&Send Approval &Request';
                    Promoted = true;
                    Image = SendApprovalRequest;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        /*TESTFIELDS;

                        IF CustomApprovalsMgmt.CheckTrainingAppApprovalsWorkflowEnabled(Rec) THEN
                          CustomApprovalsMgmt.OnSendTrainingAppForApproval(Rec);
                        */

                        Status := Status::Approved;
                        MODIFY;
                    end;
                }
                action(Action1102755039)
                {
                    Caption = '&Cancel Approval request';
                    Promoted = true;
                    Image = Cancel;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        IF CONFIRM('Are you sure you want to cancel the approval request',TRUE)=FALSE THEN EXIT;
                        //ApprovalMgt.CancelTrainingAppApprovalReq(Rec,TRUE,TRUE);
                    end;
                }
                action(Action1102755041)
                {
                    Caption = '&Print';
                    Promoted = true;
                    Image = PrintForm;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        TESTFIELD(Status,Status::Approved);

                        HRTrainingApplications.SETRANGE(HRTrainingApplications.Code,Code);
                        IF HRTrainingApplications.FIND('-') THEN
                        REPORT.RUN(69122,TRUE,TRUE,HRTrainingApplications);
                    end;
                }
                action("<A ction1102755042>")
                {
                    Caption = 'Re-Open';
                    Promoted = true;
                    Visible = false;
                    Image = ReOpen;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        OpenDoc.ReleaseTrainingApp(Rec)
                    end;
                }
                action(Action1000000000)
                {
                    RunObject = page "Training Participants List";
                    Caption = 'Training Participants';
                    RunPageLink = "Training Code" = field("Course Title");
                    Promoted = true;
                    Image = PersonInCharge;
                    PromotedCategory = Category4;
                }
                action(ImportParticipants)
                {
                    Caption = 'Import Participants';

                    trigger OnAction()
                    begin
                        RESET;
                        SETFILTER(Code,Code);
                        REPORT.RUN(69120,TRUE,TRUE,Rec);
                        RESET;
                    end;
                }
            }
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
        HREmp: Record Employee;
        EmpNames: Text[40];
        sDate: Date;
        HRTrainingApplications: Record "Training Requests";
        ApprovalMgt: Codeunit "Approvals Mgmt.";
        ApprovalComments: Page "Approval Comments";
        "Responsibility CenterEditable": Boolean;
        "Application NoEditable": Boolean;
        "Employee No.Editable": Boolean;
        "Employee NameEditable": Boolean;
        "Employee DepartmentEditable": Boolean;
        "Purpose of TrainingEditable": Boolean;
        "Course TitleEditable": Boolean;
        HRTrainingNeed: Record "Training Needs";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
        OpenDoc: Codeunit "Release Approval Document";

    procedure TESTFIELDS()
    begin
        TESTFIELD("Course Title");
        TESTFIELD("Start DateTime");
        TESTFIELD("End DateTime");
        //TESTFIELD("Duration Units");
        TESTFIELD(Duration);
        TESTFIELD("Approved Cost");
        TESTFIELD(Location);
        TESTFIELD(Provider);
        TESTFIELD("Purpose of Training");
    end;

    trigger OnInit()
    begin
        "Course TitleEditable" := TRUE;
        "Purpose of TrainingEditable" := TRUE;
        "Employee DepartmentEditable" := TRUE;
        "Employee NameEditable" := TRUE;
        "Employee No.Editable" := TRUE;
        "Application NoEditable" := TRUE;
        "Responsibility CenterEditable" := TRUE;
    end;

    trigger OnAfterGetRecord()
    begin

        IF Status=Status::Open THEN BEGIN
        "Responsibility CenterEditable" :=TRUE;
        "Application NoEditable" :=TRUE;
        "Employee No.Editable" :=TRUE;
        "Employee NameEditable" :=TRUE;
        "Employee DepartmentEditable" :=TRUE;
        "Purpose of TrainingEditable" :=TRUE;
        "Course TitleEditable" :=TRUE;
        END ELSE BEGIN
        "Responsibility CenterEditable" :=FALSE;
        "Application NoEditable" :=FALSE;
        "Employee No.Editable" :=FALSE;
        "Employee NameEditable" :=FALSE;
        "Employee DepartmentEditable" :=FALSE;
        "Purpose of TrainingEditable" :=FALSE;
        "Course TitleEditable" :=FALSE;
        END;
    end;
}

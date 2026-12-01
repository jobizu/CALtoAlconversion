page 69236 "Employee Requisition Card"
{
    InsertAllowed = true;
    DeleteAllowed = false;
    SourceTable = "Employee Requisitions";
    PageType = Card;
    PromotedActionCategories = 'New,Process,Report,Functions,Job';

    layout
    {
        area(Content)
        {
            group(Control1102755000)
            {
                Caption = 'General';
                field("Requisition No."; "Requisition No.")
                {
                    Importance = Promoted;
                    Editable = false;
                }
                field("Requisition Date"; "Requisition Date")
                {
                    Importance = Promoted;
                    Editable = false;
                }
                field(Requestor; Requestor)
                {
                    Importance = Promoted;
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                    Caption = 'Center';
                    Importance = Promoted;
                }
                field("Job ID"; "Job ID")
                {
                    TableRelation = "Company Jobs"."Job ID";
                    Importance = Promoted;
                    Editable = "Job IDEditable";
                }
                field("Job Description"; "Job Description")
                {
                }
                field("Job Title"; "Job Title")
                {
                    Editable = false;
                }
                field("Job Grade"; "Job Grade")
                {
                    Enabled = false;
                }
                field("Reason For Request"; "Reason For Request")
                {
                    Editable = "Reason For RequestEditable";
                }
                field("Type of Contract Required"; "Type of Contract Required")
                {
                }
                field(Priority; Priority)
                {
                    Editable = PriorityEditable;
                }
                field("Vacant Positions"; "Vacant Positions")
                {
                    Importance = Promoted;
                }
                field("Required Positions"; "Required Positions")
                {
                    Importance = Promoted;
                    Editable = "Required PositionsEditable";
                }
                field("Closing Date"; "Closing Date")
                {
                    Importance = Promoted;
                    Editable = "Closing DateEditable";
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                }
                field("Requisition Type"; "Requisition Type")
                {
                    Caption = 'Advertisement Type';
                    Importance = Promoted;
                }
                field(Closed; Closed)
                {
                }
                field(Status; Status)
                {
                    Importance = Promoted;
                    Style = StrongAccent;
                    StyleExpr = TRUE;
                }
            }
            group(Control1905666001)
            {
                Caption = 'Additional Information';
                field("Any Additional Information"; "Any Additional Information")
                {
                    Editable = AnyAdditionalInformationEditab;
                }
                field("Reason for Request(Other)"; "Reason for Request(Other)")
                {
                    Editable = ReasonforRequestOtherEditable;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1102755020; Outlook)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1102755016)
            {
                Caption = 'Fu&nctions';
                action(Action1102755014)
                {
                    Caption = 'Advertise';
                    Promoted = true;
                    Image = Salutation;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        IF Status<>Status::Approved THEN ERROR('The job position should first be approved');

                        /*HREmp.RESET;
                        HREmp.SETRANGE(HREmp."No.");
                        REPEAT
                        HREmp.TESTFIELD(HREmp."Company E-Mail");
                        SMTP.CreateMessage('Job Advertisement','info@leventis.com',HREmp."Company E-Mail",
                        'Leventis Job Vacancy','A vacancy with the job description' +"Job Description"+'is open for applications',TRUE);
                        SMTP.Send();
                        UNTIL HREmp.NEXT=0;*/

                        TESTFIELD("Requisition Type","Requisition Type"::"Internal");

                        HREmp.SETRANGE(HREmp.Status,HREmp.Status::Active);
                        IF HREmp.FIND('-') THEN

                        //GET E-MAIL PARAMETERS FOR JOB APPLICATIONS
                        HREmailParameters.RESET;
                        HREmailParameters.SETRANGE(HREmailParameters."Associate With",HREmailParameters."Associate With"::"Vacancy Advertisements");
                        IF HREmailParameters.FIND('-') THEN
                        BEGIN
                             REPEAT
                             HREmp.TESTFIELD(HREmp."Company E-Mail");
                             SMTP.Create(HREmp."Company E-Mail", HREmailParameters.Subject, 'Dear'+' '+ HREmp."First Name" +' '+
                             HREmailParameters.Body+' '+"Job Title" +' '+ HREmailParameters."Body 2"+' '+ FORMAT("Closing Date")+'. '+
                             HREmailParameters."Body 3", TRUE);
                             if not smtpEmail.Send(SMTP, Enum::"Email Scenario"::Default) then
                                 Error(GetLastErrorText());
                             UNTIL HREmp.NEXT=0;

                        MESSAGE('All Employees have been notified about this vacancy');
                        END;
                    end;
                }
                action(Action1102755006)
                {
                    Caption = 'Mark as Closed/Open';
                    Promoted = true;
                    Image = ReopenCancelled;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        IF Closed THEN
                        BEGIN
                          IF NOT CONFIRM('Are you sure you want to Re-Open this Document',FALSE) THEN EXIT;
                          Closed:=FALSE;
                          MODIFY;
                          MESSAGE('Employee Requisition %1 has been Re-Opened',"Requisition No.");

                        END ELSE
                        BEGIN
                          IF NOT CONFIRM('Are you sure you want to close this Document',FALSE) THEN EXIT;
                          Closed:=TRUE;
                          MODIFY;
                          MESSAGE('Employee Requisition %1 has been marked as Closed',"Requisition No.");
                        END;
                    end;
                }
                action(Action1102755004)
                {
                    Caption = '&Print';
                    Promoted = true;
                    Image = PrintReport;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        HREmpReq.RESET;
                        HREmpReq.SETRANGE(HREmpReq."Requisition No.","Requisition No.");
                        IF HREmpReq.FIND('-') THEN
                        REPORT.RUN(55489,TRUE,TRUE,HREmpReq);
                    end;
                }
                action(Action1)
                {
                    Caption = '&Send Mail to HR to add vacant position';
                    Promoted = true;
                    Visible = false;
                    PromotedIsBig = false;
                    Image = Email;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        objEmp.RESET;
                        objEmp.SETRANGE(objEmp."Global Dimension 2 Code","Global Dimension 2 Code");
                        objEmp.SETRANGE(objEmp.HR,TRUE);
                        IF objEmp.FIND('-') THEN
                        BEGIN
                          IF objEmp."Company E-Mail"='' THEN ERROR('THe HR doesnt have an email Account');
                          //**********************send mail**********************************

                          MESSAGE('EMail Sent');
                        END ELSE
                        BEGIN
                         MESSAGE('There is no employee marked as HR in that department');
                        END;
                    end;
                }
                action(Action1102755002)
                {
                    Caption = 'Re-Open';
                    Promoted = true;
                    Visible = false;
                    Image = ReOpen;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    begin
                        Status:=Status::New;
                        MODIFY;
                    end;
                }
            }
            group(Action1000000003)
            {
                Caption = 'Request Approval';
                action(SendApprovalRequest)
                {
                    Caption = 'Send A&pproval Request';
                    Promoted = true;
                    Enabled = NOT OpenApprovalEntriesExist;
                    Image = SendApprovalRequest;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    begin
                        //IF ApprovalsMgmt.CheckSalesApprovalsWorkflowEnabled(Rec) THEN
                          //ApprovalsMgmt.OnSendSalesDocForApproval(Rec);
                          IF CONFIRM('Send Document for Approval?',TRUE)=FALSE THEN EXIT;
                        Status:=Status::Approved;
                        MESSAGE('Approved!');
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
                        //ApprovalsMgmt.OnCancelSalesApprovalRequest(Rec);
                        IF CONFIRM('Cancel Document?',TRUE)=FALSE THEN EXIT;
                        Status:=Status::New;
                        MESSAGE('Cancelled!');
                    end;
                }
            }
            group(Action1102755030)
            {
                Caption = 'Job';
                action(Action1102755031)
                {
                    Caption = 'Requirements';
                    Promoted = true;
                    Visible = false;
                    Image = JobListSetup;
                    PromotedCategory = Category5;
                }
                action(Action1102755032)
                {
                    Caption = 'Responsibilities';
                    Promoted = true;
                    Visible = false;
                    Image = JobResponsibility;
                    PromotedCategory = Category5;
                }
            }
        }
    }

    var
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",None,"Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,Receipt,"Staff Claim","Staff Advance",AdvanceSurrender,"Bank Slip",Grant,"Grant Surrender","Employee Requisition","Leave Application","Training Requisition","Transport Requisition",JV,"Grant Task","Concept Note",Proposal,"Job Approval","Disciplinary Approvals",GRN,Clearence,Donation,Transfer,PayChange,Budget,GL;
        ApprovalEntries: Page "Approval Entries";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        HREmpReq: Record "Employee Requisitions";
        SMTP: Codeunit "Email Message";
        smtpEmail: Codeunit Email;
        HRSetup: Record "Human Resources Setup";
        CTEXTURL: Text[30];
        HREmp: Record Employee;
        HREmailParameters: Record "Hr E-Mail Parameters";
        ContractDesc: Text[30];
        HRLookupValues: Record "HR Lookup Values";
        "Requisition No.Editable": Boolean;
        "Requisition DateEditable": Boolean;
        "Job IDEditable": Boolean;
        "Responsibility CenterEditable": Boolean;
        "Reason For RequestEditable": Boolean;
        ReasonforRequestOtherEditable: Boolean;
        PriorityEditable: Boolean;
        "Closing DateEditable": Boolean;
        "Requisition TypeEditable": Boolean;
        "Required PositionsEditable": Boolean;
        AnyAdditionalInformationEditab: Boolean;
        TypeofContractRequiredEditable: Boolean;
        DimValue: Record "Dimension Value";
        objEmp: Record Employee;
        Obj: BigText;
        ObjInstr: InStream;
        ObjOutStr: OutStream;
        Obstxt: Text;
        Rectxt: Text;
        Obj1: BigText;
        ObjInstr1: InStream;
        ObjOutStr1: OutStream;
        Obstxt1: Text;
        Positions: Record "Company Jobs";

    procedure TESTFIELDS()
    begin
        TESTFIELD("Job ID");
        TESTFIELD("Closing Date");
        TESTFIELD("Type of Contract Required");
        TESTFIELD("Requisition Type");
        TESTFIELD("Required Positions");
        IF "Reason For Request"="Reason For Request"::Other THEN
        TESTFIELD("Reason for Request(Other)");
    end;

    procedure UpdateControls()
    begin

        IF Status=Status::New THEN BEGIN
        "Requisition No.Editable" :=TRUE;
        "Requisition DateEditable" :=TRUE;
        "Job IDEditable" :=TRUE;
        "Responsibility CenterEditable" :=TRUE;
        "Reason For RequestEditable" :=TRUE;
        ReasonforRequestOtherEditable :=TRUE;
        PriorityEditable :=TRUE;
        "Closing DateEditable" :=TRUE;
        "Requisition TypeEditable" :=TRUE;
        "Required PositionsEditable" :=TRUE;
        "Required PositionsEditable" :=TRUE;
        AnyAdditionalInformationEditab :=TRUE;
        TypeofContractRequiredEditable :=TRUE;
        END ELSE BEGIN
        "Requisition No.Editable" :=FALSE;
        "Requisition DateEditable" :=FALSE;
        "Job IDEditable" :=FALSE;
        "Responsibility CenterEditable" :=FALSE;
        "Reason For RequestEditable" :=FALSE;
        ReasonforRequestOtherEditable :=FALSE;
        PriorityEditable :=FALSE;
        "Closing DateEditable" :=FALSE;
        "Requisition TypeEditable" :=FALSE;
        "Required PositionsEditable" :=FALSE;
        "Required PositionsEditable" :=FALSE;
        AnyAdditionalInformationEditab :=FALSE;

        TypeofContractRequiredEditable :=FALSE;
        END;
    end;

    trigger OnInit()
    begin
        TypeofContractRequiredEditable := TRUE;
        AnyAdditionalInformationEditab := TRUE;
        "Required PositionsEditable" := TRUE;
        "Requisition TypeEditable" := TRUE;
        "Closing DateEditable" := TRUE;
        PriorityEditable := TRUE;
        ReasonforRequestOtherEditable := TRUE;
        "Reason For RequestEditable" := TRUE;
        "Responsibility CenterEditable" := TRUE;
        "Job IDEditable" := TRUE;
        "Requisition DateEditable" := TRUE;
        "Requisition No.Editable" := TRUE;
    end;

    trigger OnAfterGetRecord()
    begin
        UpdateControls;

        HRLookupValues.SETRANGE(HRLookupValues.Code,"Type of Contract Required");
        IF HRLookupValues.FIND('-') THEN
        ContractDesc:=HRLookupValues.Description;

        /*
        Positions.RESET;
        Positions.SETRANGE("Job ID","Job ID");
        IF Positions.FINDSET() THEN
          "Job Description":=Positions."Job Description";
        //CALCFIELDS("Job Description");
        //"Job Description".CREATEINSTREAM(ObjInstr);
        Obj.READ(ObjInstr);
        Obstxt:=FORMAT(Obj);
        */
    end;
}

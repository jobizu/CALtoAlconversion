page 69237 "Employee Requisitions List"
{
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    SourceTable = "Employee Requisitions";
    DelayedInsert = false;
    PageType = List;
    CardPageId = "Employee Requisition Card";
    PromotedActionCategories = 'New,Process,Reports,Job,Functions,Employee';
    ShowFilter = true;

    layout
    {
        area(Content)
        {
            repeater(Control1102755000)
            {
                Editable = false;
                field("Requisition No."; "Requisition No.")
                {
                    StyleExpr = TRUE;
                }
                field("Requisition Date"; "Requisition Date")
                {
                    StyleExpr = TRUE;
                }
                field("Job Description"; "Job Description")
                {
                }
                field(Requestor; Requestor)
                {
                }
                field("Reason For Request"; "Reason For Request")
                {
                }
                field("Required Positions"; "Required Positions")
                {
                }
                field("Type of Contract Required"; "Type of Contract Required")
                {
                    Caption = 'Contract';
                    Editable = false;
                }
                field("Closing Date"; "Closing Date")
                {
                }
                field(Closed; Closed)
                {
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
            systempart(Control1102755008; Outlook)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1102755030)
            {
                Caption = 'Job';
                action(Action1102755032)
                {
                    RunObject = page "HR Job Requirement Lines";
                    Caption = 'Requirements';
                    RunPageLink = "Job Id" = field("Job ID");
                    Promoted = true;
                    Image = JobListSetup;
                    PromotedCategory = Category4;
                }
                action(Action1102755033)
                {
                    RunObject = page "HR Job Responsiblities Lines";
                    Caption = 'Responsibilities';
                    RunPageLink = "Job ID" = field("Job ID");
                    Promoted = true;
                    Image = JobResponsibility;
                    PromotedCategory = Category4;
                }
            }
            group(Action1000000011)
            {
                Caption = 'Fu&nctions';
                action(Action1000000010)
                {
                    Caption = 'Advertise';
                    Promoted = true;
                    Image = Salutation;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    begin
                        /*
                        HREmp.RESET;
                        REPEAT
                        HREmp.TESTFIELD(HREmp."Company E-Mail");
                        SMTP.CreateMessage('Job Advertisement','dgithahu@coretec.co.ke',HREmp."Company E-Mail",
                        'URAIA Job Vacancy','A vacancy with the job description' +"Job Description"+'is open for applications',TRUE);
                        SMTP.Send();
                        UNTIL HREmp.NEXT=0;
                        */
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
                             HREmailParameters.Body+' '+ "Job Description" +' '+ HREmailParameters."Body 2"+' '+ FORMAT("Closing Date")+'. '+
                             HREmailParameters."Body 3", TRUE);
                             if not smtpEmail.Send(SMTP, Enum::"Email Scenario"::Default) then
                                 Error(GetLastErrorText());
                             UNTIL HREmp.NEXT=0;

                        MESSAGE('All Employees have been notified about this vacancy');
                        END;
                    end;
                }
                action(Action1000000006)
                {
                    Caption = 'Mark as Closed/Open';
                    Promoted = true;
                    Image = ReopenCancelled;
                    PromotedCategory = Category5;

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
                action(Action1000000005)
                {
                    Caption = '&Print';
                    Promoted = true;
                    Image = PrintReport;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    begin
                        HREmpReq.RESET;
                        HREmpReq.SETRANGE(HREmpReq."Requisition No.","Requisition No.");
                        IF HREmpReq.FIND('-') THEN
                        REPORT.RUN(53918,TRUE,TRUE,HREmpReq);
                    end;
                }
                action(Action1000000004)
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
            group(Action1000000002)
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
                         // ApprovalsMgmt.OnSendSalesDocForApproval(Rec);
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
                    end;
                }
            }
        }
    }

    var
        HREmp: Record Employee;
        HREmailParameters: Record "Hr E-Mail Parameters";
        SMTP: Codeunit "Email Message";
        smtpEmail: Codeunit Email;
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",None,"Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,Receipt,"Staff Claim","Staff Advance",AdvanceSurrender,"Bank Slip",Grant,"Grant Surrender","Employee Requisition";
        ApprovalEntries: Page "Approval Entries";
        HREmpReq: Record "Employee Requisitions";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        ShowWorkflowStatus: Boolean;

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
}

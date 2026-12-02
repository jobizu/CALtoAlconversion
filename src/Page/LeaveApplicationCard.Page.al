page 69207 "Leave Application Card"
{
    Caption = 'Leave Application';
    DeleteAllowed = false;
    SourceTable = "HR Leave Application";
    PageType = Card;
    PromotedActionCategories = 'New,Process,Report,Functions,Comments';

    layout
    {
        area(Content)
        {
            group(Control1102755000)
            {
                Caption = 'General';
                field("Application Code"; "Application Code")
                {
                    Caption = 'Application No';
                    Importance = Promoted;
                    Editable = false;

                    trigger OnValidate()
                    begin
                        CurrPage.UPDATE;
                    end;
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                    Visible = false;
                    Editable = "Responsibility CenterEditable";
                }
                field("Leave Type"; "Leave Type")
                {
                    Importance = Promoted;
                    Editable = "Leave TypeEditable";

                    trigger OnValidate()
                    var
                        LeaveLedger: Record "HR Leave Ledger Entries";
                        Period: Record "HR Leave Periods";
                    begin
                        IF "Leave Type" = '' THEN BEGIN
                        //Do maternity test
                                 //Test leave ledger entry for any existing maternity leaves this year

                                 //Process range of last open period
                                 Period.RESET;
                                 Period.SETRANGE(Period.Closed,FALSE);
                                 Period.FIND('-');

                                 LeaveLedger.RESET;
                                 LeaveLedger.SETRANGE(LeaveLedger."Staff No.","Employee No");
                                 LeaveLedger.SETRANGE(LeaveLedger."Leave Start Date",Period.Starts,Period.Ends);
                                 LeaveLedger.SETRANGE(LeaveLedger."Leave Type",'MATERNITY');
                                 IF LeaveLedger.FIND('-') THEN BEGIN
                                     ERROR('You cannot apply maternity twice in the same leave period');
                                 END;
                        //*******End do maternity test
                         END;


                        GetLeaveStats("Leave Type");
                        //  CurrPage.UPDATE;
                        //29/05/2019
                        HREmp.GET("Employee No");
                        IF "Leave Type"='ANNUAL' THEN BEGIN
                          IF "Days Applied">dLeft THEN
                           ERROR('Days applied cannot exceed leave balance for this leave');
                        END ELSE BEGIN
                         HRLeaveTypes.RESET;
                         HRLeaveTypes.SETRANGE(HRLeaveTypes.Code,"Leave Type");
                         IF HRLeaveTypes.FIND('-') THEN BEGIN
                          IF "Days Applied">HRLeaveTypes.Days THEN
                           ERROR('Days applied cannot exceed leave balance for this leave');
                         END;

                        END;
                    end;
                }
                field("Days Applied"; "Days Applied")
                {
                    Importance = Promoted;
                    Editable = "Days AppliedEditable";

                    trigger OnValidate()
                    begin
                        HREmp.GET("Employee No");
                        IF "Leave Type"='ANNUAL' THEN BEGIN
                          IF "Days Applied">dLeft THEN
                           ERROR('Days applied cannot exceed leave balance for this leave');
                        END ELSE BEGIN
                         HRLeaveTypes.RESET;
                         HRLeaveTypes.SETRANGE(HRLeaveTypes.Code,"Leave Type");
                         IF HRLeaveTypes.FIND('-') THEN BEGIN
                          IF "Days Applied">HRLeaveTypes.Days THEN
                           ERROR('Days applied cannot exceed leave balance for this leave');
                         END;

                        END;

                        IF "Leave Type" = 'MATERNITY' THEN BEGIN
                        HRLeaveTypes.RESET;
                        HRLeaveTypes.SETRANGE(HRLeaveTypes.Code,"Leave Type");
                        IF HRLeaveTypes.FIND('-') THEN BEGIN
                        IF "Days Applied" < HRLeaveTypes.Days THEN
                        ERROR(TEXT004,HRLeaveTypes.Days);
                        END;
                        END;

                         IF "Days Applied"<0 THEN
                           ERROR('Days applied cannot be less than zero');
                    end;
                }
                field("Start Date"; "Start Date")
                {
                    Importance = Promoted;
                    Editable = "Start DateEditable";
                }
                field("Return Date"; "Return Date")
                {
                    Editable = false;
                }
                // TODO: field control 1102755010 has no SourceExpr
                field("Employee No"; "Employee No")
                {
                    Caption = 'Employee No.';
                    Importance = Promoted;
                }
                field("Employee Name"; "Employee Name")
                {
                    Visible = false;
                    Editable = false;
                }
                field(EmpName; EmpName)
                {
                    Caption = 'Employee Name';
                    Importance = Promoted;
                    Visible = true;
                    Enabled = false;
                    Editable = false;
                }
                field(Designation; Designation)
                {
                    Visible = false;
                }
                field(EmpJobDesc; EmpJobDesc)
                {
                    Caption = 'Job Description';
                    Importance = Promoted;
                    Enabled = false;
                    Editable = false;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    ShowMandatory = true;
                }
                field("Department Name"; "Department Name")
                {
                }
                field("Department Code"; "Department Code")
                {
                    Editable = false;
                }
                field("Directorate Code"; "Directorate Code")
                {
                    Editable = false;
                }
                field(Division; Division)
                {
                    Editable = false;
                }
                field(Supervisor; Supervisor)
                {
                }
                field("Supervisor Name"; "Supervisor Name")
                {
                    Editable = false;
                }
                field("Supervisor E-mail"; "Supervisor E-mail")
                {
                    Editable = false;
                }
                field("Approved days"; "Approved days")
                {
                    Editable = ApprovedDaysEditable;
                }
                // TODO: field control 1102755082 has no SourceExpr
                field(dEarnd; dEarnd)
                {
                    Caption = 'Total Leave Days';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field(dTaken; dTaken)
                {
                    Caption = 'Total Leave Taken';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field(dLeft; dLeft)
                {
                    Caption = 'Leave Balance';
                    Enabled = false;
                    Editable = false;
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field("Application Date"; "Application Date")
                {
                    Editable = false;
                    StyleExpr = TRUE;
                }
                // TODO: field control 1000000000 has no SourceExpr
                field(Reliever; Reliever)
                {
                    DrillDown = true;
                    Caption = 'Reliever Code';
                    Visible = true;
                }
                field("Reliever Name"; "Reliever Name")
                {
                    Visible = true;
                    Editable = false;
                }
                field(Attachments; Attachments)
                {
                }
                field(Status; Status)
                {
                    Editable = false;
                    Style = StrongAccent;
                    StyleExpr = TRUE;
                }
            }
            group(Control1904823801)
            {
                Caption = 'More Leave Details';
                field("Cell Phone Number"; "Cell Phone Number")
                {
                    Importance = Promoted;
                    Editable = "Cell Phone NumberEditable";
                }
                field("E-mail Address"; "E-mail Address")
                {
                    Importance = Promoted;
                    Editable = true;
                }
                field("Details of Examination"; "Details of Examination")
                {
                    Importance = Promoted;
                    Editable = "Details of ExaminationEditable";
                }
                field("Date of Exam"; "Date of Exam")
                {
                    Importance = Promoted;
                    Editable = "Date of ExamEditable";
                }
                field("Number of Previous Attempts"; "Number of Previous Attempts")
                {
                    Importance = Promoted;
                    Editable = NumberofPreviousAttemptsEditab;
                }
            }
        }
        area(FactBoxes)
        {
            part(Control1000000003; "HR Leave Applications Factbox")
            {
                SubPageLink = "No." = field("Employee No");
            }
            systempart(s; Outlook)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1102755013)
            {
                Caption = '&Show';
                action(Action1102755084)
                {
                    Caption = 'Comments';
                    Promoted = true;
                    Image = Comment;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    var
                        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",None,"Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,Receipt,"Staff Claim","Staff Advance",AdvanceSurrender,"Bank Slip",Grant,"Grant Surrender","Employee Requisition",HRLeave,"Training Application","Transport Requisition";
                    begin
                        DocumentType:=DocumentType::HRLeave;

                        /*ApprovalComments.Setfilters(DATABASE::"HR Leave Application",DocumentType,"Application Code");
                        ApprovalComments.SetUpLine(DATABASE::"HR Leave Application",DocumentType,"Application Code");
                        ApprovalComments.RUN;*/
                    end;
                }
                action(Action1102755012)
                {
                    RunObject = page "HR Leave Documents";
                    Caption = 'Attachments1';
                    RunPageLink = "Doc No." = field("Application Code");
                    Promoted = true;
                    Visible = false;
                    Image = Attachments;
                    PromotedCategory = Category6;
                }
            }
            group(Action1102755067)
            {
                Caption = 'F&unctions';
                action(Action1102755070)
                {
                    Caption = '&Approvals';
                    Promoted = true;
                    Image = Approvals;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        DocumentType:=DocumentType::"Leave Application";
                        ApprovalEntries.SetRecordFilters(DATABASE::"HR Leave Application","Approval Document Type"::"Leave Application","Application Code");
                        //ApprovalEntries.SetRecordFilters(DATABASE::"HR Leave Application",BC14Compatibility.ApprovalDocumentType(DocumentType),"Application Code");
                        ApprovalEntries.RUN;
                    end;
                }
                action(SendApprovalRequest)
                {
                    Caption = 'Send A&pproval Request';
                    Promoted = true;
                    Enabled = NOT OpenApprovalEntriesExist;
                    Image = SendApprovalRequest;
                    PromotedCategory = New;

                    trigger OnAction()
                    begin
                        TESTFIELD(Supervisor);
                        TESTFIELD("Leave Type");
                        TESTFIELD("Days Applied");
                        TESTFIELD("Start Date");
                        TESTFIELD(Reliever);
                        IF "Leave Type"<>'ANNUAL' THEN BEGIN
                        DocumentAttachment.RESET;
                        DocumentAttachment.SETRANGE("Table ID",69205);
                        DocumentAttachment.SETRANGE("No.","Application Code");
                        IF NOT DocumentAttachment.FINDSET THEN
                          ERROR('Please Attach Supporting Document');
                        END;
                        IF CustomApprovalsMgmt.CheckLeaveAppApprovalsWorkflowEnabled(Rec) THEN
                          CustomApprovalsMgmt.OnSendLeaveAppForApproval(Rec);
                    end;
                }
                action(CancelApprovalRequest)
                {
                    Caption = 'Cancel Approval Re&quest';
                    Promoted = true;
                    Image = Cancel;
                    PromotedCategory = New;

                    trigger OnAction()
                    begin
                        //TESTFIELD(Status,Status::"Pending Approval");
                        CustomApprovalsMgmt.OnCancelLeaveAppApprovalRequest(Rec);
                    end;
                }
                action(Action1102755071)
                {
                    Caption = 'Re-Open';
                    Promoted = true;
                    Visible = false;
                    Image = ReopenCancelled;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        Status:=Status::Open;
                        MODIFY;
                    end;
                }
                action(Action1102755019)
                {
                    Caption = 'Print';
                    Promoted = true;
                    Image = PrintForm;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        HRLeaveApp.RESET;
                        HRLeaveApp.SETRANGE(HRLeaveApp."Application Code","Application Code");
                        IF HRLeaveApp.FIND('-') THEN
                        REPORT.RUN(69005,TRUE,TRUE,HRLeaveApp);
                    end;
                }
                action(Action1102755015)
                {
                    Caption = 'Create Leave Ledger Entries';
                    Promoted = true;
                    Visible = false;
                    Image = CreateLinesFromJob;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        CreateLeaveLedgerEntries;
                        RESET;
                    end;
                }
                action(Action1000000004)
                {
                    Caption = '&Post Leave Application';
                    Image = Post;

                    trigger OnAction()
                    begin
                        //IF Status=Status:: THEN ERROR('This Leave application has already been posted');
                        IF Status<>Status::Released THEN
                        ERROR('The Leave Status must be Approved')
                        ELSE
                        HRLeaveApp.RESET;
                        HRLeaveApp.SETRANGE(HRLeaveApp."Application Code","Application Code");
                        IF HRLeaveApp.FIND('-')THEN BEGIN
                        HRLeaveApp.CreateLeaveLedgerEntries;

                        END;
                             //Dave---To notify leave applicant
                        IF CONFIRM('Do you wish to notify the employee')=TRUE THEN BEGIN
                        HREmp.GET("Employee No");
                        HREmp.TESTFIELD(HREmp."Company E-Mail");

                        //GET E-MAIL PARAMETERS FOR GENERAL E-MAILS
                        HREmailParameters.RESET;
                        HREmailParameters.SETRANGE(HREmailParameters."Associate With",HREmailParameters."Associate With"::General);
                        IF HREmailParameters.FIND('-') THEN
                        BEGIN
                             HREmp.TESTFIELD(HREmp."Company E-Mail");
                             SMTP.Create(HREmp."Company E-Mail", HREmailParameters.Subject, 'Dear'+' '+ HREmp."First Name" +' '+
                             HREmailParameters.Body+' '+"Application Code"+' '+ HREmailParameters."Body 2", TRUE);
                             if not smtpEmail.Send(SMTP, Enum::"Email Scenario"::Default) then
                                 Error(GetLastErrorText());
                        END;
                        END;


                         MESSAGE('Leave applicant has been notified successfully');
                    end;
                }
            }
            group(Action13)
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
                    Visible = OpenApprovalEntriesExistForCurrUser;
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
                action(DocAttach)
                {
                    Caption = 'Attachments';
                    ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';
                    ApplicationArea = All;
                    Promoted = true;
                    Visible = true;
                    Image = Attach;
                    PromotedCategory = Category8;

                    trigger OnAction()
                    var
                        DocumentAttachmentDetails: Page "Document Attachment Details";
                        RecRef: RecordRef;
                    begin
                        ////21.10.2019...Hunaina
                        Purch.RESET;
                        Purch.SETRANGE("Application Code","Application Code");
                        IF Purch.FINDSET THEN BEGIN
                        RecRef.GETTABLE(Purch);
                        DocumentAttachmentDetails.OpenForRecRef(RecRef);
                        DocumentAttachmentDetails.RUN;
                        END
                        ELSE
                        RecRef.GETTABLE(Rec);
                        DocumentAttachmentDetails.OpenForRecRef(RecRef);
                        DocumentAttachmentDetails.RUN;


                        // RecRef.GETTABLE(Rec);
                        // DocumentAttachmentDetails.OpenForRecRef(RecRef);
                        // DocumentAttachmentDetails.RUNMODAL;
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
                        DMSManagement.UploadLeaveApplicationDoc("Application Code",'Leave Applications',RECORDID)
                    end;
                }
            }
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
        OpenApprovalEntriesExist: Boolean;
        HREmp: Record Employee;
        EmpJobDesc: Text[250];
        HRJobs: Record "Company Jobs";
        SupervisorName: Text[60];
        SMTP: Codeunit "Email Message";
        smtpEmail: Codeunit Email;
        URL: Text[500];
        dAlloc: Decimal;
        dEarnd: Decimal;
        dTaken: Decimal;
        dLeft: Decimal;
        cReimbsd: Decimal;
        cPerDay: Decimal;
        cbf: Decimal;
        HRSetup: Record "Human Resources Setup";
        EmpDept: Text[30];
        ApprovalMgt: Codeunit "Approvals Mgmt.";
        HRLeaveApp: Record "HR Leave Application";
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","Imprest Memo","Payment Voucher","Petty Cash"," Imprest","Imprest Surrender",Payroll,"Store Requisition","Purchase Requisition","Leave Application","Bank Transfer"," ";
        ApprovalEntries: Page "Approval Entries";
        HRLeaveLedgerEntries: Record "HR Leave Ledger Entries";
        EmpName: Text[70];
        ApprovalComments: Page "Approval Comments";
        "Application CodeEditable": Boolean;
        "Leave TypeEditable": Boolean;
        "Days AppliedEditable": Boolean;
        "Responsibility CenterEditable": Boolean;
        "Start DateEditable": Boolean;
        "Leave Allowance AmountEditable": Boolean;
        RelieverEditable: Boolean;
        RequestLeaveAllowanceEditable: Boolean;
        SupervisorEditable: Boolean;
        "Cell Phone NumberEditable": Boolean;
        "Details of ExaminationEditable": Boolean;
        "Date of ExamEditable": Boolean;
        NumberofPreviousAttemptsEditab: Boolean;
        Text19010232: Label 'Leave Statistics';
        Text1: Label 'Reliver Details';
        NoSeriesMgt: Codeunit "No. Series";
        UserSetup: Record "User Setup";
        varDaysApplied: Integer;
        HRLeaveTypes: Record "HR Leave Types";
        BaseCalendarChange: Record "Base Calendar Change";
        ReturnDateLoop: Boolean;
        mSubject: Text[250];
        ApplicantsEmail: Text[30];
        LeaveGjline: Record "HR Journal Line";
        "LineNo.": Integer;
        sDate: Record Date;
        Customized: Record "Base Calendar";
        HREmailParameters: Record "Hr E-Mail Parameters";
        HRLeavePeriods: Record "HR Leave Periods";
        HRJournalBatch: Record "HR Leave Journal Template";
        ApprovedDaysEditable: Boolean;
        TEXT004: Label 'You can not take Maternity Leave for less than %1 Days';
        OpenApprovalEntriesExistForCurrUser: Boolean;
        sendr: Boolean;
        cancelr: Boolean;
        Purch: Record "HR Leave Application";
        Reliever: Boolean;
        "Supervisor Name": Text;
        DocumentAttachment: Record "Document Attachment";
        DMSManagement: Codeunit "DMS Management";

    procedure FillVariables()
    begin
        //GET THE APPLICANT DETAILS

        HREmp.RESET;
        IF HREmp.GET("Employee No") THEN
        BEGIN
        EmpName:=HREmp.FullName;
        EmpDept:=HREmp."Global Dimension 1 Code";
        //EmpJobDesc:=HREmp."Job Title";
        END ELSE BEGIN
        EmpDept:='';
        //EmpJobDesc:='';
        END;

        //GET THE JOB DESCRIPTION FRON THE HR JOBS TABLE AND PASS IT TO THE VARIABLE

        HRJobs.RESET;
        IF HRJobs.GET(HREmp.Position) THEN
        BEGIN
        EmpJobDesc:=HRJobs."Job Description";
        END ELSE BEGIN
        EmpJobDesc:='';
        END;

        //GET THE APPROVER NAMES
        HREmp.RESET;
        HREmp.SETRANGE(HREmp."User ID",Supervisor);
        IF HREmp.FIND('-') THEN
        BEGIN
        SupervisorName:=HREmp."First Name" + ' ' + HREmp."Middle Name" + ' ' + HREmp."Last Name";
        END ELSE BEGIN
        SupervisorName:='';
        END;
    end;

    procedure GetLeaveStats(LeaveType: Text[50])
    begin
        dAlloc := 0;
        dEarnd := 0;
        dTaken := 0;
        dLeft := 0;
        cReimbsd := 0;
        cPerDay := 0;
        cbf:=0;
        IF HREmp.GET("Employee No") THEN BEGIN
        HREmp.SETFILTER(HREmp."Leave Type Filter",LeaveType);
        HREmp.CALCFIELDS(HREmp."Allocated Leave Days");
        dAlloc := HREmp."Allocated Leave Days";
        HREmp.VALIDATE(HREmp."Allocated Leave Days");
        dEarnd := HREmp."Total (Leave Days)";
        HREmp.CALCFIELDS(HREmp."Total Leave Taken");
        dTaken := HREmp."Total Leave Taken";
        HREmp.CALCFIELDS(HREmp."Leave Outstanding Bal");
        dLeft := HREmp."Leave Outstanding Bal";
        cReimbsd :=HREmp."Cash - Leave Earned";
        cPerDay := HREmp."Cash per Leave Day" ;
        HREmp.CALCFIELDS(HREmp."Reimbursed Leave Days");
        cbf:=HREmp."Reimbursed Leave Days";
        END;
    end;

    procedure TESTFIELDS()
    begin
        TESTFIELD("Leave Type");
        TESTFIELD("Days Applied");
        TESTFIELD("Start Date");
        //TESTFIELD(Reliever);
        TESTFIELD(Supervisor);
        TESTFIELD("Cell Phone Number");
    end;

    procedure Updatecontrols()
    begin

        IF Status=Status::Open THEN BEGIN
        "Application CodeEditable" :=TRUE;
        "Leave TypeEditable" :=TRUE;
        "Days AppliedEditable" :=TRUE;
        "Responsibility CenterEditable" :=TRUE;
        "Start DateEditable" :=TRUE;
        "Leave Allowance AmountEditable" :=TRUE;
        RelieverEditable :=FALSE;
        RequestLeaveAllowanceEditable :=TRUE;
        SupervisorEditable :=FALSE;
        "Cell Phone NumberEditable" :=TRUE;
        //CurrForm."E-mail Address".EDITABLE:=TRUE;
        "Details of ExaminationEditable" :=TRUE;
        "Date of ExamEditable" :=TRUE;
        NumberofPreviousAttemptsEditab :=TRUE;
        ApprovedDaysEditable:=FALSE
        END ELSE BEGIN
        "Application CodeEditable" :=FALSE;
        "Leave TypeEditable" :=FALSE;
        "Days AppliedEditable" :=FALSE;
        "Responsibility CenterEditable" :=FALSE;
        "Start DateEditable" :=FALSE;
        "Leave Allowance AmountEditable" :=FALSE;
        RelieverEditable :=TRUE;
        RequestLeaveAllowanceEditable :=FALSE;
        SupervisorEditable :=FALSE;
        "Cell Phone NumberEditable" :=FALSE;
        ApprovedDaysEditable:=TRUE;
        //CurrForm."E-mail Address".EDITABLE:=FALSE;
        "Details of ExaminationEditable" :=FALSE;
        "Date of ExamEditable" :=FALSE;
        NumberofPreviousAttemptsEditab :=FALSE;
        END;
    end;

    procedure TestLeaveFamily()
    var
        LeaveFamily: Record "HR Leave Family Groups";
        LeaveFamilyEmployees: Record "HR Leave Family Employees";
        Employees: Record Employee;
    begin
        LeaveFamilyEmployees.SETRANGE(LeaveFamilyEmployees."Employee No","Employee No");
        IF LeaveFamilyEmployees.FINDSET THEN //find the leave family employee is associated with
        REPEAT
          LeaveFamily.SETRANGE(LeaveFamily.Code,LeaveFamilyEmployees.Family);
          LeaveFamily.SETFILTER(LeaveFamily."Max Employees On Leave",'>0');
          IF LeaveFamily.FINDSET THEN //find the status other employees on the same leave family
            BEGIN
              Employees.SETRANGE(Employees."No.",LeaveFamilyEmployees."Employee No");
              Employees.SETRANGE(Employees."Leave Status",Employees."Leave Status"::" ");
              IF Employees.COUNT>LeaveFamily."Max Employees On Leave" THEN
              ERROR('The Maximum number of employees on leave for this family has been exceeded, Contact th HR manager for more information');
            END
        UNTIL LeaveFamilyEmployees.NEXT = 0;
    end;

    procedure DetermineLeaveReturnDate(var fBeginDate: Date; var fDays: Decimal) fReturnDate: Date
    begin
        varDaysApplied := fDays;
        fReturnDate := fBeginDate;
        REPEAT
          IF DetermineIfIncludesNonWorking("Leave Type") =FALSE THEN BEGIN
            fReturnDate := CALCDATE('1D', fReturnDate);
            IF DetermineIfIsNonWorking(fReturnDate) THEN
              varDaysApplied := varDaysApplied + 1
            ELSE
              varDaysApplied := varDaysApplied;
            varDaysApplied := varDaysApplied - 1
          END
          ELSE BEGIN
            fReturnDate := CALCDATE('1D', fReturnDate);
            varDaysApplied := varDaysApplied - 1;
          END;
        UNTIL varDaysApplied = 0;
        EXIT(fReturnDate);
    end;

    procedure DetermineIfIncludesNonWorking(var fLeaveCode: Code[10]): Boolean
    begin
        IF HRLeaveTypes.GET(fLeaveCode) THEN BEGIN
        IF HRLeaveTypes."Inclusive of Non Working Days" = TRUE THEN
        EXIT(TRUE);
        END;
    end;

    procedure DetermineIfIsNonWorking(var bcDate: Date) Isnonworking: Boolean
    begin

        HRSetup.FIND('-');
        HRSetup.TESTFIELD(HRSetup."Base Calendar");
        BaseCalendarChange.SETFILTER(BaseCalendarChange."Base Calendar Code",HRSetup."Base Calendar");
        BaseCalendarChange.SETRANGE(BaseCalendarChange.Date,bcDate);

        IF BaseCalendarChange.FIND('-') THEN BEGIN
        IF BaseCalendarChange.Nonworking = FALSE THEN
        ERROR('Start date can only be a Working Day Date');
        EXIT(TRUE);
        END;

        /*
        Customized.RESET;
        Customized.SETRANGE(Customized.Date,bcDate);
        IF Customized.FIND('-') THEN BEGIN
            IF Customized."Non Working" = TRUE THEN
            EXIT(TRUE)
            ELSE
            EXIT(FALSE);
        END;
         */
    end;

    procedure DeterminethisLeaveEndDate(var fDate: Date) fEndDate: Date
    begin
        ReturnDateLoop := TRUE;
        fEndDate := fDate;
        IF fEndDate <> 0D THEN BEGIN
          fEndDate := CALCDATE('-1D', fEndDate);
          WHILE (ReturnDateLoop) DO BEGIN
          IF DetermineIfIsNonWorking(fEndDate) THEN
            fEndDate := CALCDATE('-1D', fEndDate)
           ELSE
            ReturnDateLoop := FALSE;
          END
          END;
        EXIT(fEndDate);
    end;

    procedure CreateLeaveLedgerEntries()
    begin
        TESTFIELD("Approved days");
        HRSetup.RESET;
        IF HRSetup.FIND('-') THEN BEGIN

        LeaveGjline.RESET;
        LeaveGjline.SETRANGE("Journal Template Name",HRSetup."Leave Template");
        LeaveGjline.SETRANGE("Journal Batch Name",HRSetup."Leave Batch");
        LeaveGjline.DELETEALL;
          //Dave
        //HRSetup.TESTFIELD(HRSetup."Leave Template");
        //HRSetup.TESTFIELD(HRSetup."Leave Batch");

        HREmp.GET("Employee No");
        HREmp.TESTFIELD(HREmp."Company E-Mail");

        //POPULATE JOURNAL LINES

        "LineNo.":=10000;
        LeaveGjline.INIT;
        LeaveGjline."Journal Template Name":=HRSetup."Leave Template";
        LeaveGjline."Journal Batch Name":=HRSetup."Leave Batch";
        LeaveGjline."Line No.":="LineNo.";

        HRLeavePeriods.RESET;
        HRLeavePeriods.SETRANGE(HRLeavePeriods.Closed,FALSE);
        IF HRLeavePeriods.FIND('-') THEN
        LeaveGjline."Leave Period":=FORMAT(HRLeavePeriods.Code);
        LeaveGjline."Document No.":="Application Code";
        LeaveGjline."Staff No.":="Employee No";
        LeaveGjline.VALIDATE(LeaveGjline."Staff No.");
        LeaveGjline."Posting Date":=TODAY;
        LeaveGjline."Leave Entry Type":=LeaveGjline."Leave Entry Type"::Negative;
        LeaveGjline."Leave Approval Date":=TODAY;
        LeaveGjline.Description:='Leave Taken';
        LeaveGjline."Leave Type":="Leave Type";
        //------------------------------------------------------------
        //HRSetup.RESET;
        //HRSetup.FIND('-');
        HRSetup.TESTFIELD(HRSetup."Leave Posting Period[FROM]");
        HRSetup.TESTFIELD(HRSetup."Leave Posting Period[TO]");
        //------------------------------------------------------------
        LeaveGjline."Leave Period Start Date":=HRSetup."Leave Posting Period[FROM]";
        LeaveGjline."Leave Period End Date":=HRSetup."Leave Posting Period[TO]";
        LeaveGjline."No. of Days":="Approved days";
        IF LeaveGjline."No. of Days"<>0 THEN
        LeaveGjline.INSERT(TRUE);

        //Post Journal
        LeaveGjline.RESET;
        LeaveGjline.SETRANGE("Journal Template Name",HRSetup."Leave Template");
        LeaveGjline.SETRANGE("Journal Batch Name",HRSetup."Leave Batch");
        IF LeaveGjline.FIND('-') THEN BEGIN
        CODEUNIT.RUN(CODEUNIT::"HR Leave Jnl.-Post",LeaveGjline);
        END;
        Status:=10;
        MODIFY;

        /*END ELSE BEGIN
        ERROR('You must specify no of days');
        END;
        END;*/
        //NotifyApplicant;
        END;
    end;

    procedure NotifyApplicant()
    begin
        // HREmp.GET("Employee No");
        // HREmp.TESTFIELD(HREmp."Company E-Mail");
        //
        // //GET E-MAIL PARAMETERS FOR GENERAL E-MAILS
        // HREmailParameters.RESET;
        // HREmailParameters.SETRANGE(HREmailParameters."Associate With",HREmailParameters."Associate With"::General);
        // IF HREmailParameters.FIND('-') THEN
        // BEGIN
        //
        //
        //     HREmp.TESTFIELD(HREmp."Company E-Mail");
        //     SMTP.CreateMessage(HREmailParameters."Sender Name",HREmailParameters."Sender Address",HREmp."Company E-Mail",
        //     HREmailParameters.Subject,'Dear'+' '+ HREmp."First Name" +' '+
        //     HREmailParameters.Body+' '+"Application Code"+' '+ HREmailParameters."Body 2",TRUE);
        //     SMTP.Send();
        //
        //
        // MESSAGE('Leave applicant has been notified successfully');
        // END;
    end;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
    begin
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(RECORDID);
    end;

    trigger OnInit()
    begin
        NumberofPreviousAttemptsEditab := TRUE;
        "Date of ExamEditable" := TRUE;
        "Details of ExaminationEditable" := TRUE;
        "Cell Phone NumberEditable" := TRUE;
        SupervisorEditable := TRUE;
        RequestLeaveAllowanceEditable := TRUE;
        RelieverEditable := TRUE;
        "Leave Allowance AmountEditable" := TRUE;
        //"Start DateEditable" := TRUE;
        "Responsibility CenterEditable" := TRUE;
        //"Days AppliedEditable" := TRUE;
        "Leave TypeEditable" := TRUE;
        "Application CodeEditable" := TRUE;
        sendr := FALSE;
        cancelr := FALSE;
    end;

    trigger OnOpenPage()
    begin
        IF Status = Status::Open THEN BEGIN
          sendr := TRUE;
          RelieverEditable:=FALSE;
          END
        ELSE BEGIN
          cancelr := TRUE;
          RelieverEditable:=TRUE;
          END;
    end;

    trigger OnAfterGetRecord()
    begin
         // EmpDept:='';
          //PASS VALUES TO VARIABLES ON THE FORM
          FillVariables;
          //GET LEAVE STATS FOR THIS EMPLOYEE FROM THE EMPLOYEE TABLE
          GetLeaveStats("Leave Type");
          //TO PREVENT USER FROM SEEING OTHER PEOPLES LEAVE APPLICATIONS
        // SETFILTER("User ID",USERID);
         //Machira
         SETFILTER("Requester ID",USERID);

          Updatecontrols;
    end;

    trigger OnModifyRecord(): Boolean
    begin
        /*IF (Status=7) OR (Status=10) THEN
        ERROR('You cannot edit an approved or posted leave application')
        */
    end;
}

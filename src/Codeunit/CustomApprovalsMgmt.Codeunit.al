codeunit 50015 "Custom Approvals Mgmt."
{
    // Customizations that the BC14 database made inside codeunit 1535 "Approvals Mgmt.".
    // BC29 cannot be modified, so the custom procedures and events live here, and the custom
    // CASE branches of SetStatusToPendingApproval/PopulateApprovalEntryArgument run from event subscribers.

    Permissions = tabledata "Approval Entry" = imd, tabledata "Approval Comment Line" = imd, tabledata "Posted Approval Entry" = imd, tabledata "Posted Approval Comment Line" = imd, tabledata "Overdue Approval Entry" = imd, tabledata "Notification Entry" = imd;

    trigger OnRun()
    begin
    end;

    var
        WorkflowManagement: Codeunit "Workflow Management";
        NoWorkflowEnabledErr: Label 'No approval workflow for this record type is enabled.';
        NothingToApproveErr: Label 'There is nothing to approve.';
        Dynasoft: Codeunit "Dynasoft Workflow Events";
        CustomWorkflowEventHandling: Codeunit "Custom Workflow Event Handling";

    procedure CheckImpMemoApprovalsWorkflowEnabled(var ImprestMemo: Record "Imprest Memo"): Boolean
    begin
        IF NOT IsImpMemoApprovalsWorkflowEnabled(ImprestMemo) THEN
          ERROR(NoWorkflowEnabledErr);

        EXIT(TRUE);
    end;

    procedure IsImpMemoApprovalsWorkflowEnabled(var ImprestMemo: Record "Imprest Memo"): Boolean
    begin
        EXIT(WorkflowManagement.CanExecuteWorkflow(ImprestMemo,CustomWorkflowEventHandling.RunWorkflowOnSendImpMemoForApprovalCode));
    end;

    [IntegrationEvent(false, false)]
    procedure OnSendImpMemoForApproval(var ImprestMemo: Record "Imprest Memo")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelImpMemoApprovalRequest(var ImprestMemo: Record "Imprest Memo")
    begin
    end;

    procedure CheckPaymentsApprovalsWorkflowEnabled(var Payments: Record Payments): Boolean
    begin
        IF NOT IsPaymentsApprovalsWorkflowEnabled(Payments) THEN
          ERROR(NoWorkflowEnabledErr);

        EXIT(TRUE);
    end;

    procedure IsPaymentsApprovalsWorkflowEnabled(var Payments: Record Payments): Boolean
    begin
        EXIT(WorkflowManagement.CanExecuteWorkflow(Payments,CustomWorkflowEventHandling.RunWorkflowOnSendPaymentsForApprovalCode));
    end;

    [IntegrationEvent(false, false)]
    procedure OnSendPaymentsForApproval(var Payments: Record Payments)
    begin
    end;

    procedure CheckPayPeriodApprovalsWorkflowEnabled(var PayPeriod: Record "Payroll PeriodX"): Boolean
    begin
        IF NOT IsPayPeriodApprovalsWorkflowEnabled(PayPeriod) THEN
          ERROR(NoWorkflowEnabledErr);

        EXIT(TRUE);
    end;

    procedure IsPayPeriodApprovalsWorkflowEnabled(var PayPeriod: Record "Payroll PeriodX"): Boolean
    begin
        EXIT(WorkflowManagement.CanExecuteWorkflow(PayPeriod,CustomWorkflowEventHandling.RunWorkflowOnSendPayPeriodForApprovalCode));
    end;

    [IntegrationEvent(false, false)]
    procedure OnSendPayPeriodForApproval(var PayPeriod: Record "Payroll PeriodX")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelPayPeriodApprovalRequest(var PayPeriod: Record "Payroll PeriodX")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelPaymentsApprovalRequest(var Payments: Record Payments)
    begin
    end;

    procedure CheckCopyRegApprovalsWorkflowEnabled(var CopyReg: Record "Copyright Registration Table"): Boolean
    begin
        /*IF NOT IsCopyRegApprovalsWorkflowEnabled(CopyReg) THEN
          ERROR(NoWorkflowEnabledErr);*/

        EXIT(TRUE);
    end;

    procedure CheckOvertimeApprovalsWorkflowEnabled(var Overtime: Record "Overtime Header"): Boolean
    begin
        IF NOT IsOvertimeApprovalsWorkflowEnabled(Overtime) THEN
          ERROR(NoWorkflowEnabledErr);

        EXIT(TRUE);
    end;

    procedure IsOvertimeApprovalsWorkflowEnabled(var Overtime: Record "Overtime Header"): Boolean
    begin
        EXIT(WorkflowManagement.CanExecuteWorkflow(Overtime,CustomWorkflowEventHandling.RunWorkflowOnSendOvertimeForApprovalCode));
    end;

    [IntegrationEvent(false, false)]
    procedure OnSendOvertimeForApproval(var Overtime: Record "Overtime Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelOvertimeApprovalRequest(var Overtime: Record "Overtime Header")
    begin
    end;

    procedure CheckTrainingAppApprovalsWorkflowEnabled(var TrainingApp: Record "Training Requests"): Boolean
    begin
        IF NOT IsTrainingAppApprovalsWorkflowEnabled(TrainingApp) THEN
          ERROR(NoWorkflowEnabledErr);

        EXIT(TRUE);
    end;

    procedure IsTrainingAppApprovalsWorkflowEnabled(var TrainingApp: Record "Training Requests"): Boolean
    begin
        EXIT(WorkflowManagement.CanExecuteWorkflow(TrainingApp,CustomWorkflowEventHandling.RunWorkflowOnSendTrainingAppForApprovalCode));
    end;

    [IntegrationEvent(false, false)]
    procedure OnSendTrainingAppForApproval(var TrainingApp: Record "Training Requests")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelTrainingAppApprovalRequest(var TrainingApp: Record "Training Requests")
    begin
    end;

    procedure CheckSalaryApprovalsWorkflowEnabled(var Salary: Record "Payroll Header"): Boolean
    begin
        IF NOT IsSalaryApprovalsWorkflowEnabled(Salary) THEN
          ERROR(NoWorkflowEnabledErr);

        EXIT(TRUE);
    end;

    procedure IsSalaryApprovalsWorkflowEnabled(var Salary: Record "Payroll Header"): Boolean
    begin
        EXIT(WorkflowManagement.CanExecuteWorkflow(Salary,CustomWorkflowEventHandling.RunWorkflowOnSendSalaryForApprovalCode));
    end;

    [IntegrationEvent(false, false)]
    procedure OnSendSalaryForApproval(var Salary: Record "Payroll Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelSalaryApprovalRequest(var Salary: Record "Payroll Header")
    begin
    end;

    procedure CheckGFAApprovalsWorkflowEnabled(var GFA: Record "Grant Funding Application"): Boolean
    begin
        IF NOT IsGFAApprovalsWorkflowEnabled(GFA) THEN
          ERROR(NoWorkflowEnabledErr);

        EXIT(TRUE);
    end;

    procedure IsGFAApprovalsWorkflowEnabled(var GFA: Record "Grant Funding Application"): Boolean
    begin
        EXIT(WorkflowManagement.CanExecuteWorkflow(GFA,CustomWorkflowEventHandling.RunWorkflowOnSendGFAForApprovalCode));
    end;

    [IntegrationEvent(false, false)]
    procedure OnSendGFAForApproval(var GFA: Record "Grant Funding Application")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelGFAApprovalRequest(var GFA: Record "Grant Funding Application")
    begin
    end;

    procedure CheckProjectContractApprovalsWorkflowEnabled(var ProjectContract: Record "Project Contract Header"): Boolean
    begin
        IF NOT IsProjectContractApprovalsWorkflowEnabled(ProjectContract) THEN
          ERROR(NoWorkflowEnabledErr);

        EXIT(TRUE);
    end;

    procedure IsProjectContractApprovalsWorkflowEnabled(var ProjectContract: Record "Project Contract Header"): Boolean
    begin
        EXIT(WorkflowManagement.CanExecuteWorkflow(ProjectContract,CustomWorkflowEventHandling.RunWorkflowOnSendProjectContractForApprovalCode));
    end;

    [IntegrationEvent(false, false)]
    procedure OnSendProjectContractForApproval(var ProjectContract: Record "Project Contract Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelProjectContractApprovalRequest(var ProjectContract: Record "Project Contract Header")
    begin
    end;

    procedure CheckFleetApprovalsWorkflowEnabled(var Fleet: Record "Transport Requisition"): Boolean
    begin
        IF NOT IsFleetApprovalsWorkflowEnabled(Fleet) THEN
          ERROR(NoWorkflowEnabledErr);

        EXIT(TRUE);
    end;

    procedure IsFleetApprovalsWorkflowEnabled(var Fleet: Record "Transport Requisition"): Boolean
    begin
        EXIT(WorkflowManagement.CanExecuteWorkflow(Fleet,CustomWorkflowEventHandling.RunWorkflowOnSendFleetForApprovalCode));
    end;

    [IntegrationEvent(false, false)]
    procedure OnSendFleetForApproval(var Fleet: Record "Transport Requisition")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelFleetApprovalRequest(var Fleet: Record "Transport Requisition")
    begin
    end;

    procedure CheckProcApprovalPossible(var Procurement: Record "Procurement Request"): Boolean
    begin
        IF NOT IsProcApprovalsWorkflowEnabled(Procurement) THEN
          ERROR(NoWorkflowEnabledErr);

        IF NOT Procurement.PurchLinesExist THEN
          ERROR(NothingToApproveErr);

        EXIT(TRUE);
    end;

    procedure IsProcApprovalsWorkflowEnabled(var Procurement: Record "Procurement Request"): Boolean
    begin
        EXIT(WorkflowManagement.CanExecuteWorkflow(Procurement,CustomWorkflowEventHandling.RunWorkflowOnSendProcDocForApprovalCode));
    end;

    procedure IsProcPendingApproval(var Procurement: Record "Procurement Request"): Boolean
    begin
        IF Procurement.Status <> Procurement.Status::Open THEN
          EXIT(FALSE);

        EXIT(IsProcApprovalsWorkflowEnabled(Procurement));
    end;

    [IntegrationEvent(false, false)]
    procedure OnSendProcDocForApproval(var Procurement: Record "Procurement Request")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelProcDocApprovalRequest(var Procurement: Record "Procurement Request")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnSendLeaveAppForApproval(var LeaveApp: Record "HR Leave Application")
    begin
    end;

    procedure CheckLeaveAppApprovalsWorkflowEnabled(var LeaveApp: Record "HR Leave Application"): Boolean
    begin
        IF NOT IsLeaveAppApprovalsWorkflowEnabled(LeaveApp) THEN
          ERROR(NoWorkflowEnabledErr);

        EXIT(TRUE);
    end;

    procedure IsLeaveAppApprovalsWorkflowEnabled(var LeaveApp: Record "HR Leave Application"): Boolean
    begin
        EXIT(WorkflowManagement.CanExecuteWorkflow(LeaveApp,Dynasoft.RunWorkflowOnSendLeaveAppForApprovalCode));
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelLeaveAppApprovalRequest(var LeaveApp: Record "HR Leave Application")
    begin
    end;

    procedure CheckFileMovementApprovalsWorkflowEnabled(var FileMovement: Record "File Movement Header"): Boolean
    begin
        IF NOT IsFileMovementApprovalsWorkflowEnabled(FileMovement) THEN
          ERROR(NoWorkflowEnabledErr);

        EXIT(TRUE);
    end;

    procedure IsFileMovementApprovalsWorkflowEnabled(var FileMovement: Record "File Movement Header"): Boolean
    begin
        EXIT(WorkflowManagement.CanExecuteWorkflow(FileMovement,CustomWorkflowEventHandling.RunWorkflowOnSendFileMovementForApprovalCode));
    end;

    [IntegrationEvent(false, false)]
    procedure OnSendFileMovementForApproval(var FileMovement: Record "File Movement Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelFileMovementApprovalRequest(var FileMovement: Record "File Movement Header")
    begin
    end;

    procedure CheckInpectionApprovalPossible(var Inspection: Record "Inspection Header1"): Boolean
    begin
        IF NOT IsInpectionApprovalsWorkflowEnabled(Inspection) THEN

          ERROR(NoWorkflowEnabledErr);

        EXIT(TRUE);
    end;

    procedure IsInpectionApprovalsWorkflowEnabled(var Inspection: Record "Inspection Header1"): Boolean
    begin
        EXIT(WorkflowManagement.CanExecuteWorkflow(Inspection,CustomWorkflowEventHandling.RunWorkflowOnSendInspectionDocForApprovalCode));
    end;

    procedure IsInpectionPendingApproval(var Inspection: Record "Inspection Header1"): Boolean
    begin
        IF Inspection.Status <> Inspection.Status::Open THEN
          EXIT(FALSE);

        EXIT(IsInpectionApprovalsWorkflowEnabled(Inspection));
    end;

    [IntegrationEvent(false, false)]
    procedure OnSendInpectionDocForApproval(var Inspection: Record "Inspection Header1")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelInpectionDocApprovalRequest(var Inspection: Record "Inspection Header1")
    begin
    end;

    procedure CheckCommitteeApprovalPossible(var Committee: Record "Tender Commitee Appointment1"): Boolean
    begin
        IF NOT IsCommitteeApprovalsWorkflowEnabled(Committee) THEN
          ERROR(NoWorkflowEnabledErr);


        EXIT(TRUE);
    end;

    procedure IsCommitteeApprovalsWorkflowEnabled(var Committee: Record "Tender Commitee Appointment1"): Boolean
    begin
        EXIT(WorkflowManagement.CanExecuteWorkflow(Committee,CustomWorkflowEventHandling.RunWorkflowOnSendCommitteeDocForApprovalCode));
    end;

    procedure IsCommitteePendingApproval(var Committee: Record "Tender Commitee Appointment1"): Boolean
    begin
        IF Committee.Status <> Committee.Status::Open THEN
          EXIT(FALSE);

        EXIT(IsCommitteeApprovalsWorkflowEnabled(Committee));
    end;

    [IntegrationEvent(false, false)]
    procedure OnSendCommitteeDocForApproval(var Committee: Record "Tender Commitee Appointment1")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelCommitteeDocApprovalRequest(var Committee: Record "Tender Commitee Appointment1")
    begin
    end;

    procedure CheckIFPApprovalPossible(var IFP: Record "Request For Information"): Boolean
    begin
        IF NOT IsIFPApprovalsWorkflowEnabled(IFP) THEN
          ERROR(NoWorkflowEnabledErr);
        EXIT(TRUE);
    end;

    procedure IsIFPApprovalsWorkflowEnabled(var IFP: Record "Request For Information"): Boolean
    begin
        EXIT(WorkflowManagement.CanExecuteWorkflow(IFP,CustomWorkflowEventHandling.RunWorkflowOnSendIFPForApprovalCode));
    end;

    procedure IsIFPPendingApproval(var IFP: Record "Request For Information"): Boolean
    begin
        IF IFP.Status <> IFP.Status::Open THEN
          EXIT(FALSE);

        EXIT(IsIFPApprovalsWorkflowEnabled(IFP));
    end;

    [IntegrationEvent(false, false)]
    procedure OnSendIFPForApproval(var IFP: Record "Request For Information")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelIFPApprovalRequest(var IFP: Record "Request For Information")
    begin
    end;

    procedure CheckVendDebarmentApprovalPossible(var VendDebarment: Record "Vendor Debarment Voucher"): Boolean
    begin
        IF NOT IsVendDebarmentApprovalsWorkflowEnabled(VendDebarment) THEN
          ERROR(NoWorkflowEnabledErr);
        EXIT(TRUE);
    end;

    procedure IsVendDebarmentApprovalsWorkflowEnabled(var VendDebarment: Record "Vendor Debarment Voucher"): Boolean
    begin
        EXIT(WorkflowManagement.CanExecuteWorkflow(VendDebarment,CustomWorkflowEventHandling.RunWorkflowOnSendVendDebarmentForApprovalCode));
    end;

    procedure IsVendDebarmentPendingApproval(var VendDebarment: Record "Vendor Debarment Voucher"): Boolean
    begin
        IF VendDebarment."Approval Status" <> VendDebarment."Approval Status"::Open THEN
          EXIT(FALSE);

        EXIT(IsVendDebarmentApprovalsWorkflowEnabled(VendDebarment));
    end;

    [IntegrationEvent(false, false)]
    procedure OnSendVendDebarmentForApproval(var VendDebarment: Record "Vendor Debarment Voucher")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelVendDebarmentApprovalRequest(var VendDebarment: Record "Vendor Debarment Voucher")
    begin
    end;

    procedure CheckProcPlanApprovalPossible(var ProcPlan: Record "Procurement Plan"): Boolean
    begin
        IF NOT IsProcPlanApprovalsWorkflowEnabled(ProcPlan) THEN
          ERROR(NoWorkflowEnabledErr);
        EXIT(TRUE);
    end;

    procedure IsProcPlanApprovalsWorkflowEnabled(var ProcPlan: Record "Procurement Plan"): Boolean
    begin
        EXIT(WorkflowManagement.CanExecuteWorkflow(ProcPlan,CustomWorkflowEventHandling.RunWorkflowOnSendProcPlanForApprovalCode));
    end;

    procedure IsProcPlanPendingApproval(var ProcPlan: Record "Procurement Plan"): Boolean
    begin
        IF ProcPlan."Approval Status" <> ProcPlan."Approval Status"::Open THEN
          EXIT(FALSE);

        EXIT(IsProcPlanApprovalsWorkflowEnabled(ProcPlan));
    end;

    [IntegrationEvent(false, false)]
    procedure OnSendProcPlanForApproval(var ProcPlan: Record "Procurement Plan")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelProcPlanApprovalRequest(var ProcPlan: Record "Procurement Plan")
    begin
    end;

    procedure CheckTenderCommitteApprovalPossible(var TenderCommitte: Record "IFS Tender Committee"): Boolean
    begin
        IF NOT IsTenderCommitteApprovalsWorkflowEnabled(TenderCommitte) THEN
          ERROR(NoWorkflowEnabledErr);
        EXIT(TRUE);
    end;

    procedure IsTenderCommitteApprovalsWorkflowEnabled(var TenderCommitte: Record "IFS Tender Committee"): Boolean
    begin
        EXIT(WorkflowManagement.CanExecuteWorkflow(TenderCommitte,CustomWorkflowEventHandling.RunWorkflowOnSendTenderCommitteForApprovalCode));
    end;

    procedure IsTenderCommittePendingApproval(var TenderCommitte: Record "IFS Tender Committee"): Boolean
    begin
        IF TenderCommitte."Approval Status" <> TenderCommitte."Approval Status"::Open THEN
          EXIT(FALSE);

        EXIT(IsTenderCommitteApprovalsWorkflowEnabled(TenderCommitte));
    end;

    [IntegrationEvent(false, false)]
    procedure OnSendTenderCommitteForApproval(var TenderCommitte: Record "IFS Tender Committee")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelTenderCommitteApprovalRequest(var TenderCommitte: Record "IFS Tender Committee")
    begin
    end;

    procedure CheckBidEvaluationApprovalPossible(var BidEvaluation: Record "Bid Evaluation Register"): Boolean
    begin
        IF NOT IsBidEvaluationApprovalsWorkflowEnabled(BidEvaluation) THEN
          ERROR(NoWorkflowEnabledErr);
        EXIT(TRUE);
    end;

    procedure IsBidEvaluationApprovalsWorkflowEnabled(var BidEvaluation: Record "Bid Evaluation Register"): Boolean
    begin
        EXIT(WorkflowManagement.CanExecuteWorkflow(BidEvaluation,CustomWorkflowEventHandling.RunWorkflowOnSendBidEvaluationForApprovalCode));
    end;

    procedure IsBidEvaluationPendingApproval(var BidEvaluation: Record "Bid Evaluation Register"): Boolean
    begin
        IF BidEvaluation."Approval Status" <> BidEvaluation."Approval Status"::Open THEN
          EXIT(FALSE);

        EXIT(IsBidEvaluationApprovalsWorkflowEnabled(BidEvaluation));
    end;

    [IntegrationEvent(false, false)]
    procedure OnSendBidEvaluationForApproval(var BidEvaluation: Record "Bid Evaluation Register")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelBidEvaluationApprovalRequest(var BidEvaluation: Record "Bid Evaluation Register")
    begin
    end;

    procedure CheckBidOpeningApprovalPossible(var BidOpening: Record "Bid Opening Register"): Boolean
    begin
        IF NOT IsBidOpeningApprovalsWorkflowEnabled(BidOpening) THEN
          ERROR(NoWorkflowEnabledErr);
        EXIT(TRUE);
    end;

    procedure IsBidOpeningApprovalsWorkflowEnabled(var BidOpening: Record "Bid Opening Register"): Boolean
    begin
        EXIT(WorkflowManagement.CanExecuteWorkflow(BidOpening,CustomWorkflowEventHandling.RunWorkflowOnSendBidOpeningForApprovalCode));
    end;

    procedure IsBidOpeningPendingApproval(var BidOpening: Record "Bid Opening Register"): Boolean
    begin
        IF BidOpening."Approval Status" <> BidOpening."Approval Status"::Open THEN
          EXIT(FALSE);

        EXIT(IsBidOpeningApprovalsWorkflowEnabled(BidOpening));
    end;

    [IntegrationEvent(false, false)]
    procedure OnSendBidOpeningForApproval(var BidOpening: Record "Bid Opening Register")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelBidOpeningApprovalRequest(var BidOpening: Record "Bid Opening Register")
    begin
    end;

    procedure CheckBidTabulationApprovalPossible(var BidTabulation: Record "Bid Tabulation Header"): Boolean
    begin
        IF NOT IsBidTabulationApprovalsWorkflowEnabled(BidTabulation) THEN
          ERROR(NoWorkflowEnabledErr);
        EXIT(TRUE);
    end;

    procedure IsBidTabulationApprovalsWorkflowEnabled(var BidTabulation: Record "Bid Tabulation Header"): Boolean
    begin
        EXIT(WorkflowManagement.CanExecuteWorkflow(BidTabulation,CustomWorkflowEventHandling.RunWorkflowOnSendBidTabulationForApprovalCode));
    end;

    procedure IBidTabulationPendingApproval(var BidTabulation: Record "Bid Tabulation Header"): Boolean
    begin
        IF BidTabulation."Approval Status" <> BidTabulation."Approval Status"::Open THEN
          EXIT(FALSE);

        EXIT(IsBidTabulationApprovalsWorkflowEnabled(BidTabulation));
    end;

    [IntegrationEvent(false, false)]
    procedure OnSendBidTabulationForApproval(var BidTabulation: Record "Bid Tabulation Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelBidTabulationApprovalRequest(var BidTabulation: Record "Bid Tabulation Header")
    begin
    end;

    procedure CheckIFSApprovalPossible(var IFS: Record "Standard Purchase Code"): Boolean
    begin
        IF NOT IsIFSApprovalsWorkflowEnabled(IFS) THEN
          ERROR(NoWorkflowEnabledErr);
        EXIT(TRUE);
    end;

    procedure IsIFSApprovalsWorkflowEnabled(var IFS: Record "Standard Purchase Code"): Boolean
    begin
        EXIT(WorkflowManagement.CanExecuteWorkflow(IFS,CustomWorkflowEventHandling.RunWorkflowOnSendIFSForApprovalCode));
    end;

    procedure IsIFSPendingApproval(var IFS: Record "Standard Purchase Code"): Boolean
    begin
        IF IFS.Status <> IFS.Status::Open THEN
          EXIT(FALSE);

        EXIT(IsIFSApprovalsWorkflowEnabled(IFS));
    end;

    [IntegrationEvent(false, false)]
    procedure OnSendIFSForApproval(var IFS: Record "Standard Purchase Code")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelIFSApprovalRequest(var IFS: Record "Standard Purchase Code")
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnSetStatusToPendingApproval', '', false, false)]
    local procedure HandleSetStatusToPendingApproval(RecRef: RecordRef; var Variant: Variant; var IsHandled: Boolean)
    var
        SalesHeader: Record "Sales Header";
        PurchaseHeader: Record "Purchase Header";
        IncomingDocument: Record "Incoming Document";
        ImprestMemo: Record "Imprest Memo";
        Payments: Record Payments;
        PayPeriod: Record "Payroll PeriodX";
        LeaveApp: Record "HR Leave Application";
        CopyReg: Record "Copyright Registration Table";
        Overtime: Record "Overtime Header";
        TrainingApp: Record "Training Request";
        Salary: Record "Payroll Header";
        GFA: Record "Grant Funding Application";
        Procurement: Record "Procurement Request";
        Fleet: Record "Transport Requisition";
        FileMovement: Record "File Movement Header";
        Inspection: Record "Inspection Header1";
        Committee: Record "Tender Commitee Appointment1";
        IFP: Record "Request For Information";
        VendDebarment: Record "Vendor Debarment Voucher";
        ProcPlan: Record "Procurement Plan";
        BankAccReconciliation: Record "Bank Acc. Reconciliation";
        TenderCommitte: Record "IFS Tender Committee";
        BidEvaluation: Record "Bid Evaluation Register";
        BidOpening: Record "Bid Opening Register";
        BidTabulation: Record "Bid Tabulation Header";
        IFS: Record "Standard Purchase Code";
    begin
        CASE RecRef.NUMBER OF
          DATABASE::"Imprest Memo":
            BEGIN
              RecRef.SETTABLE(ImprestMemo);
              ImprestMemo.VALIDATE(Status,ImprestMemo.Status::"Pending Approval");
              ImprestMemo.MODIFY(TRUE);
              Variant := ImprestMemo;
            END;
          DATABASE::Payments:
            BEGIN
              RecRef.SETTABLE(Payments);
              Payments.VALIDATE(Status,Payments.Status::"Pending Approval");
              Payments.MODIFY(TRUE);
              Variant := Payments;
            END;
          //kugun--add payroll approval
          DATABASE::"Payroll PeriodX":
            BEGIN
              RecRef.SETTABLE(PayPeriod);
              PayPeriod.VALIDATE(Status,PayPeriod.Status::"Pending Approval");
              PayPeriod.MODIFY(TRUE);
              Variant := PayPeriod;
            END;

          DATABASE::"HR Leave Application":
            BEGIN
              RecRef.SETTABLE(LeaveApp);
              LeaveApp.VALIDATE(Status,LeaveApp.Status::"Pending Approval");
              LeaveApp.MODIFY(TRUE);
              Variant := LeaveApp;
            END;

          //daudi
          DATABASE::"Copyright Registration Table":
            BEGIN
              RecRef.SETTABLE(CopyReg);
              CopyReg.VALIDATE(Status,CopyReg.Status::Pending);
              CopyReg.MODIFY(TRUE);
              Variant := CopyReg;
            END;
          DATABASE::"Overtime Header":
            BEGIN
              RecRef.SETTABLE(Overtime);
              Overtime.VALIDATE(Status,Overtime.Status::Pending);
              Overtime.MODIFY(TRUE);
              Variant := Overtime;
            END;
           DATABASE::"Training Request":
            BEGIN
              RecRef.SETTABLE(TrainingApp);
              TrainingApp.VALIDATE(Status,TrainingApp.Status::Pending);
              TrainingApp.MODIFY(TRUE);
              Variant := TrainingApp;
            END;
          //Salary Voucher
          DATABASE::"Payroll Header":
            BEGIN
              RecRef.SETTABLE(Salary);
              Salary.VALIDATE(Status,Salary.Status::"Pending Approval");
              Salary.MODIFY(TRUE);
              Variant := Salary;
            END;

           //Grant Funding Application
          DATABASE::"Grant Funding Application":
            BEGIN
              RecRef.SETTABLE(GFA);
              GFA.VALIDATE("Approval Status", GFA."Approval Status"::"Pending Approval");
              GFA.MODIFY(TRUE);
              Variant := GFA;
            END;
           //Transport Requisition
          DATABASE::"Transport Requisition":
            BEGIN
              RecRef.SETTABLE(Fleet);
              Fleet.VALIDATE(Status,Fleet.Status::"Pending Approval");
              Fleet.MODIFY(TRUE);
              Variant := Fleet;
            END;
          //Procurement Methods
          DATABASE::"Procurement Request":
            BEGIN
              RecRef.SETTABLE(Procurement);
              Procurement.VALIDATE(Status, Procurement.Status::"Pending Approval");
              Procurement.MODIFY(TRUE);
              Variant := Procurement;
            END;
           //Procurement Methods
          DATABASE::"File Movement Header":
            BEGIN
              RecRef.SETTABLE(FileMovement);
              FileMovement.VALIDATE(Status, FileMovement.Status::"Pending Approval");
              FileMovement.MODIFY(TRUE);
              Variant := FileMovement;
            END;
           //Inspection....22.10.2019 Hunaina
          DATABASE::"Inspection Header1":
            BEGIN
              RecRef.SETTABLE(Inspection);
              Inspection.VALIDATE(Status, Inspection.Status::"Pending Approval");
              Inspection.MODIFY(TRUE);
              Variant := Inspection;
            END;
           //Committee....22.10.2019
          DATABASE::"Tender Commitee Appointment1":
            BEGIN
              RecRef.SETTABLE(Committee);
              Committee.VALIDATE(Status, Committee.Status::"Pending Approval");
              Committee.MODIFY(TRUE);
              Variant := Committee;
            END;
          //RFI
          DATABASE::"Request For Information":
            BEGIN
              RecRef.SETTABLE(IFP);
              IFP.VALIDATE(Status, IFP.Status::"Pending Approval");
              IFP.MODIFY(TRUE);
              Variant := IFP;
            END;

          //Vendor Debarment
          //RFI
          DATABASE::"Vendor Debarment Voucher":
            BEGIN
              RecRef.SETTABLE(VendDebarment);
              VendDebarment.VALIDATE("Approval Status", VendDebarment."Approval Status"::"Pending Approval");
              VendDebarment.MODIFY(TRUE);
              Variant := VendDebarment;
            END;
          //Procurement Plan
          DATABASE::"Procurement Plan":
            BEGIN
              RecRef.SETTABLE(ProcPlan);
              ProcPlan.VALIDATE("Approval Status", ProcPlan."Approval Status"::"Pending Approval");
              ProcPlan.MODIFY(TRUE);
              Variant := ProcPlan;
            END;
           //Procurement Plan
          //Tender Committe
          DATABASE::"IFS Tender Committee":
            BEGIN
              RecRef.SETTABLE(TenderCommitte);
              TenderCommitte.VALIDATE("Approval Status", TenderCommitte."Approval Status"::"Pending Approval");
              TenderCommitte.MODIFY(TRUE);
              Variant := TenderCommitte;
            END;
          //Bid Evaluation
          DATABASE::"Bid Evaluation Register":
            BEGIN
              RecRef.SETTABLE(BidEvaluation);
              BidEvaluation.VALIDATE("Approval Status", BidEvaluation."Approval Status"::"Pending Approval");
              BidEvaluation.MODIFY(TRUE);
              Variant := BidEvaluation;
            END;
          //Bid Opening
          DATABASE::"Bid Opening Register":
            BEGIN
              RecRef.SETTABLE(BidOpening);
              BidOpening.VALIDATE("Approval Status", BidOpening."Approval Status"::"Pending Approval");
              BidOpening.MODIFY(TRUE);
              Variant := BidOpening;
            END;
          //Bid Tabulation
          DATABASE::"Bid Tabulation Header":
            BEGIN
              RecRef.SETTABLE(BidTabulation);
              BidTabulation.VALIDATE("Approval Status", BidTabulation."Approval Status"::"Pending Approval");
              BidTabulation.MODIFY(TRUE);
              Variant := BidTabulation;
            END;
          //IFS
          DATABASE::"Standard Purchase Code":
            BEGIN
              RecRef.SETTABLE(IFS);
              IFS.VALIDATE(Status, IFS.Status::"Pending Approval");
              IFS.MODIFY(TRUE);
              Variant := IFS;
            END;



        /*=======*/ //TARGET
          ELSE
            EXIT;
        END;
        IsHandled := TRUE;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnPopulateApprovalEntryArgument', '', false, false)]
    local procedure HandlePopulateApprovalEntryArgument(var RecRef: RecordRef; var ApprovalEntryArgument: Record "Approval Entry"; WorkflowStepInstance: Record "Workflow Step Instance")
    var
        Customer: Record Customer;
        GenJournalBatch: Record "Gen. Journal Batch";
        GenJournalLine: Record "Gen. Journal Line";
        PurchaseHeader: Record "Purchase Header";
        SalesHeader: Record "Sales Header";
        IncomingDocument: Record "Incoming Document";
        ApprovalAmount: Decimal;
        ApprovalAmountLCY: Decimal;
        ImpMemo: Record "Imprest Memo";
        Payments: Record Payments;
        PayPeriod: Record "Payroll PeriodX";
        LeaveApp: Record "HR Leave Application";
        CopyReg: Record "Copyright Registration Table";
        Overtime: Record "Overtime Header";
        TrainingApp: Record "Training Request";
        Salary: Record "Payroll Header";
        GFA: Record "Grant Funding Application";
        Procurement: Record "Procurement Request";
        Fleet: Record "Transport Requisition";
        FileMovement: Record "File Movement Header";
        Inspection: Record "Inspection Header1";
        Committee: Record "Tender Commitee Appointment1";
        IFP: Record "Request For Information";
        VendDebarment: Record "Vendor Debarment Voucher";
        ProcPlan: Record "Procurement Plan";
        TenderCommitte: Record "IFS Tender Committee";
        BidEvaluation: Record "Bid Evaluation Register";
        BidOpening: Record "Bid Opening Register";
        BidTabulation: Record "Bid Tabulation Header";
        IFS: Record "Standard Purchase Code";
    begin
        // BC14 defaulted the document type of every custom record to Imprest Memo.
        CASE RecRef.NUMBER OF
          DATABASE::"Imprest Memo",DATABASE::Payments,DATABASE::"Payroll PeriodX",DATABASE::"HR Leave Application",DATABASE::"Overtime Header",DATABASE::"Training Request",DATABASE::"Payroll Header",DATABASE::"Grant Funding Application",DATABASE::"Transport Requisition",DATABASE::"Procurement Request",DATABASE::"File Movement Header",DATABASE::"Inspection Header1",DATABASE::"Tender Commitee Appointment1",DATABASE::"Request For Information",DATABASE::"Vendor Debarment Voucher",DATABASE::"Procurement Plan",DATABASE::"IFS Tender Committee",DATABASE::"Bid Evaluation Register",DATABASE::"Bid Opening Register",DATABASE::"Bid Tabulation Header",DATABASE::"Standard Purchase Code":
            ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Imprest Memo";
        END;

        CASE RecRef.NUMBER OF
          DATABASE::"Purchase Header":
            BEGIN
              RecRef.SETTABLE(PurchaseHeader);
              IF PurchaseHeader."Document Type"=PurchaseHeader."Document Type"::"Store Requisition" THEN
                ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Store Requisition"
              ELSE IF PurchaseHeader."Document Type"=PurchaseHeader."Document Type"::"Purchase Requisition" THEN
                ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Purchase Requisition";
              EXIT;
            END;
          DATABASE::"Imprest Memo":
            BEGIN
              RecRef.SETTABLE(ImpMemo);
              ImpMemo.CALCFIELDS("Total Subsistence Allowance","Total Casuals Cost","Total Other Costs","Total Maintenance Costs","Total Fuel Costs");
              ApprovalAmount:=ImpMemo."Total Subsistence Allowance"+ImpMemo."Total Casuals Cost"+ImpMemo."Total Other Costs"+ImpMemo."Total Maintenance Costs"+
                              ImpMemo."Total Fuel Costs";
              ApprovalAmountLCY:=ImpMemo."Total Subsistence Allowance"+ImpMemo."Total Casuals Cost"+ImpMemo."Total Other Costs"+ImpMemo."Total Maintenance Costs"+
                              ImpMemo."Total Fuel Costs";
              ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Imprest Memo";
              ApprovalEntryArgument."Document No." := ImpMemo."No.";
              //ApprovalEntryArgument."Salespers./Purch. Code" := SalesHeader."Salesperson Code";
              ApprovalEntryArgument.Amount := ApprovalAmount;
              ApprovalEntryArgument."Amount (LCY)" := ApprovalAmountLCY;
              ApprovalEntryArgument."Currency Code" := ImpMemo."Currency Code";
              //ApprovalEntryArgument."Available Credit Limit (LCY)" := GetAvailableCreditLimit(SalesHeader);
            END;
          DATABASE::Payments:
            BEGIN
              RecRef.SETTABLE(Payments);
              Payments.CALCFIELDS("Total Amount");

              IF Payments."Document Type"=Payments."Document Type"::"Payment Voucher" THEN
                BEGIN

                 ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Payment Voucher";
                 ApprovalAmount:=Payments."Total Amount";
                 ApprovalAmountLCY:=Payments."Total Amount";
                END
              ELSE IF Payments."Document Type"=Payments."Document Type"::Imprest THEN
                BEGIN
                 Payments.CALCFIELDS("Imprest Amount");
                 ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::Imprest;
                 ApprovalAmount:=Payments."Imprest Amount";
                 ApprovalAmountLCY:=Payments."Imprest Amount";
                END

              ELSE IF Payments."Document Type"=Payments."Document Type"::Surrender THEN
                BEGIN
                 Payments.CALCFIELDS("Imprest Amount");
                 ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::Surrender;
                 ApprovalAmount:=Payments."Imprest Amount";
                 ApprovalAmountLCY:=Payments."Imprest Amount";
                END
                //Standing imprest requisition

                ELSE IF Payments."Document Type"=Payments."Document Type"::"Standing Imprest" THEN
                BEGIN
                 Payments.CALCFIELDS("Imprest Amount");
                 ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Standing Imprest";
                 ApprovalAmount:=Payments."Total Amount";
                 ApprovalAmountLCY:=Payments."Total Amount";
                END
                //Standing imprest surrender
                ELSE IF Payments."Document Type"=Payments."Document Type"::"Standing Imprest Surrender" THEN
                BEGIN
                 Payments.CALCFIELDS("Imprest Amount");
                 ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Standing Imprest Surrender";
                 ApprovalAmount:=Payments."Total Amount";
                 ApprovalAmountLCY:=Payments."Total Amount";
                END
                //
                ELSE IF Payments."Document Type"=Payments."Document Type"::"Warrant Voucher" THEN
                BEGIN
                 Payments.CALCFIELDS("Imprest Voucher Amount");
                 ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Warrant Voucher";
                 ApprovalAmount:=Payments."Imprest Voucher Amount";
                 ApprovalAmountLCY:=Payments."Imprest Voucher Amount";
                END
                //
              ELSE IF Payments."Document Type"=Payments."Document Type"::"Staff Claims" THEN
                BEGIN
                 ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"staff Claims";
                 ApprovalAmount:=Payments."Total Amount";
                 ApprovalAmountLCY:=Payments."Total Amount";
                END;
                  ApprovalEntryArgument."Document No." := Payments."No.";
                  ApprovalEntryArgument.Amount := ApprovalAmount;
                  ApprovalEntryArgument."Amount (LCY)" := ApprovalAmountLCY;
                  ApprovalEntryArgument."Currency Code" := Payments."Currency Code";
                  //ApprovalEntryArgument."Available Credit Limit (LCY)" := GetAvailableCreditLimit(SalesHeader);
            END;

          DATABASE::"Payroll PeriodX":
            BEGIN
              RecRef.SETTABLE(PayPeriod);
              PayPeriod.CALCFIELDS("P.A.Y.E");
              ApprovalAmount:=PayPeriod."P.A.Y.E";
              ApprovalAmountLCY:=PayPeriod."P.A.Y.E";
              ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::Surrender;
              ApprovalEntryArgument."Document No." := FORMAT(PayPeriod."Starting Date");
              //ApprovalEntryArgument."Salespers./Purch. Code" := SalesHeader."Salesperson Code";
              ApprovalEntryArgument.Amount := ApprovalAmount;
              ApprovalEntryArgument."Amount (LCY)" := ApprovalAmountLCY;
              ApprovalEntryArgument."Currency Code" := Payments."Currency Code";
              //ApprovalEntryArgument."Available Credit Limit (LCY)" := GetAvailableCreditLimit(SalesHeader);
            END;

          //...daudi additional
          DATABASE::"HR Leave Application":
            BEGIN
              RecRef.SETTABLE(LeaveApp);
              //.CALCFIELDS("Total Amount");
              ApprovalAmount:=LeaveApp."Days Applied";
              ApprovalAmountLCY:=LeaveApp."Days Applied";
              ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Leave Application";
              ApprovalEntryArgument."Document No." := LeaveApp."Application Code";
              //ApprovalEntryArgument."Salespers./Purch. Code" := SalesHeader."Salesperson Code";
              ApprovalEntryArgument.Amount := ApprovalAmount;
              ApprovalEntryArgument."Amount (LCY)" := ApprovalAmountLCY;
              ApprovalEntryArgument."Currency Code" :='';
              //ApprovalEntryArgument."Available Credit Limit (LCY)" := GetAvailableCreditLimit(SalesHeader);
            END;
          //690
          /*
           DATABASE::"Copyright Registration Table":
            BEGIN
              RecRef.SETTABLE(CopyReg);
              ApprovalAmount:=CopyReg."Receipt Amount";
              ApprovalAmountLCY:=CopyReg."Receipt Amount";
              //ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::;
              ApprovalEntryArgument."Document No." := CopyReg."No.";
              //ApprovalEntryArgument."Salespers./Purch. Code" := SalesHeader."Salesperson Code";
              ApprovalEntryArgument.Amount := ApprovalAmount;
              ApprovalEntryArgument."Amount (LCY)" := ApprovalAmountLCY;
              //ApprovalEntryArgument."Currency Code" := Payments.Currency;
              //ApprovalEntryArgument."Available Credit Limit (LCY)" := GetAvailableCreditLimit(SalesHeader);
            END;
            */
          DATABASE::"Overtime Header":
            BEGIN
              RecRef.SETTABLE(Overtime);
              Overtime.CALCFIELDS(Overtime."Total Hours");
              ApprovalAmount:=Overtime."Total Hours";
              ApprovalAmountLCY:=Overtime."Total Hours";
              ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Transport Requisition";
              ApprovalEntryArgument."Document No." := Overtime."Application Code";
              ApprovalEntryArgument.Amount := ApprovalAmount;
              ApprovalEntryArgument."Amount (LCY)" := ApprovalAmountLCY;
            END;
          DATABASE::"Training Request":
            BEGIN
              RecRef.SETTABLE(TrainingApp);
              //trainingApp.CALCFIELDS(TrainingApp.);
              ApprovalAmount:=TrainingApp."Total Cost";
              ApprovalAmountLCY:=TrainingApp."Total Cost (LCY)";
              ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::Sclaims;
              ApprovalEntryArgument."Document No." := TrainingApp."Request No.";
              ApprovalEntryArgument.Amount := ApprovalAmount;
              ApprovalEntryArgument."Amount (LCY)" := ApprovalAmountLCY;
            END;
            //salary voucher
              DATABASE::"Payroll Header":
            BEGIN
              RecRef.SETTABLE(Salary);
              Salary.CALCFIELDS(Salary."Gross Pay");
              ApprovalAmount:=Salary."Gross Pay";
              ApprovalAmountLCY:=Salary."Gross Pay";
              ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Salary Voucher";
              ApprovalEntryArgument."Document No." := Salary."No.";
              ApprovalEntryArgument.Amount := ApprovalAmount;
              ApprovalEntryArgument."Amount (LCY)" := ApprovalAmountLCY;
            END;

           //Grant Funding Application
              DATABASE::"Grant Funding Application":
            BEGIN
              RecRef.SETTABLE(GFA);
              ApprovalAmount:=GFA."Requested Grant Amount(LCY)";
              ApprovalAmountLCY:=GFA."Requested Grant Amount(LCY)";
              ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Grant Funding Application";
              ApprovalEntryArgument."Document No." := GFA."Application No";
              ApprovalEntryArgument.Amount := ApprovalAmount;
              ApprovalEntryArgument."Amount (LCY)" := ApprovalAmountLCY;
            END;

            //Fleet Requistion
              DATABASE::"Transport Requisition":
            BEGIN
              RecRef.SETTABLE(Fleet);
              ApprovalAmount:=Fleet."No of Days Requested";
              ApprovalAmountLCY:=Fleet."No of Days Requested";
              ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Transport Requisition";
              ApprovalEntryArgument."Document No." :=Fleet."Transport Requisition No";
              ApprovalEntryArgument.Amount := ApprovalAmount;
              ApprovalEntryArgument."Amount (LCY)" := ApprovalAmountLCY;
            END;
            //Procurement Methods
             DATABASE::"Procurement Request":
            BEGIN
              RecRef.SETTABLE(Procurement);
              Procurement.CALCFIELDS("Procurement Amount");
              ApprovalAmount:=Procurement."Procurement Amount";
              ApprovalAmountLCY:=Procurement."Procurement Amount";
              ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::Procurement;

              ApprovalEntryArgument."Document No." := Procurement.No;;
              ApprovalEntryArgument.Amount := ApprovalAmount;
              ApprovalEntryArgument."Amount (LCY)" := ApprovalAmountLCY;
              //ApprovalEntryArgument."Currency Code" := PurchaseHeader."Currency Code";
            END;
            //FileMovement Header
            DATABASE::"File Movement Header":
            BEGIN
              RecRef.SETTABLE(FileMovement);
              //Procurement.CALCFIELDS("Procurement Amount");
              //ApprovalAmount:=Procurement."Procurement Amount";
              //ApprovalAmountLCY:=Procurement."Procurement Amount";
              ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"File Movement";

              ApprovalEntryArgument."Document No." := FileMovement."No.";;
              ApprovalEntryArgument.Amount := ApprovalAmount;
              ApprovalEntryArgument."Amount (LCY)" := ApprovalAmountLCY;
              //ApprovalEntryArgument."Currency Code" := PurchaseHeader."Currency Code";
            END;

         //Inspection....22.10.2019 Hunaina
            DATABASE::"Inspection Header1":
            BEGIN
              RecRef.SETTABLE(Inspection);
              //Procurement.CALCFIELDS("Procurement Amount");
              //ApprovalAmount:=Procurement."Procurement Amount";
              //ApprovalAmountLCY:=Procurement."Procurement Amount";
              ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Standing Imprest Surrender";

              ApprovalEntryArgument."Document No." := Inspection."Inspection No";
              ApprovalEntryArgument.Amount := ApprovalAmount;
              ApprovalEntryArgument."Amount (LCY)" := ApprovalAmountLCY;
              //ApprovalEntryArgument."Currency Code" := PurchaseHeader."Currency Code";
            END;

         //Committee....22.10.2019 Hunaina
            DATABASE::"Tender Commitee Appointment1":
            BEGIN
              RecRef.SETTABLE(Committee);
              //Procurement.CALCFIELDS("Procurement Amount");
              //ApprovalAmount:=Procurement."Procurement Amount";
              //ApprovalAmountLCY:=Procurement."Procurement Amount";
            //  ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"23";

              ApprovalEntryArgument."Document No." := Committee."Appointment No";
              ApprovalEntryArgument.Amount := ApprovalAmount;
              ApprovalEntryArgument."Amount (LCY)" := ApprovalAmountLCY;
              //ApprovalEntryArgument."Currency Code" := PurchaseHeader."Currency Code";
            END;
          //RFI
            DATABASE::"Request For Information":
            BEGIN
              RecRef.SETTABLE(IFP);
              ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::RFI;
              ApprovalEntryArgument."Document No." := IFP.Code;
            END;

           //Vendor Debarment
           //RFI
            DATABASE::"Vendor Debarment Voucher":
            BEGIN
              RecRef.SETTABLE(VendDebarment);
              ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::"Vend Debarment";
              ApprovalEntryArgument."Document No." := VendDebarment."Document No";
            END;

            //Procurement Plan
             DATABASE::"Procurement Plan":
            BEGIN
              RecRef.SETTABLE(ProcPlan);
              ProcPlan.CALCFIELDS("Total Budgeted Spend");
              ApprovalAmount:=ProcPlan."Total Budgeted Spend";
              ApprovalAmountLCY:=ProcPlan."Total Budgeted Spend";
              ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::Procurement;

              ApprovalEntryArgument."Document No." := ProcPlan.Code;;
              ApprovalEntryArgument.Amount := ApprovalAmount;
              ApprovalEntryArgument."Amount (LCY)" := ApprovalAmountLCY;
              //ApprovalEntryArgument."Currency Code" := PurchaseHeader."Currency Code";
            END;
            //Tender Committee
            DATABASE::"IFS Tender Committee":
            BEGIN
              RecRef.SETTABLE(TenderCommitte);
              ApprovalEntryArgument."Document No." := TenderCommitte."Document No.";
            END;
            //Bid Evaluation
            DATABASE::"Bid Evaluation Register":
            BEGIN
              RecRef.SETTABLE(BidEvaluation);
              ApprovalEntryArgument."Document No." := BidEvaluation.Code;
            END;
            //Bid Opening
            DATABASE::"Bid Opening Register":
            BEGIN
              RecRef.SETTABLE(BidOpening);
              ApprovalEntryArgument."Document No." := BidOpening.Code;
            END;
            //Bid Opening
            DATABASE::"Bid Tabulation Header":
            BEGIN
              RecRef.SETTABLE(BidTabulation);
              ApprovalEntryArgument."Document No." := BidTabulation.Code;
            END;
            //IFS
            DATABASE::"Standard Purchase Code":
            BEGIN
              RecRef.SETTABLE(IFS);
              ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::RFI;
              ApprovalEntryArgument."Document No." := IFS.Code;
            END;



          ELSE
            EXIT;
        END;
    end;
}

codeunit 50016 "Custom Workflow Event Handling"
{
    // Customizations that the BC14 database made inside codeunit 1520 "Workflow Event Handling":
    // custom workflow event codes/subscribers, plus their registration in the event library.


    trigger OnRun()
    begin
    end;

    var
        WorkflowManagement: Codeunit "Workflow Management";
        ImpMemoSendForApprovalEventDescTxt: Label 'Approval of an Imprest Memo is requested.';
        ImpMemoApprReqCancelledEventDescTxt: Label 'An approval request for an Imprest Memo has been canceled.';
        ImpMemoReleasedEventDescTxt: Label 'An Imprest Memo has been released.';
        PaymentsSendForApprovalEventDescTxt: Label 'Approval of a payment is requested.';
        PaymentsApprReqCancelledEventDescTxt: Label 'An approval request for a payment has been canceled.';
        PaymentsReleasedEventDescTxt: Label 'A payment has been released.';
        PayPeriodSendForApprovalEventDescTxt: Label 'Approval of a Payroll Period is requested.';
        PayPeriodApprReqCancelledEventDescTxt: Label 'An approval request for a Payroll Period has been canceled.';
        PayPeriodReleasedEventDescTxt: Label 'A Payroll Period has been released.';
        CopyRegSendForApprovalEventDescTxt: Label 'Approval of a Copyright Registration is requested.';
        CopyRegApprReqCancelledEventDescTxt: Label 'An approval request for a Copyright Registration has been canceled.';
        CopyRegReleasedEventDescTxt: Label 'A Copyright Registration has been released.';
        OvertimeSendForApprovalEventDescTxt: Label 'Approval of an Overtime Application is requested.';
        OvertimeApprReqCancelledEventDescTxt: Label 'An approval request for an Overtime Application has been canceled.';
        OvertimeReleasedEventDescTxt: Label 'An Overtime Application has been released.';
        TrainingAppSendForApprovalEventDescTxt: Label 'Approval of a Training Application is requested.';
        TrainingAPPApprReqCancelledEventDescTxt: Label 'An approval request for a Training Application has been canceled.';
        TrainingAPPReleasedEventDescTxt: Label 'A Training Application has been released.';
        SalarySendForApprovalEventDescTxt: Label 'A Salary Approval Voucher is requested.';
        SalaryApprReqCancelledEventDescTxt: Label 'A Salary Voucher approval request has been canceled.';
        SalaryReleasedEventDescTxt: Label 'A Salary Voucher has been released.';
        GFASendForApprovalEventDescTxt: Label 'Approval of a Grant Funding Application is requested.';
        GFAApprReqCancelledEventDescTxt: Label 'An approval request for a  Grant Funding Application has been canceled.';
        GFAReleasedEventDescTxt: Label 'A  Grant Funding Application has been released.';
        ProjectContractSendForApprovalEventDescTxt: Label 'Approval of a Project Contract  is requested.';
        ProjectContractApprReqCancelledEventDescTxt: Label 'An approval request for a  Project Contract has been canceled.';
        ProjectContractReleasedEventDescTxt: Label 'A  Project Contract has been released.';
        FleetSendForApprovalEventDescTxt: Label 'Approval of a Fleet requistion  is requested.';
        FleetApprReqCancelledEventDescTxt: Label 'An approval request for a  Fleet requistion  has been canceled.';
        FleetReleasedEventDescTxt: Label 'A   Fleet requistion has been released.';
        ProcDocSendForApprovalEventDescTxt: Label 'Approval of a Procurement method is requested.';
        ProcDocApprReqCancelledEventDescTxt: Label 'An approval request for a  Procurement method has been canceled.';
        ProcDOcReleasedEventDescTxt: Label 'A  Procurement method has been released.';
        FileMovementSendForApprovalEventDescTxt: Label 'Approval of a File Movement is requested.';
        FileMovementApprReqCancelledEventDescTxt: Label 'An approval request for a  File Movement has been canceled.';
        FileMovementReleasedEventDescTxt: Label 'A  File Movement has been released.';
        InspectionDocSendForApprovalEventDescTxt: Label 'Approval of a Inspection Document is requested.';
        InspectionDocApprReqCancelledEventDescTxt: Label 'An approval request for a  Inspection Document has been canceled.';
        InspectionDocReleasedEventDescTxt: Label 'A  Inspection Document has been released.';
        CommitteeDocSendForApprovalEventDescTxt: Label 'Approval of a Committee Document is requested.';
        CommitteeDocApprReqCancelledEventDescTxt: Label 'An approval request for a   Committee Document has been canceled.';
        CommitteeDocReleasedEventDescTxt: Label 'A   Committee Document has been released.';
        IFPSendForApprovalEventDescTxt: Label 'Approval of a Request For Information is requested.';
        IFPApprReqCancelledEventDescTxt: Label 'An approval request for a Request For Information has been canceled.';
        IFPReleasedEventDescTxt: Label 'A Request For Information has been released.';
        VendDebarmentSendForApprovalEventDescTxt: Label 'Approval of a Vendor Debarment/Reinstatement is requested.';
        VendDebarmentApprReqCancelledEventDescTxt: Label 'An approval request for a Vendor Debarment/Reinstatement has been canceled.';
        VendDebarmentReleasedEventDescTxt: Label 'A Vendor Debarment/Reinstatement  has been released.';
        ProcPlanSendForApprovalEventDescTxt: Label 'Approval of a Procuremnet Plan is requested.';
        ProcPlanApprReqCancelledEventDescTxt: Label 'An approval request for a Procurement Plan has been canceled.';
        ProcPlanReleasedEventDescTxt: Label 'A Procurement Plan  has been released.';
        TenderCommitteSendForApprovalEventDescTxt: Label 'Approval of a Tender Committe is requested.';
        TenderCommitteApprReqCancelledEventDescTxt: Label 'An approval request for a Tender Committe has been canceled.';
        TenderCommitteReleasedEventDescTxt: Label 'A Tender Committe  has been released.';
        BidEvaluationSendForApprovalEventDescTxt: Label 'Approval of a Bid Evaluation is requested.';
        BidEvaluationApprReqCancelledEventDescTxt: Label 'An approval request for a Bid Evaluation has been canceled.';
        BidEvaluationReleasedEventDescTxt: Label 'A Bid Evaluation  has been released.';
        BidOpeningSendForApprovalEventDescTxt: Label 'Approval of a Bid Opening is requested.';
        BidOpeningApprReqCancelledEventDescTxt: Label 'An approval request for a Bid Opening has been canceled.';
        BidOpeningReleasedEventDescTxt: Label 'A Bid Opening  has been released.';
        BidTabulationSendForApprovalEventDescTxt: Label 'Approval of a Bid Tabulation is requested.';
        BidTabulationApprReqCancelledEventDescTxt: Label 'An approval request for a Bid Tabulation has been canceled.';
        BidTabulationReleasedEventDescTxt: Label 'A Bid Tabulation  has been released.';
        IFSSendForApprovalEventDescTxt: Label 'Approval of an Invitation For Supply is requested.';
        IFSApprReqCancelledEventDescTxt: Label 'An approval request for an Invitation For Supplyhas been canceled.';
        IFSReleasedEventDescTxt: Label 'An Invitation For Supply  has been released.';
        WorkflowEventHandling: Codeunit "Workflow Event Handling";

    procedure RunWorkflowOnSendImpMemoForApprovalCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendImpMemoForApproval'));
    end;

    procedure RunWorkflowOnCancelImpMemoApprovalRequestCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelImpMemoApprovalRequest'));
    end;

    procedure RunWorkflowOnAfterReleaseImpMemoCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleaseImpMemo'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnSendImpMemoForApproval', '', false, false)]
    procedure RunWorkflowOnSendImpMemoForApproval(var ImprestMemo: Record "Imprest Memo")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnSendImpMemoForApprovalCode,ImprestMemo);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnCancelImpMemoApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelImpMemoApprovalRequest(var ImprestMemo: Record "Imprest Memo")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelImpMemoApprovalRequestCode,ImprestMemo);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Imprest Memo", 'OnAfterReleaseImpMemo', '', false, false)]
    procedure RunWorkflowOnAfterReleaseImpMemoDoc(var ImprestMemo: Record "Imprest Memo")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnAfterReleaseImpMemoCode,ImprestMemo);
    end;

    procedure RunWorkflowOnSendPaymentsForApprovalCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendPaymentsForApproval'));
    end;

    procedure RunWorkflowOnCancelPaymentsApprovalRequestCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelPaymentsApprovalRequest'));
    end;

    procedure RunWorkflowOnAfterReleasePaymentsCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleasePayments'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnSendPaymentsForApproval', '', false, false)]
    procedure RunWorkflowOnSendPaymentsForApproval(var Payments: Record Payments)
    begin

        WorkflowManagement.HandleEvent(RunWorkflowOnSendPaymentsForApprovalCode,Payments);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnCancelPaymentsApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelPaymentsApprovalRequest(var Payments: Record Payments)
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelPaymentsApprovalRequestCode,Payments);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::Payments, 'OnAfterReleasePayments', '', false, false)]
    procedure RunWorkflowOnAfterReleasePaymentsDoc(var Payments: Record Payments)
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnAfterReleasePaymentsCode,Payments);
    end;

    procedure RunWorkflowOnSendPayPeriodForApprovalCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendPayPeriodForApproval'));
    end;

    procedure RunWorkflowOnCancelPayPeriodApprovalRequestCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelPayPeriodApprovalRequest'));
    end;

    procedure RunWorkflowOnAfterReleasePayPeriodCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleasePayPeriod'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnSendPayPeriodForApproval', '', false, false)]
    procedure RunWorkflowOnSendPayPeriodForApproval(var PayPeriod: Record "Payroll PeriodX")
    begin

        WorkflowManagement.HandleEvent(RunWorkflowOnSendPayPeriodForApprovalCode,PayPeriod);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnCancelPayPeriodApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelPayPeriodApprovalRequest(var PayPeriod: Record "Payroll PeriodX")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelPayPeriodApprovalRequestCode,PayPeriod);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Payroll period", 'OnAfterReleasePayPeriod', '', false, false)]
    procedure RunWorkflowOnAfterReleasePayPeriodDoc(var PayPeriod: Record "Payroll PeriodX")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnAfterReleasePayPeriodCode,PayPeriod);
    end;

    procedure RunWorkflowOnSendCopyRegForApprovalCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendCopyRegForApproval'));
    end;

    procedure RunWorkflowOnCancelCopyRegApprovalRequestCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelCopyRegApprovalRequest'));
    end;

    procedure RunWorkflowOnAfterReleaseCopyRegCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleaseCopyReg'));
    end;

    // Subscription disabled: the event does not exist in the publisher (it did not exist in BC14 either, so this never ran).
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnSendCopyRegForApproval', '', false, false)]
    procedure RunWorkflowOnSendCopyRegForApproval(var CopyReg: Record "Copyright Registration Table")
    begin

        WorkflowManagement.HandleEvent(RunWorkflowOnSendCopyRegForApprovalCode,CopyReg);
    end;

    // Subscription disabled: the event does not exist in the publisher (it did not exist in BC14 either, so this never ran).
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnCancelCopyRegApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelCopyRegApprovalRequest(var CopyReg: Record "Copyright Registration Table")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelCopyRegApprovalRequestCode,CopyReg);
    end;

    // Subscription disabled: the parameters do not match the publisher's event (copy-paste error in BC14, so this never ran).
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::Payments, 'OnAfterReleasePayments', '', false, false)]
    procedure RunWorkflowOnAfterReleaseCopyRegDoc(var CopyReg: Record "Copyright Registration Table")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnAfterReleaseCopyRegCode,CopyReg);
    end;

    procedure RunWorkflowOnSendOvertimeForApprovalCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendOvertimeForApproval'));
    end;

    procedure RunWorkflowOnCancelOvertimeApprovalRequestCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelOvertimeApprovalRequest'));
    end;

    procedure RunWorkflowOnAfterReleaseOvertimeCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleaseOvertime'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnSendOvertimeForApproval', '', false, false)]
    procedure RunWorkflowOnSendOvertimeForApproval(var Overtime: Record "Overtime Header")
    begin

        WorkflowManagement.HandleEvent(RunWorkflowOnSendOvertimeForApprovalCode,Overtime);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnCancelOvertimeApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelOvertimeApprovalRequest(var Overtime: Record "Overtime Header")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelOvertimeApprovalRequestCode,Overtime);
    end;

    // Subscription disabled: the parameters do not match the publisher's event (copy-paste error in BC14, so this never ran).
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::Payments, 'OnAfterReleasePayments', '', false, false)]
    procedure RunWorkflowOnAfterReleaseOvertimeDoc(var Overtime: Record "Overtime Header")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnAfterReleaseOvertimeCode,Overtime);
    end;

    procedure RunWorkflowOnSendTrainingAppForApprovalCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendOvertimeForApproval'));
    end;

    procedure RunWorkflowOnCancelTrainingAppApprovalRequestCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelOvertimeApprovalRequest'));
    end;

    procedure RunWorkflowOnAfterReleaseTrainingAppCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleaseOvertime'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnSendTrainingAppForApproval', '', false, false)]
    procedure RunWorkflowOnSendTrainingAppForApproval(var TrainingApp: Record "Training Requests")
    begin

        WorkflowManagement.HandleEvent(RunWorkflowOnSendOvertimeForApprovalCode,TrainingApp);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnCancelTrainingAppApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelTrainingAppApprovalRequest(var TrainingApp: Record "Training Requests")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelOvertimeApprovalRequestCode,TrainingApp);
    end;

    // Subscription disabled: the parameters do not match the publisher's event (copy-paste error in BC14, so this never ran).
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::Payments, 'OnAfterReleasePayments', '', false, false)]
    procedure RunWorkflowOnAfterReleaseTrainingAppDoc(var TrainingApp: Record "Training Requests")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnAfterReleaseOvertimeCode,TrainingApp);
    end;

    procedure RunWorkflowOnSendSalaryForApprovalCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendSalaryForApproval'));
    end;

    procedure RunWorkflowOnCancelSalaryApprovalRequestCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelSalaryApprovalRequest'));
    end;

    procedure RunWorkflowOnAfterReleaseSalaryCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleaseSalary'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnSendSalaryForApproval', '', false, false)]
    procedure RunWorkflowOnSendSalaryForApproval(var Salary: Record "Payroll Header")
    begin

        WorkflowManagement.HandleEvent(RunWorkflowOnSendSalaryForApprovalCode,Salary);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnCancelSalaryApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelSalaryApprovalRequest(var Salary: Record "Payroll Header")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelSalaryApprovalRequestCode,Salary);
    end;

    // Subscription disabled: the parameters do not match the publisher's event (copy-paste error in BC14, so this never ran).
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::Payments, 'OnAfterReleasePayments', '', false, false)]
    procedure RunWorkflowOnAfterReleaseSalaryDoc(var Salary: Record "Payroll Header")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnAfterReleaseSalaryCode,Salary);
    end;

    procedure RunWorkflowOnSendGFAForApprovalCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendGFAForApproval'));
    end;

    procedure RunWorkflowOnCancelGFAApprovalRequestCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelGFAApprovalRequest'));
    end;

    procedure RunWorkflowOnAfterReleaseGFACode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleaseGFA'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnSendGFAForApproval', '', false, false)]
    procedure RunWorkflowOnSendGFAForApproval(var GFA: Record "Grant Funding Application")
    begin

        WorkflowManagement.HandleEvent(RunWorkflowOnSendGFAForApprovalCode,GFA);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnCancelGFAApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelGFAApprovalRequest(var GFA: Record "Grant Funding Application")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelGFAApprovalRequestCode,GFA);
    end;

    // Subscription disabled: the event does not exist in the publisher (it did not exist in BC14 either, so this never ran).
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::Payments, 'OnAfterReleaseGFA', '', false, false)]
    procedure RunWorkflowOnAfterReleaseGFADoc(var GFA: Record "Grant Funding Application")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnAfterReleaseGFACode,GFA);
    end;

    procedure RunWorkflowOnSendProjectContractForApprovalCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendProjectContractForApproval'));
    end;

    procedure RunWorkflowOnCancelProjectContractApprovalRequestCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelProjectContractApprovalRequest'));
    end;

    procedure RunWorkflowOnAfterReleaseProjectContractCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleaseProjectContract'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnSendProjectContractForApproval', '', false, false)]
    procedure RunWorkflowOnSendProjectContractForApproval(var ProjectContract: Record "Project Contract Header")
    begin

        WorkflowManagement.HandleEvent(RunWorkflowOnSendProjectContractForApprovalCode,ProjectContract);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnCancelProjectContractApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelProjectContractApprovalRequest(var ProjectContract: Record "Project Contract Header")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelProjectContractApprovalRequestCode,ProjectContract);
    end;

    // Subscription disabled: the event does not exist in the publisher (it did not exist in BC14 either, so this never ran).
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::Payments, 'OnAfterReleaseProjectContract', '', false, false)]
    procedure RunWorkflowOnAfterReleaseProjectContractDoc(var ProjectContract: Record "Project Contract Header")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnAfterReleaseProjectContractCode,ProjectContract);
    end;

    procedure RunWorkflowOnSendFleetForApprovalCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendFleetForApproval'));
    end;

    procedure RunWorkflowOnCancelFleetApprovalRequestCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelFleetApprovalRequest'));
    end;

    procedure RunWorkflowOnAfterReleaseFleetCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleaseFleet'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnSendFleetForApproval', '', false, false)]
    procedure RunWorkflowOnSendFleetForApproval(var Fleet: Record "Transport Requisition")
    begin

        WorkflowManagement.HandleEvent(RunWorkflowOnSendFleetForApprovalCode,Fleet);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnCancelFleetApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelFleetApprovalRequest(var Fleet: Record "Transport Requisition")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelFleetApprovalRequestCode,Fleet);
    end;

    // Subscription disabled: the event does not exist in the publisher (it did not exist in BC14 either, so this never ran).
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::Payments, 'OnAfterReleaseFleet', '', false, false)]
    procedure RunWorkflowOnAfterReleaseFleetDoc(var Fleet: Record "Transport Requisition")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnAfterReleaseFleetCode,Fleet);
    end;

    procedure RunWorkflowOnSendProcDocForApprovalCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendProcDocForApproval'));
    end;

    procedure RunWorkflowOnCancelProcDocApprovalRequestCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelProcApprovalRequest'));
    end;

    procedure RunWorkflowOnAfterReleaseProcDocCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleaseProc'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnSendProcDocForApproval', '', false, false)]
    procedure RunWorkflowOnSendProcDocForApproval(var Procurement: Record "Procurement Request")
    begin

        WorkflowManagement.HandleEvent(RunWorkflowOnSendProcDocForApprovalCode,Procurement);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnCancelProcDocApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelProcDocApprovalRequest(var Procurement: Record "Procurement Request")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelProcDocApprovalRequestCode,Procurement);
    end;

    // Subscription disabled: the event does not exist in the publisher (it did not exist in BC14 either, so this never ran).
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::Payments, 'OnAfterReleaseProCDoc', '', false, false)]
    procedure RunWorkflowOnAfterReleaseProcDoc(var Procurement: Record "Procurement Request")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnAfterReleaseProcDocCode,Procurement);
    end;

    procedure RunWorkflowOnSendFileMovementForApprovalCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendFileMovementForApproval'));
    end;

    procedure RunWorkflowOnCancelFileMovementApprovalRequestCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelFileMovementApprovalRequest'));
    end;

    procedure RunWorkflowOnAfterReleaseFileMovementCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleaseFileMovement'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnSendFileMovementForApproval', '', false, false)]
    procedure RunWorkflowOnSendFileMovementForApproval(var FileMovement: Record "File Movement Header")
    begin

        WorkflowManagement.HandleEvent(RunWorkflowOnSendFileMovementForApprovalCode,FileMovement);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnCancelFileMovementApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelFileMovementApprovalRequest(var FileMovement: Record "File Movement Header")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelFileMovementApprovalRequestCode,FileMovement);
    end;

    // Subscription disabled: the event does not exist in the publisher (it did not exist in BC14 either, so this never ran).
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::Payments, 'OnAfterReleaseFileMovement', '', false, false)]
    procedure RunWorkflowOnAfterReleaseFileMovement(var FileMovement: Record "File Movement Header")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnAfterReleaseFileMovementCode,FileMovement);
    end;

    procedure RunWorkflowOnSendInspectionDocForApprovalCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendInspectionDocForApproval'));
    end;

    procedure RunWorkflowOnCancelInspectionDocApprovalRequestCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelInspectionApprovalRequest'));
    end;

    procedure RunWorkflowOnAfterReleaseInspectionDocCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleaseInspection'));
    end;

    // Subscription disabled: the publisher's event is spelled 'OnSendInpectionDocForApproval' (missing s), so in BC14 this never ran. Rename the event here to enable it.
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnSendInspectionDocForApproval', '', false, false)]
    procedure RunWorkflowOnSendInspectionDocForApproval(var Inspection: Record "Inspection Header1")
    begin

        WorkflowManagement.HandleEvent(RunWorkflowOnSendInspectionDocForApprovalCode,Inspection);
    end;

    // Subscription disabled: the publisher's event is spelled 'OnCancelInpectionDocApprovalRequest' (missing s), so in BC14 this never ran. Rename the event here to enable it.
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnCancelInspectionDocApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelInspectionDocApprovalRequest(var Inspection: Record "Inspection Header1")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelInspectionDocApprovalRequestCode,Inspection);
    end;

    // Subscription disabled: the event does not exist in the publisher (it did not exist in BC14 either, so this never ran).
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::Payments, 'OnAfterReleaseInspectionDoc', '', false, false)]
    procedure RunWorkflowOnAfterReleaseInspectionDoc(var Inspection: Record "Inspection Header1")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnAfterReleaseInspectionDocCode,Inspection);
    end;

    procedure RunWorkflowOnSendCommitteeDocForApprovalCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendCommitteeDocForApproval'));
    end;

    procedure RunWorkflowOnCancelCommitteeDocApprovalRequestCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelCommitteeApprovalRequest'));
    end;

    procedure RunWorkflowOnAfterReleaseCommitteeDocCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleaseCommittee'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnSendCommitteeDocForApproval', '', false, false)]
    procedure RunWorkflowOnSendCommitteeDocForApproval(var Committee: Record "Tender Commitee Appointment1")
    begin

        WorkflowManagement.HandleEvent(RunWorkflowOnSendCommitteeDocForApprovalCode,Committee);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnCancelCommitteeDocApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelCommitteeDocApprovalRequest(var Committee: Record "Tender Commitee Appointment1")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelCommitteeDocApprovalRequestCode,Committee);
    end;

    // Subscription disabled: the event does not exist in the publisher (it did not exist in BC14 either, so this never ran).
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::Payments, 'OnAfterReleaseCommitteeDoc', '', false, false)]
    procedure RunWorkflowOnAfterReleaseCommitteeDoc(var Committee: Record "Tender Commitee Appointment1")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnAfterReleaseCommitteeDocCode,Committee);
    end;

    procedure RunWorkflowOnSendIFPForApprovalCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendIFPForApproval'));
    end;

    procedure RunWorkflowOnCancelIFPApprovalRequestCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelIFPApprovalRequest'));
    end;

    procedure RunWorkflowOnAfterReleaseIFPCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleaseIFP'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnSendIFPForApproval', '', false, false)]
    procedure RunWorkflowOnSendIFPForApproval(var IFP: Record "Request For Information")
    begin

        WorkflowManagement.HandleEvent(RunWorkflowOnSendIFPForApprovalCode,IFP);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnCancelIFPApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelIFPApprovalRequest(var IFP: Record "Request For Information")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelIFPApprovalRequestCode,IFP);
    end;

    // Subscription disabled: the event does not exist in the publisher (it did not exist in BC14 either, so this never ran).
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::Payments, 'OnAfterReleaseIFP', '', false, false)]
    procedure RunWorkflowOnAfterReleaseIFP(var IFP: Record "Request For Information")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnAfterReleaseIFPCode,IFP);
    end;

    procedure RunWorkflowOnSendVendDebarmentForApprovalCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendVendDebarmentForApproval'));
    end;

    procedure RunWorkflowOnCancelVendDebarmentApprovalRequestCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelVendDebarmentApprovalRequest'));
    end;

    procedure RunWorkflowOnAfterReleaseVendDebarmentCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleaseVendDebarment'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnSendVendDebarmentForApproval', '', false, false)]
    procedure RunWorkflowOnSendVendDebarmentForApproval(var VendDebarment: Record "Vendor Debarment Voucher")
    begin

        WorkflowManagement.HandleEvent(RunWorkflowOnSendVendDebarmentForApprovalCode,VendDebarment);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnCancelVendDebarmentApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelVendDebarmentApprovalRequest(var VendDebarment: Record "Vendor Debarment Voucher")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelVendDebarmentApprovalRequestCode,VendDebarment);
    end;

    // Subscription disabled: the event does not exist in the publisher (it did not exist in BC14 either, so this never ran).
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::Payments, 'OnAfterReleaseVendDebarment', '', false, false)]
    procedure RunWorkflowOnAfterReleaseVendDebarment(var VendDebarment: Record "Vendor Debarment Voucher")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnAfterReleaseVendDebarmentCode,VendDebarment);
    end;

    procedure RunWorkflowOnSendProcPlanForApprovalCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendProcPlanForApproval'));
    end;

    procedure RunWorkflowOnCancelProcPlanApprovalRequestCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelProcPlanApprovalRequest'));
    end;

    procedure RunWorkflowOnAfterReleaseProcPlanCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleaseProcPlan'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnSendProcPlanForApproval', '', false, false)]
    procedure RunWorkflowOnSendProcPlanForApproval(var ProcPlan: Record "Procurement Plan")
    begin

        WorkflowManagement.HandleEvent(RunWorkflowOnSendProcPlanForApprovalCode,ProcPlan);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnCancelProcPlanApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelProcPlanApprovalRequest(var ProcPlan: Record "Procurement Plan")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelProcPlanApprovalRequestCode,ProcPlan);
    end;

    // Subscription disabled: the event does not exist in the publisher (it did not exist in BC14 either, so this never ran).
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::Payments, 'OnAfterReleaseProcPlan', '', false, false)]
    procedure RunWorkflowOnAfterReleaseProcPlan(var ProcPlan: Record "Procurement Plan")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnAfterReleaseProcPlanCode,ProcPlan);
    end;

    procedure RunWorkflowOnSendTenderCommitteForApprovalCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendTenderCommitteForApproval'));
    end;

    procedure RunWorkflowOnCancelTenderCommitteApprovalRequestCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelTenderCommitteApprovalRequest'));
    end;

    procedure RunWorkflowOnAfterReleaseTenderCommitteCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleaseTenderCommitte'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnSendTenderCommitteForApproval', '', false, false)]
    procedure RunWorkflowOnSendTenderCommitteForApproval(var TenderCommitte: Record "IFS Tender Committee")
    begin

        WorkflowManagement.HandleEvent(RunWorkflowOnSendTenderCommitteForApprovalCode,TenderCommitte);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnCancelTenderCommitteApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelTenderCommitteApprovalRequest(var TenderCommitte: Record "IFS Tender Committee")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelTenderCommitteApprovalRequestCode,TenderCommitte);
    end;

    // Subscription disabled: the event does not exist in the publisher (it did not exist in BC14 either, so this never ran).
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::Payments, 'OnAfterReleaseTenderCommitte', '', false, false)]
    procedure RunWorkflowOnAfterReleaseTenderCommitte(var TenderCommitte: Record "IFS Tender Committee")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnAfterReleaseTenderCommitteCode,TenderCommitte);
    end;

    procedure RunWorkflowOnSendBidEvaluationForApprovalCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendBidEvaluationForApproval'));
    end;

    procedure RunWorkflowOnCancelBidEvaluationApprovalRequestCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelBidEvaluationApprovalRequest'));
    end;

    procedure RunWorkflowOnAfterReleaseBidEvaluationCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleaseBidEvaluation'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnSendBidEvaluationForApproval', '', false, false)]
    procedure RunWorkflowOnSendBidEvaluationForApproval(var BidEvaluation: Record "Bid Evaluation Register")
    begin

        WorkflowManagement.HandleEvent(RunWorkflowOnSendBidEvaluationForApprovalCode,BidEvaluation);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnCancelBidEvaluationApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelBidEvaluationApprovalRequest(var BidEvaluation: Record "Bid Evaluation Register")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelBidEvaluationApprovalRequestCode,BidEvaluation);
    end;

    // Subscription disabled: the event does not exist in the publisher (it did not exist in BC14 either, so this never ran).
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::Payments, 'OnAfterReleaseBidEvaluation', '', false, false)]
    procedure RunWorkflowOnAfterReleaseBidEvaluation(var BidEvaluation: Record "Bid Evaluation Register")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnAfterReleaseBidEvaluationCode,BidEvaluation);
    end;

    procedure RunWorkflowOnSendBidOpeningForApprovalCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendBidOpeningForApproval'));
    end;

    procedure RunWorkflowOnCancelBidOpeningApprovalRequestCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelBidOpeningApprovalRequest'));
    end;

    procedure RunWorkflowOnAfterReleaseBidOpeningCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleaseBidOpening'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnSendBidOpeningForApproval', '', false, false)]
    procedure RunWorkflowOnSendBidOpeningForApproval(var BidOpening: Record "Bid Opening Register")
    begin

        WorkflowManagement.HandleEvent(RunWorkflowOnSendBidOpeningForApprovalCode,BidOpening);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnCancelBidOpeningApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelBidOpeningApprovalRequest(var BidOpening: Record "Bid Opening Register")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelBidOpeningApprovalRequestCode,BidOpening);
    end;

    // Subscription disabled: the event does not exist in the publisher (it did not exist in BC14 either, so this never ran).
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::Payments, 'OnAfterReleaseBidOpening', '', false, false)]
    procedure RunWorkflowOnAfterReleaseBidOpening(var BidOpening: Record "Bid Opening Register")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnAfterReleaseBidOpeningCode,BidOpening);
    end;

    procedure RunWorkflowOnSendBidTabulationForApprovalCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendBidTabulationForApproval'));
    end;

    procedure RunWorkflowOnCancelBidTabulationApprovalRequestCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelBidTabulationApprovalRequest'));
    end;

    procedure RunWorkflowOnAfterReleaseBidTabulationCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleaseBidTabulation'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnSendBidTabulationForApproval', '', false, false)]
    procedure RunWorkflowOnSendBidTabulationForApproval(var BidTabulation: Record "Bid Tabulation Header")
    begin

        WorkflowManagement.HandleEvent(RunWorkflowOnSendBidTabulationForApprovalCode,BidTabulation);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnCancelBidTabulationApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelBidTabulationApprovalRequest(var BidTabulation: Record "Bid Tabulation Header")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelBidTabulationApprovalRequestCode,BidTabulation);
    end;

    // Subscription disabled: the event does not exist in the publisher (it did not exist in BC14 either, so this never ran).
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::Payments, 'OnAfterReleaseBidTabulation', '', false, false)]
    procedure RunWorkflowOnAfterReleaseBidTabulation(var BidTabulation: Record "Bid Tabulation Header")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnAfterReleaseBidTabulationCode,BidTabulation);
    end;

    procedure RunWorkflowOnSendIFSForApprovalCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendIFSForApproval'));
    end;

    procedure RunWorkflowOnCancelIFSApprovalRequestCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelIFSApprovalRequest'));
    end;

    procedure RunWorkflowOnAfterReleaseIFSCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleaseIFS'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnSendIFSForApproval', '', false, false)]
    procedure RunWorkflowOnSendIFSForApproval(var IFS: Record "Standard Purchase Code")
    begin

        WorkflowManagement.HandleEvent(RunWorkflowOnSendIFSForApprovalCode,IFS);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnCancelIFSApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelIFSApprovalRequest(var IFS: Record "Standard Purchase Code")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelIFSApprovalRequestCode,IFS);
    end;

    // Subscription disabled: the event does not exist in the publisher (it did not exist in BC14 either, so this never ran).
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::Payments, 'OnAfterReleaseIFS', '', false, false)]
    procedure RunWorkflowOnAfterReleaseIFS(var IFS: Record "Standard Purchase Code")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnAfterReleaseIFSCode,IFS);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Event Handling", 'OnAddWorkflowEventsToLibrary', '', false, false)]
    local procedure AddCustomEventsToLibrary()
    begin

        //added by daudi on 09/05/2017
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendImpMemoForApprovalCode,DATABASE::"Imprest Memo",
          ImpMemoSendForApprovalEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelImpMemoApprovalRequestCode,DATABASE::"Imprest Memo",
          ImpMemoApprReqCancelledEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnAfterReleaseImpMemoCode,DATABASE::"Imprest Memo",
          ImpMemoReleasedEventDescTxt,0,FALSE);

        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendPaymentsForApprovalCode,DATABASE::Payments,
          PaymentsSendForApprovalEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelPaymentsApprovalRequestCode,DATABASE::Payments,
          PaymentsApprReqCancelledEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnAfterReleasePaymentsCode,DATABASE::Payments,
          PaymentsReleasedEventDescTxt,0,FALSE);

        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendPayPeriodForApprovalCode,DATABASE::"Payroll PeriodX",
          PayPeriodSendForApprovalEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelPayPeriodApprovalRequestCode,DATABASE::"Payroll PeriodX",
          PayPeriodApprReqCancelledEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnAfterReleasePayPeriodCode,DATABASE::"Payroll PeriodX",
          PayPeriodReleasedEventDescTxt,0,FALSE);

        ///copyright registation
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendCopyRegForApprovalCode,DATABASE::"Copyright Registration Table",
          CopyRegSendForApprovalEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelCopyRegApprovalRequestCode,DATABASE::"Copyright Registration Table",
          CopyRegApprReqCancelledEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnAfterReleaseCopyRegCode,DATABASE::"Copyright Registration Table",
          CopyRegReleasedEventDescTxt,0,FALSE);
        //
        ///Overtime Application
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendOvertimeForApprovalCode,DATABASE::"Overtime Header",
          OvertimeSendForApprovalEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelOvertimeApprovalRequestCode,DATABASE::"Overtime Header",
          OvertimeApprReqCancelledEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnAfterReleaseOvertimeCode,DATABASE::"Overtime Header",
          OvertimeReleasedEventDescTxt,0,FALSE);
        //
        ///Training Application
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendTrainingAppForApprovalCode,DATABASE::"Training Requests",
          TrainingAppSendForApprovalEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelTrainingAppApprovalRequestCode,DATABASE::"Training Requests",
          TrainingAPPApprReqCancelledEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnAfterReleaseTrainingAppCode,DATABASE::"Training Requests",
          TrainingAPPReleasedEventDescTxt,0,FALSE);


        ///Salary Voucher
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendSalaryForApprovalCode,DATABASE::"Payroll Header",
          SalarySendForApprovalEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelSalaryApprovalRequestCode,DATABASE::"Payroll Header",
          SalaryApprReqCancelledEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnAfterReleaseSalaryCode,DATABASE::"Payroll Header",
          SalaryReleasedEventDescTxt,0,FALSE);
        //

        ///Grant Funding Application
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendGFAForApprovalCode,DATABASE::"Grant Funding Application",
          GFASendForApprovalEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelGFAApprovalRequestCode,DATABASE::"Grant Funding Application",
          GFAApprReqCancelledEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnAfterReleaseGFACode,DATABASE::"Grant Funding Application",
          GFAReleasedEventDescTxt,0,FALSE);

        ///Project Contract
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendProjectContractForApprovalCode,DATABASE::"Project Contract Header",
          ProjectContractSendForApprovalEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelProjectContractApprovalRequestCode,DATABASE::"Project Contract Header",
          ProjectContractApprReqCancelledEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnAfterReleaseProjectContractCode,DATABASE::"Project Contract Header",
          ProjectContractReleasedEventDescTxt,0,FALSE);

        ///Fleet Requisition
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendFleetForApprovalCode,DATABASE::"Transport Requisition",
          FleetSendForApprovalEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelFleetApprovalRequestCode,DATABASE::"Transport Requisition",
          FleetApprReqCancelledEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnAfterReleaseFleetCode,DATABASE::"Transport Requisition",
          FleetReleasedEventDescTxt,0,FALSE);

        ///Procurement Methods
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendProcDocForApprovalCode,DATABASE::"Procurement Request",
          ProcDocSendForApprovalEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelProcDocApprovalRequestCode,DATABASE::"Procurement Request",
          ProcDocApprReqCancelledEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnAfterReleaseProcDocCode,DATABASE::"Procurement Request",
          ProcDOcReleasedEventDescTxt,0,FALSE);

        ///File Movement
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendFileMovementForApprovalCode,DATABASE::"File Movement Header",
          FileMovementSendForApprovalEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelFileMovementApprovalRequestCode,DATABASE::"File Movement Header",
          FileMovementApprReqCancelledEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnAfterReleaseFileMovementCode,DATABASE::"File Movement Header",
          FileMovementReleasedEventDescTxt,0,FALSE);

        ///Inspection.....22.10.2019 Hunaina
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendInspectionDocForApprovalCode,DATABASE::"Inspection Header1",
          InspectionDocSendForApprovalEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelInspectionDocApprovalRequestCode,DATABASE::"Inspection Header1",
          InspectionDocApprReqCancelledEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnAfterReleaseInspectionDocCode,DATABASE::"Inspection Header1",
          InspectionDocReleasedEventDescTxt,0,FALSE);

        ///Committee.....22.10.2019 Hunaina
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendCommitteeDocForApprovalCode,DATABASE::"Tender Commitee Appointment1",
          CommitteeDocSendForApprovalEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelCommitteeDocApprovalRequestCode,DATABASE::"Tender Commitee Appointment1",
          CommitteeDocApprReqCancelledEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnAfterReleaseCommitteeDocCode,DATABASE::"Tender Commitee Appointment1",
          CommitteeDocReleasedEventDescTxt,0,FALSE);

        ///Request for Information
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendIFPForApprovalCode,DATABASE::"Request For Information",
          IFPSendForApprovalEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelIFPApprovalRequestCode,DATABASE::"Request For Information",
          IFPApprReqCancelledEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnAfterReleaseIFPCode,DATABASE::"Request For Information",
          IFPReleasedEventDescTxt,0,FALSE);

        ///Vendor Debarment Voucher
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendVendDebarmentForApprovalCode,DATABASE::"Vendor Debarment Voucher",
          VendDebarmentSendForApprovalEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelVendDebarmentApprovalRequestCode,DATABASE::"Vendor Debarment Voucher",
          VendDebarmentApprReqCancelledEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnAfterReleaseVendDebarmentCode,DATABASE::"Vendor Debarment Voucher",
          VendDebarmentReleasedEventDescTxt,0,FALSE);

        ///Procurement Methods
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendProcPlanForApprovalCode,DATABASE::"Procurement Plan",
          ProcPlanSendForApprovalEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelProcPlanApprovalRequestCode,DATABASE::"Procurement Plan",
          ProcPlanApprReqCancelledEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnAfterReleaseProcPlanCode,DATABASE::"Procurement Plan",
          ProcPlanReleasedEventDescTxt,0,FALSE);

          ///Tender Committee
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendTenderCommitteForApprovalCode,DATABASE::"IFS Tender Committee",
          TenderCommitteSendForApprovalEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelTenderCommitteApprovalRequestCode,DATABASE::"IFS Tender Committee",
          TenderCommitteApprReqCancelledEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnAfterReleaseTenderCommitteCode,DATABASE::"IFS Tender Committee",
          TenderCommitteReleasedEventDescTxt,0,FALSE);
          ///Bid Evaluation
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendBidEvaluationForApprovalCode,DATABASE::"Bid Evaluation Register",
          BidEvaluationSendForApprovalEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelBidEvaluationApprovalRequestCode,DATABASE::"Bid Evaluation Register",
          BidEvaluationApprReqCancelledEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnAfterReleaseBidEvaluationCode,DATABASE::"Bid Evaluation Register",
          BidEvaluationReleasedEventDescTxt,0,FALSE);
          ///Bid Opening
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendBidOpeningForApprovalCode,DATABASE::"Bid Opening Register",
          BidOpeningSendForApprovalEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelBidOpeningApprovalRequestCode,DATABASE::"Bid Opening Register",
          BidOpeningApprReqCancelledEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnAfterReleaseBidOpeningCode,DATABASE::"Bid Opening Register",
          BidOpeningReleasedEventDescTxt,0,FALSE);
          ///Bid Tabulation
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendBidTabulationForApprovalCode,DATABASE::"Bid Tabulation Header",
          BidTabulationSendForApprovalEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelBidTabulationApprovalRequestCode,DATABASE::"Bid Tabulation Header",
          BidTabulationApprReqCancelledEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnAfterReleaseBidTabulationCode,DATABASE::"Bid Tabulation Header",
          BidTabulationReleasedEventDescTxt,0,FALSE);

        ///Invitation For Supply
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendIFSForApprovalCode,DATABASE::"Standard Purchase Code",
          IFSSendForApprovalEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelIFSApprovalRequestCode,DATABASE::"Standard Purchase Code",
          IFSApprReqCancelledEventDescTxt,0,FALSE);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnAfterReleaseIFSCode,DATABASE::"Standard Purchase Code",
          IFSReleasedEventDescTxt,0,FALSE);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Event Handling", 'OnAddWorkflowEventPredecessorsToLibrary', '', false, false)]
    local procedure AddCustomEventPredecessors(EventFunctionName: Code[128])
    begin
        CASE EventFunctionName OF
          RunWorkflowOnCancelImpMemoApprovalRequestCode:
            BEGIN
            WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelImpMemoApprovalRequestCode,RunWorkflowOnSendImpMemoForApprovalCode);
            END;
          RunWorkflowOnCancelPaymentsApprovalRequestCode:
            BEGIN
            WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelPaymentsApprovalRequestCode,RunWorkflowOnSendPaymentsForApprovalCode);
            END;
          RunWorkflowOnCancelPayPeriodApprovalRequestCode:
            BEGIN
            WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelPayPeriodApprovalRequestCode,RunWorkflowOnSendPayPeriodForApprovalCode);

          //copyright registration
            END;
          RunWorkflowOnCancelCopyRegApprovalRequestCode:
            BEGIN
            WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelCopyRegApprovalRequestCode,RunWorkflowOnSendCopyRegForApprovalCode);

          //
            END;
          RunWorkflowOnCancelOvertimeApprovalRequestCode:
            BEGIN
            WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelOvertimeApprovalRequestCode,RunWorkflowOnSendOvertimeForApprovalCode);
            END;
          RunWorkflowOnCancelTrainingAppApprovalRequestCode:
            BEGIN
            WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelTrainingAppApprovalRequestCode,RunWorkflowOnSendTrainingAppForApprovalCode);
            END;
          RunWorkflowOnCancelSalaryApprovalRequestCode:
            BEGIN
            WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelSalaryApprovalRequestCode,RunWorkflowOnSendSalaryForApprovalCode);
            END;
          RunWorkflowOnCancelProcDocApprovalRequestCode:
            BEGIN
            WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelProcDocApprovalRequestCode,RunWorkflowOnSendProcDocForApprovalCode);
            END;
          RunWorkflowOnCancelFileMovementApprovalRequestCode:
            BEGIN
            WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelFileMovementApprovalRequestCode,RunWorkflowOnSendFileMovementForApprovalCode);
          //Inspection....22.10.2019 Hunaina
            END;
          RunWorkflowOnCancelInspectionDocApprovalRequestCode:
            BEGIN
            WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelInspectionDocApprovalRequestCode,RunWorkflowOnSendInspectionDocForApprovalCode);
          //Committee....22.10.2019 Hunaina
            END;
          RunWorkflowOnCancelCommitteeDocApprovalRequestCode:
            BEGIN
            WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelCommitteeDocApprovalRequestCode,RunWorkflowOnSendCommitteeDocForApprovalCode);
            END;
          RunWorkflowOnCancelIFPApprovalRequestCode:
            BEGIN
          WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelIFPApprovalRequestCode,RunWorkflowOnSendIFPForApprovalCode);
            END;
          RunWorkflowOnCancelVendDebarmentApprovalRequestCode:
            BEGIN
            WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelVendDebarmentApprovalRequestCode,RunWorkflowOnSendVendDebarmentForApprovalCode);
            END;
          RunWorkflowOnCancelProcPlanApprovalRequestCode:
            BEGIN
            WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelProcPlanApprovalRequestCode,RunWorkflowOnSendProcPlanForApprovalCode);
          //Tender Committe
            END;
          RunWorkflowOnCancelTenderCommitteApprovalRequestCode:
            BEGIN
            WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelTenderCommitteApprovalRequestCode,RunWorkflowOnSendTenderCommitteForApprovalCode);
            END;
          RunWorkflowOnCancelBidEvaluationApprovalRequestCode:
            BEGIN
            WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelBidEvaluationApprovalRequestCode,RunWorkflowOnSendBidEvaluationForApprovalCode);
            END;
          RunWorkflowOnCancelBidOpeningApprovalRequestCode:
            BEGIN
            WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelBidOpeningApprovalRequestCode,RunWorkflowOnSendBidOpeningForApprovalCode);
            END;
          RunWorkflowOnCancelBidTabulationApprovalRequestCode:
            BEGIN
            WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelBidTabulationApprovalRequestCode,RunWorkflowOnSendBidTabulationForApprovalCode);
            END;
          RunWorkflowOnCancelIFSApprovalRequestCode:
            BEGIN
            WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelIFSApprovalRequestCode,RunWorkflowOnSendIFSForApprovalCode);
            END;
          WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode:
            BEGIN
            //added by daudi on 09/05/2017
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendImpMemoForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendPaymentsForApprovalCode);
                WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendPayPeriodForApprovalCode);
            //Copyright Registration
            WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendCopyRegForApprovalCode);
              //
               //Overtime Application
            WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendOvertimeForApprovalCode);
              //

            //Grant Funding Application
            WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendGFAForApprovalCode);
              //Project Contracts
            WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendProjectContractForApprovalCode);
            //Fleet Requisition
            WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendFleetForApprovalCode);
              //
                  WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendTrainingAppForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendSalaryForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendProcDocForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendFileMovementForApprovalCode);
              ///Inspection....22.10.2019 Hunaina
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendInspectionDocForApprovalCode);
              ///Committee....22.10.2019 Hunaina
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendCommitteeDocForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendIFPForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendVendDebarmentForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendProcPlanForApprovalCode);
              //Tender Committe
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendTenderCommitteForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendBidEvaluationForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendBidOpeningForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendBidTabulationForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendIFSForApprovalCode);
            END;
          WorkflowEventHandling.RunWorkflowOnRejectApprovalRequestCode:
            BEGIN
            //added by daudi on 09/05/2017
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendImpMemoForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendPaymentsForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendPayPeriodForApprovalCode);
              //copyright registration
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendCopyRegForApprovalCode);
              //
              //Overtime Application
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendOvertimeForApprovalCode);
              //
              //Grant Funding Application
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendGFAForApprovalCode);
              //
              //Project Contracts
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendProjectContractForApprovalCode);
              //Fleet Requisition
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendFleetForApprovalCode);
              //
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendTrainingAppForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendSalaryForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendProcDocForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendFileMovementForApprovalCode);
              ///Inspection....22.10.2019 Hunaina
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendInspectionDocForApprovalCode);
              ///Committee...22.10.2019 Hunaina
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendCommitteeDocForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendIFPForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendVendDebarmentForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendProcPlanForApprovalCode);
              //Tender Committee
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendTenderCommitteForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendBidEvaluationForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendBidOpeningForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendBidTabulationForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendIFSForApprovalCode);
            END;
          WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode:
            BEGIN
            //added by daudi on 09/05/2017
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode,RunWorkflowOnSendImpMemoForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode,RunWorkflowOnSendPaymentsForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode,RunWorkflowOnSendPayPeriodForApprovalCode);
              //Copyright registation
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode,RunWorkflowOnSendCopyRegForApprovalCode);
              //
              //Overtime Application
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode,RunWorkflowOnSendOvertimeForApprovalCode);
              //
              //Grant Funding Application
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode,RunWorkflowOnSendGFAForApprovalCode);
              //Project Contract
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode,RunWorkflowOnSendProjectContractForApprovalCode);
               //Fleet Requisition
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode,RunWorkflowOnSendFleetForApprovalCode);
              //

              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode,RunWorkflowOnSendTrainingAppForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode,RunWorkflowOnSendSalaryForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode,RunWorkflowOnSendProcDocForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode,RunWorkflowOnSendFileMovementForApprovalCode);
              ///Inspection...22.10.2019
               WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode,RunWorkflowOnSendInspectionDocForApprovalCode);
               ///Committee...22.10.2019
                WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode,RunWorkflowOnSendCommitteeDocForApprovalCode);

              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode,RunWorkflowOnSendIFPForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode,RunWorkflowOnSendVendDebarmentForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode,RunWorkflowOnSendProcPlanForApprovalCode);
              //Tender Committe
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode,RunWorkflowOnSendTenderCommitteForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode,RunWorkflowOnSendBidEvaluationForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode,RunWorkflowOnSendBidOpeningForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode,RunWorkflowOnSendBidTabulationForApprovalCode);
              WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode,RunWorkflowOnSendIFSForApprovalCode);
            END;
        END;
    end;
}

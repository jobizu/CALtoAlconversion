codeunit 50000 "Dynasoft Workflow Events"
{

    trigger OnRun()
    begin
    end;

    var
        WFHandler: Codeunit "Workflow Event Handling";
        WorkflowManagement: Codeunit "Workflow Management";
        "....daudi added....": TextConst;
        ImpMemoSendForApprovalEventDescTxt: Label 'Approval of an Imprest Memo is requested.';
        ImpMemoApprReqCancelledEventDescTxt: Label 'An approval request for an Imprest Memo has been canceled.';
        ImpMemoReleasedEventDescTxt: Label 'An Imprest Memo has been released.';
        PaymentsSendForApprovalEventDescTxt: Label 'Approval of a payment is requested.';
        PaymentsApprReqCancelledEventDescTxt: Label 'An approval request for a payment has been canceled.';
        PaymentsReleasedEventDescTxt: Label 'A payment has been released.';
        PayPeriodSendForApprovalEventDescTxt: Label 'Approval of a Payroll Period is requested.';
        PayPeriodApprReqCancelledEventDescTxt: Label 'An approval request for a Payroll Period has been canceled.';
        PayPeriodReleasedEventDescTxt: Label 'A Payroll Period has been released.';
        LeaveAppSendForApprovalEventDescTxt: Label 'Approval of a Leave Application is requested.';
        LeaveAppApprReqCancelledEventDescTxt: Label 'An approval request for a Leave Application has been canceled.';
        LeaveAppReleasedEventDescTxt: Label 'A Leave Application has been released.';

    procedure AddEventsToLib()
    begin
        //---------------------------------------------1. Approval Events--------------------------------------------------------------
          //leave application
          WFHandler.AddEventToLibrary(RunWorkflowOnSendLeaveAppForApprovalCode,
                                      DATABASE::"HR Leave Application",LeaveAppSendForApprovalEventDescTxt,0,FALSE);
          WFHandler.AddEventToLibrary(RunWorkflowOnCancelLeaveAppApprovalRequestCode,
                                      DATABASE::"HR Leave Application",LeaveAppApprReqCancelledEventDescTxt,0,FALSE);
          WFHandler.AddEventToLibrary(RunWorkflowOnAfterReleaseLeaveAppCode,DATABASE::"HR Leave Application",
          LeaveAppReleasedEventDescTxt,0,FALSE);

          //Payment Header
          /*WFHandler.AddEventToLibrary(RunWorkflowOnSendPaymentsForApprovalCode,
                                      DATABASE::Payments,PaymentsSendForApprovalEventDescTxt,0,FALSE);
          WFHandler.AddEventToLibrary(RunWorkflowOnCancelPaymentApprovalRequestCode,
                                      DATABASE::Payments,PaymentsApprReqCancelledEventDescTxt,0,FALSE);
          WFHandler.AddEventToLibrary(RunWorkflowOnAfterReleasePaymentsCode,DATABASE::Payments,
          PaymentsReleasedEventDescTxt,0,FALSE);*/

          /*
          //Receipt Header
          WFHandler.AddEventToLibrary(RunWorkflowOnSendReceiptDocForApprovalCode,
                                      DATABASE::"Receipt Header",'Approval of a Receipt Document is Requested.',0,FALSE);
          WFHandler.AddEventToLibrary(RunWorkflowOnCancelReceiptApprovalRequestCode,
                                      DATABASE::"Receipt Header",'An Approval request for a Receipt Document is Canceled.',0,FALSE);
          //Client Application
          WFHandler.AddEventToLibrary(RunWorkflowOnSendClientApplicationForApprovalCode,
                                      DATABASE::"Membership Applications",'Approval of a Member Application is Requested.',0,FALSE);
          WFHandler.AddEventToLibrary(RunWorkflowOnCancelClientApplicationApprovalRequestCode,
                                      DATABASE::"Membership Applications",'An Approval request for a Member Application is canceled.',0,FALSE);
          //Loan Booking
          WFHandler.AddEventToLibrary(RunWorkflowOnSendLoanBookingForApprovalCode,
                                      DATABASE::"Loans Register",'Approval of a Loan Application is Requested.',0,FALSE);
          WFHandler.AddEventToLibrary(RunWorkflowOnCancelLoanBookingApprovalRequestCode,
                                      DATABASE::"Loans Register",'An Approval request for a Loan Application is canceled.',0,FALSE);
          //Loan Disbursement
          WFHandler.AddEventToLibrary(RunWorkflowOnSendLoanDisbursementForApprovalCode,
                                      DATABASE::"Loan Disburesment-Batching",'Approval of a Loan Disbursement is Requested.',0,FALSE);
          WFHandler.AddEventToLibrary(RunWorkflowOnCancelLoanDisbursementApprovalRequestCode,
                                      DATABASE::"Loan Disburesment-Batching",'An Approval request for a Loan Disbursement is canceled.',0,FALSE);
                                      */
          //-------------------------------------------End Approval Events-------------------------------------------------------------
    end;

    procedure AddEventsPredecessor()
    begin
        //--------------------------------------1.Approval,Rejection,Delegation Predecessors------------------------------------------------
           //WFHandler.AddEventPredecessor(WFHandler.runworkflowon,RunWorkflowOnCancelLeaveAppApprovalRequestCode);
            WFHandler.AddEventPredecessor(WFHandler.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendLeaveAppForApprovalCode);
            WFHandler.AddEventPredecessor(WFHandler.RunWorkflowOnRejectApprovalRequestCode,RunWorkflowOnSendLeaveAppForApprovalCode);
            WFHandler.AddEventPredecessor(WFHandler.RunWorkflowOnDelegateApprovalRequestCode,RunWorkflowOnSendLeaveAppForApprovalCode);


          //Payment Header
          /*WFHandler.AddEventPredecessor(WFHandler.RunWorkflowOnCancelPaymentsApprovalRequestCode,RunWorkflowOnCancelPaymentsApprovalRequestCode);
            WFHandler.AddEventPredecessor(WFHandler.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendPaymentsForApprovalCode);
            WFHandler.AddEventPredecessor(WFHandler.RunWorkflowOnRejectApprovalRequestCode,RunWorkflowOnSendPaymentsForApprovalCode);
            WFHandler.AddEventPredecessor(WFHandler.RunWorkflowOnDelegateApprovalRequestCode,RunWorkflowOnSendPaymentsForApprovalCode);*/

          /*//Receipt Header
            WFHandler.AddEventPredecessor(WFHandler.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendReceiptDocForApprovalCode);
            WFHandler.AddEventPredecessor(WFHandler.RunWorkflowOnRejectApprovalRequestCode,RunWorkflowOnSendReceiptDocForApprovalCode);
            WFHandler.AddEventPredecessor(WFHandler.RunWorkflowOnDelegateApprovalRequestCode,RunWorkflowOnSendReceiptDocForApprovalCode);
          //Client Application
            WFHandler.AddEventPredecessor(WFHandler.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendClientApplicationForApprovalCode);
            WFHandler.AddEventPredecessor(WFHandler.RunWorkflowOnRejectApprovalRequestCode,RunWorkflowOnSendClientApplicationForApprovalCode);
            WFHandler.AddEventPredecessor(WFHandler.RunWorkflowOnDelegateApprovalRequestCode,RunWorkflowOnSendClientApplicationForApprovalCode);
          //Loan Booking
            WFHandler.AddEventPredecessor(WFHandler.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendLoanBookingForApprovalCode);
            WFHandler.AddEventPredecessor(WFHandler.RunWorkflowOnRejectApprovalRequestCode,RunWorkflowOnSendLoanBookingForApprovalCode);
            WFHandler.AddEventPredecessor(WFHandler.RunWorkflowOnDelegateApprovalRequestCode,RunWorkflowOnSendLoanBookingForApprovalCode);
          //Loan Disbursement
            WFHandler.AddEventPredecessor(WFHandler.RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendLoanDisbursementForApprovalCode);
            WFHandler.AddEventPredecessor(WFHandler.RunWorkflowOnRejectApprovalRequestCode,RunWorkflowOnSendLoanDisbursementForApprovalCode);
            WFHandler.AddEventPredecessor(WFHandler.RunWorkflowOnDelegateApprovalRequestCode,RunWorkflowOnSendLoanDisbursementForApprovalCode);*/
        //---------------------------------------End Approval,Rejection,Delegation Predecessors---------------------------------------------
    end;

    procedure RunWorkflowOnSendPaymentDocForApprovalCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendPaymentDocForApproval'));
    end;

    procedure RunWorkflowOnCancelPaymentApprovalRequestCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelPaymentApprovalRequest'));
    end;

    local procedure ".........Daudi added......"()
    begin
    end;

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

    local procedure "--------------additions for Payments-----------------------------------------"()
    begin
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

    local procedure "--------------additions for PayPeriods-----------------------------------------"()
    begin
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

    local procedure "--------------additions for Leave Application-----------------------------------------"()
    begin
    end;

    procedure RunWorkflowOnSendLeaveAppForApprovalCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendLeaveAppForApproval'));
    end;

    procedure RunWorkflowOnCancelLeaveAppApprovalRequestCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelLeaveAppApprovalRequest'));
    end;

    procedure RunWorkflowOnAfterReleaseLeaveAppCode(): Code[128]
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleaseLeaveApp'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnSendLeaveAppForApproval', '', false, false)]
    procedure RunWorkflowOnSendLeaveAppForApproval(var LeaveApp: Record "HR Leave Application")
    begin

        WorkflowManagement.HandleEvent(RunWorkflowOnSendLeaveAppForApprovalCode,LeaveApp);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Mgmt.", 'OnCancelLeaveAppApprovalRequest', '', false, false)]
    procedure RunWorkflowOnCancelLeaveAppApprovalRequest(var LeaveApp: Record "HR Leave Application")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelLeaveAppApprovalRequestCode,LeaveApp);
    end;

    // In C/AL this subscribed to Payments.OnAfterReleaseLeaveApp, an event that codeunit Payments never
    // declared, so it never ran. The subscription is disabled to keep that behaviour; add the event to the
    // leave release code and restore the attribute if leave release should trigger workflows.
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::Payments, 'OnAfterReleaseLeaveApp', '', false, false)]
    procedure RunWorkflowOnAfterReleaseLeaveAppDoc(var LeaveApp: Record "HR Leave Application")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnAfterReleaseLeaveAppCode,LeaveApp);
    end;
}

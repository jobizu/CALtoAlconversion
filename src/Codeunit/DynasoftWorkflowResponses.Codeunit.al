codeunit 50001 "Dynasoft Workflow Responses"
{

    trigger OnRun()
    begin
    end;

    var
        WFEventHandler: Codeunit "Workflow Event Handling";
        SurestepWFEvents: Codeunit "Dynasoft Workflow Events";
        WFResponseHandler: Codeunit "Workflow Response Handling";

    procedure AddResponsesToLib()
    begin
    end;

    procedure AddResponsePredecessors()
    begin
        //
         /* //Payment Header
          WFResponseHandler.AddResponsePredecessor(WFResponseHandler.SetStatusToPendingApprovalCode,
                                                   SurestepWFEvents.RunWorkflowOnSendPaymentDocForApprovalCode);
          WFResponseHandler.AddResponsePredecessor(WFResponseHandler.CreateApprovalRequestsCode,
                                                   SurestepWFEvents.RunWorkflowOnSendPaymentDocForApprovalCode);
          WFResponseHandler.AddResponsePredecessor(WFResponseHandler.SendApprovalRequestForApprovalCode,
                                                   SurestepWFEvents.RunWorkflowOnSendPaymentDocForApprovalCode);
          WFResponseHandler.AddResponsePredecessor(WFResponseHandler.OpenDocumentCode,
                                                   SurestepWFEvents.RunWorkflowOnCancelPaymentApprovalRequestCode);
          WFResponseHandler.AddResponsePredecessor(WFResponseHandler.CancelAllApprovalRequestsCode,
                                                   SurestepWFEvents.RunWorkflowOnCancelPaymentApprovalRequestCode);*/

          //Leave Application
          WFResponseHandler.AddResponsePredecessor(WFResponseHandler.SetStatusToPendingApprovalCode,
                                                   SurestepWFEvents.RunWorkflowOnSendLeaveAppForApprovalCode);
          WFResponseHandler.AddResponsePredecessor(WFResponseHandler.CreateApprovalRequestsCode,
                                                   SurestepWFEvents.RunWorkflowOnSendLeaveAppForApprovalCode);
          WFResponseHandler.AddResponsePredecessor(WFResponseHandler.SendApprovalRequestForApprovalCode,
                                                   SurestepWFEvents.RunWorkflowOnSendLeaveAppForApprovalCode);
          WFResponseHandler.AddResponsePredecessor(WFResponseHandler.OpenDocumentCode,
                                                   SurestepWFEvents.RunWorkflowOnCancelLeaveAppApprovalRequestCode);
          WFResponseHandler.AddResponsePredecessor(WFResponseHandler.CancelAllApprovalRequestsCode,
                                                   SurestepWFEvents.RunWorkflowOnCancelLeaveAppApprovalRequestCode);

        //-----------------------------End AddOn--------------------------------------------------------------------------------------
    end;

    procedure ReleasePaymentVoucher(var PaymentHeader: Record Payments)
    var
        PHeader: Record Payments;
    begin
        PHeader.RESET;
        PHeader.SETRANGE(PHeader."No.",PaymentHeader."No.");
        IF PHeader.FINDFIRST THEN BEGIN
          PHeader.Status:=PHeader.Status::Released;
          PHeader.MODIFY;
        END;
    end;

    procedure ReOpenPaymentVoucher(var PaymentHeader: Record Payments)
    var
        PHeader: Record Payments;
    begin
        PHeader.RESET;
        PHeader.SETRANGE(PHeader."No.",PaymentHeader."No.");
        IF PHeader.FINDFIRST THEN BEGIN
          PHeader.Status:=PHeader.Status::Open;
          PHeader.MODIFY;
        END;
    end;

    procedure ReleaseLeaveApplication(var LeaveApplication: Record "HR Leave Application")
    var
        LeaveApp: Record "HR Leave Application";
    begin
        LeaveApp.RESET;
        LeaveApp.SETRANGE(LeaveApp."Application Code",LeaveApplication."Application Code");
        IF LeaveApp.FINDFIRST THEN BEGIN
          LeaveApp.Status:=LeaveApp.Status::Released;
          LeaveApp.MODIFY;
        END;
    end;

    procedure ReOpenLeaveApplication(var LeaveApplication: Record "HR Leave Application")
    var
        LeaveApp: Record "HR Leave Application";
    begin
        LeaveApp.RESET;
        LeaveApp.SETRANGE(LeaveApp."Application Code",LeaveApplication."Application Code");
        IF LeaveApp.FINDFIRST THEN BEGIN
          LeaveApp.Status:=LeaveApp.Status::Open;
          LeaveApp.MODIFY;
        END;
    end;
}

codeunit 57003 Payments
{
    TableNo = Payments;

    trigger OnRun()
    var
        SalesLine: Record "Sales Line";
        TempVATAmountLine0: Record "VAT Amount Line" temporary;
        TempVATAmountLine1: Record "VAT Amount Line" temporary;
        PrepaymentMgt: Codeunit "Prepayment Mgt.";
        NotOnlyDropShipment: Boolean;
        PostingDate: Date;
        PrintPostedDocuments: Boolean;
    begin
        IF Status = Status::Released THEN
          EXIT;

        OnBeforeReleasePayments(Rec);
        //OnCheckImpMemoReleaseRestrictions;

        Status := Status::Released;



        MODIFY(TRUE);

        VALIDATE(Status);//Added by Morris to Push Committments
        OnAfterReleasePayments(Rec);
    end;

    var
        Text001: Label 'There is nothing to release for Payment %1.';
        SalesSetup: Record "Sales & Receivables Setup";
        InvtSetup: Record "Inventory Setup";
        WhseSalesRelease: Codeunit "Whse.-Sales Release";
        Text002: Label 'This document can only be released when the approval process is complete.';
        Text003: Label 'The approval process must be canceled or completed to reopen this document.';
        Text004: Label 'There are unposted prepayment amounts on the document of type %1 with the number %2.';
        Text005: Label 'There are unpaid prepayment invoices that are related to the document of type %1 with the number %2.';

    procedure Reopen(var Payments: Record Payments)
    begin
        OnBeforeReopenPayments(Payments);

        WITH Payments DO BEGIN
          IF Status = Status::Open THEN
            EXIT;
          Status := Status::Open;

          MODIFY(TRUE);

        END;

        OnAfterReopenPayments(Payments);
    end;

    procedure PerformManualRelease(var Payments: Record Payments)
    var
        PrepaymentMgt: Codeunit "Prepayment Mgt.";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
    begin
        WITH Payments DO BEGIN


        IF CustomApprovalsMgmt.IsPaymentsApprovalsWorkflowEnabled(Payments) AND (Payments.Status = Payments.Status::Open) THEN
          ERROR(Text002);

        CODEUNIT.RUN(CODEUNIT::Payments,Payments);
        END;
    end;

    procedure PerformManualReopen(var Payments: Record Payments)
    begin
        IF Payments.Status = Payments.Status::"Pending Approval" THEN
          ERROR(Text003);

        Reopen(Payments);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeReleasePayments(var Payments: Record Payments)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterReleasePayments(var Payments: Record Payments)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeReopenPayments(var Payments: Record Payments)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterReopenPayments(var Payments: Record Payments)
    begin
    end;

    procedure PerformSalaryRelease(var Salary: Record "Payroll Header")
    var
        PrepaymentMgt: Codeunit "Prepayment Mgt.";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
    begin
        WITH Salary DO BEGIN


        IF Status = Status::Released THEN
          EXIT;

        //OnBeforeReleasePayments(Rec);
        //OnCheckImpMemoReleaseRestrictions;

        Status := Status::Released;



        MODIFY(TRUE);
        END;
    end;

    procedure PerformSalaryReopen(var Salary: Record "Payroll Header")
    begin
        WITH Salary DO BEGIN
          IF Status = Status::Open THEN
            EXIT;
          Status := Status::Open;

          MODIFY(TRUE);

        END;
    end;
}

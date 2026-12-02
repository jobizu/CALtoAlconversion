codeunit 69005 "Release Payroll period"
{
    TableNo = "Payroll PeriodX";

    trigger OnRun()
    begin
        IF Status = Status::Released THEN
          EXIT;

        OnBeforeReleasePayPeriod(Rec);
        //OnCheckImpMemoReleaseRestrictions;

        Status := Status::Released;



        MODIFY(TRUE);

        OnAfterReleasePayPeriod(Rec);
    end;

    var
        Text001: Label 'There is nothing to release for Payroll Period %1.';
        Text002: Label 'This Period can only be released when the approval process is complete.';
        Text003: Label 'The approval process must be canceled or completed to reopen this period.';
        Text004: Label 'There are unposted prepayment amounts on the document of type %1 with the number %2.';
        Text005: Label 'There are unpaid prepayment invoices that are related to the document of type %1 with the number %2.';

    procedure Reopen(var PayPeriod: Record "Payroll PeriodX")
    begin
        //OnBeforeReopenPayments(Payments);

        WITH PayPeriod DO BEGIN
          IF Status = Status::Open THEN
            EXIT;
          Status := Status::Open;

          MODIFY(TRUE);

        END;

        OnAfterReopenPayPeriod(PayPeriod);
    end;

    procedure PerformManualRelease(var PayPeriod: Record "Payroll PeriodX")
    var
        PrepaymentMgt: Codeunit "Prepayment Mgt.";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
    begin
        WITH PayPeriod DO BEGIN


        IF CustomApprovalsMgmt.IsPayPeriodApprovalsWorkflowEnabled(PayPeriod) AND (PayPeriod.Status = PayPeriod.Status::Open) THEN
          ERROR(Text002);

        CODEUNIT.RUN(CODEUNIT::"Release Payroll period",PayPeriod);
        END;
    end;

    procedure PerformManualReopen(var PayPeriod: Record "Payroll PeriodX")
    begin
        IF PayPeriod.Status = PayPeriod.Status::"Pending Approval" THEN
          ERROR(Text003);

        Reopen(PayPeriod);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeReleasePayPeriod(var PayPeriod: Record "Payroll PeriodX")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterReleasePayPeriod(var PayPeriod: Record "Payroll PeriodX")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeReopenPayPeriod(var PayPeriod: Record "Payroll PeriodX")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterReopenPayPeriod(var PayPeriod: Record "Payroll PeriodX")
    begin
    end;
}

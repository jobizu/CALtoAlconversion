codeunit 57002 "Imprest Memo"
{
    TableNo = "Imprest Memo";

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

        OnBeforeReleaseImpMemo(Rec);
        //OnCheckImpMemoReleaseRestrictions;

        Status := Status::Released;



        MODIFY(TRUE);

        OnAfterReleaseImpMemo(Rec);
    end;

    var
        Text001: Label 'There is nothing to release for Imprest Memo %1.';
        SalesSetup: Record "Sales & Receivables Setup";
        InvtSetup: Record "Inventory Setup";
        WhseSalesRelease: Codeunit "Whse.-Sales Release";
        Text002: Label 'This document can only be released when the approval process is complete.';
        Text003: Label 'The approval process must be canceled or completed to reopen this document.';
        Text004: Label 'There are unposted prepayment amounts on the document of type %1 with the number %2.';
        Text005: Label 'There are unpaid prepayment invoices that are related to the document of type %1 with the number %2.';

    procedure Reopen(var ImprestMemo: Record "Imprest Memo")
    begin
        OnBeforeReopenImpMemo(ImprestMemo);

        WITH ImprestMemo DO BEGIN
          IF Status = Status::Open THEN
            EXIT;
          Status := Status::Open;
          VALIDATE(Status);
          MODIFY(TRUE);

        END;

        OnAfterReopenImpMemo(ImprestMemo);
    end;

    procedure PerformManualRelease(var ImprestMemo: Record "Imprest Memo")
    var
        PrepaymentMgt: Codeunit "Prepayment Mgt.";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
    begin
        WITH ImprestMemo DO
        BEGIN
          IF CustomApprovalsMgmt.IsImpMemoApprovalsWorkflowEnabled(ImprestMemo) AND (ImprestMemo.Status = ImprestMemo.Status::Open) THEN
            ERROR(Text002);

          CODEUNIT.RUN(CODEUNIT::"Imprest Memo",ImprestMemo);
        END;
    end;

    procedure PerformManualReopen(var ImprestMemo: Record "Imprest Memo")
    begin
        IF ImprestMemo.Status = ImprestMemo.Status::"Pending Approval" THEN
          ERROR(Text003);

        Reopen(ImprestMemo);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeReleaseImpMemo(var ImprestMemo: Record "Imprest Memo")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterReleaseImpMemo(var ImprestMemo: Record "Imprest Memo")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeReopenImpMemo(var ImprestMemo: Record "Imprest Memo")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterReopenImpMemo(var ImprestMemo: Record "Imprest Memo")
    begin
    end;
}

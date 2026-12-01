codeunit 50003 "Release Approval Document"
{
    TableNo = "Purchase Header";

    trigger OnRun()
    begin
    end;

    var
        Text001: Label 'There is nothing to release for the document of type %1 with the number %2.';
        Text002: Label 'This document can only be released when the approval process is complete.';
        Text003: Label 'The approval process must be cancelled or completed to reopen this document.';
        Text004: Label 'There are unposted prepayment amounts on the document of type %1 with the number %2.';
        Text005: Label 'There are unpaid prepayment invoices that are related to the document of type %1 with the number %2.';

    procedure ReleasePV(var PV: Record Payments1)
    begin

        IF PV.Status = PV.Status::Released THEN
          EXIT;

        //TESTFIELD("Buy-from Vendor No.");
        //IF PV."Document Type"=PV."Document Type"::"Payment Voucher" THEN BEGIN
        PV.Status := PV.Status::Released;
        PV.MODIFY(TRUE);
        //END;
    end;

    procedure Reopen(var PV: Record Payments1)
    begin
        WITH PV DO BEGIN
          IF Status = Status::Open THEN
            EXIT;
          Status := Status::Open;
          MODIFY(TRUE);
        END;
    end;

    procedure ReopenLeaveApp(LeaveApp: Record "HR Leave Application")
    begin
        WITH LeaveApp DO BEGIN
          IF Status = Status::Open THEN
            EXIT;
          Status := Status::Open;
          MODIFY(TRUE);
        END;
    end;

    procedure ReleaseLeaveApp(LeaveApp: Record "HR Leave Application")
    var
        ApprovalEntry: Record "Approval Entry";
        ApprovalMgtNotification: Codeunit "Email Notifications";
    begin
        IF LeaveApp.Status = LeaveApp.Status::Released THEN
          EXIT;

        LeaveApp.Status := LeaveApp.Status::Released;
        LeaveApp.MODIFY(TRUE);


         ApprovalEntry.RESET;
         ApprovalEntry.SETRANGE("Document No.",LeaveApp."Application Code");
         IF ApprovalEntry.FINDSET THEN BEGIN
          LeaveApp.RESET;
          LeaveApp.SETRANGE(LeaveApp."Application Code",ApprovalEntry."Document No.");
          IF LeaveApp.FIND('-')THEN BEGIN
          //LeaveApp.CreateLeaveLedgerEntries;

          ApprovalMgtNotification.SendLeaveApprovedMail(LeaveApp,ApprovalEntry);
          END;
          END;
    end;

    procedure ReopenCopyReg(CopyReg: Record "Copyright Registration Table")
    begin
        WITH CopyReg DO BEGIN
          IF Status = Status::Open THEN
            EXIT;
          Status := Status::Open;
          MODIFY(TRUE);
        END;
    end;

    procedure ReleaseCopyReg(CopyReg: Record "Copyright Registration Table")
    var
        ApprovalEntry: Record "Approval Entry";
        ApprovalMgtNotification: Codeunit "Email Notifications";
    begin
        IF CopyReg.Status = CopyReg.Status::Approved THEN
          EXIT;

        CopyReg.Status := CopyReg.Status::Approved;
        CopyReg.MODIFY(TRUE);
    end;

    procedure ReopenOvertime(Overtime: Record "Overtime Header")
    begin
        WITH Overtime DO BEGIN
          IF Status = Status::Open THEN
            EXIT;
          Status := Status::Open;
          MODIFY(TRUE);
        END;
    end;

    procedure ReleaseOvertime(Overtime: Record "Overtime Header")
    var
        ApprovalEntry: Record "Approval Entry";
        ApprovalMgtNotification: Codeunit "Email Notifications";
    begin
        IF Overtime.Status = Overtime.Status::Approved THEN
          EXIT;

        Overtime.Status := Overtime.Status::Approved;
        Overtime.MODIFY(TRUE);
    end;

    procedure ReopenTrainingApp(TrainingApp: Record "Training Requests")
    begin
        WITH TrainingApp DO BEGIN
          IF Status = Status::Open THEN
            EXIT;
          Status := Status::Open;
          MODIFY(TRUE);
        END;
    end;

    procedure ReleaseTrainingApp(TrainingApp: Record "Training Requests")
    var
        ApprovalEntry: Record "Approval Entry";
        ApprovalMgtNotification: Codeunit "Email Notifications";
    begin
        IF TrainingApp.Status = TrainingApp.Status::Approved THEN
          EXIT;

        TrainingApp.Status := TrainingApp.Status::Approved;
        TrainingApp.MODIFY(TRUE);
    end;

    procedure ReopenGFA(GFA: Record "Grant Funding Application")
    begin
        WITH GFA DO BEGIN
          IF "Approval Status" = "Approval Status"::Open THEN
            EXIT;
         "Approval Status" := "Approval Status"::Open;
          MODIFY(TRUE);
        END;
    end;

    procedure ReleaseGFA(GFA: Record "Grant Funding Application")
    var
        ApprovalEntry: Record "Approval Entry";
        ApprovalMgtNotification: Codeunit "Email Notifications";
    begin
        IF GFA."Approval Status" = GFA."Approval Status"::Released THEN
          EXIT;

        GFA."Approval Status" := GFA."Approval Status"::Released;
        GFA.MODIFY(TRUE);
    end;

    procedure ReopenProjectContract(ProjectContract: Record "Project Contract Header")
    begin
        WITH ProjectContract DO BEGIN
          IF "Approval Status" = "Approval Status"::Open THEN
            EXIT;
         "Approval Status" := "Approval Status"::Open;
          MODIFY(TRUE);
        END;
    end;

    procedure ReleaseProjectContract(ProjectContract: Record "Project Contract Header")
    var
        ApprovalEntry: Record "Approval Entry";
        ApprovalMgtNotification: Codeunit "Email Notifications";
    begin
        IF ProjectContract."Approval Status" = ProjectContract."Approval Status"::Released THEN
          EXIT;

        ProjectContract."Approval Status" := ProjectContract."Approval Status"::Released;
        ProjectContract.MODIFY(TRUE);
    end;

    procedure ReopenProcDoc(Procurement: Record "Procurement Request")
    begin
        WITH Procurement DO BEGIN
          IF Status = Status::Open THEN
            EXIT;
         Status := Status::Open;
          MODIFY(TRUE);
        END;
    end;

    procedure ReleaseProcDOc(Procurement: Record "Procurement Request")
    var
        ApprovalEntry: Record "Approval Entry";
        ApprovalMgtNotification: Codeunit "Email Notifications";
    begin
        IF Procurement.Status = Procurement.Status::Released THEN
          EXIT;

        Procurement.Status := Procurement.Status::Released ;
        Procurement.MODIFY(TRUE);
    end;

    procedure ReopenFleet(FLeet: Record "Transport Requisition")
    begin
        WITH FLeet DO BEGIN
          IF Status = Status::Open THEN
            EXIT;
         Status := Status::Open;
          MODIFY(TRUE);
        END;
    end;

    procedure ReleaseFleet(Fleet: Record "Transport Requisition")
    var
        ApprovalEntry: Record "Approval Entry";
        ApprovalMgtNotification: Codeunit "Email Notifications";
    begin
        IF Fleet.Status = Fleet.Status::Approved THEN
          EXIT;

        Fleet.Status := Fleet.Status::Approved;
        Fleet.MODIFY(TRUE);
    end;

    procedure ReopenInspectionDoc(Inspection: Record "Inspection Header1")
    begin
        WITH Inspection DO BEGIN
          IF Status = Status::Open THEN
            EXIT;
         Status := Status::Open;
          MODIFY(TRUE);
        END;
    end;

    procedure ReleaseInspectionDOc(Inspection: Record "Inspection Header1")
    var
        ApprovalEntry: Record "Approval Entry";
        ApprovalMgtNotification: Codeunit "Email Notifications";
    begin
        IF Inspection.Status = Inspection.Status::Released THEN
          EXIT;

        Inspection.Status := Inspection.Status::Released ;
        Inspection.MODIFY(TRUE);
    end;

    procedure ReopenCommitteeDoc(Committee: Record "Tender Commitee Appointment1")
    begin
        WITH Committee DO BEGIN
          IF Status = Status::Open THEN
            EXIT;
         Status := Status::Open;
          MODIFY(TRUE);
        END;
    end;

    procedure ReleaseCommitteeDOc(Committee: Record "Tender Commitee Appointment1")
    var
        ApprovalEntry: Record "Approval Entry";
        ApprovalMgtNotification: Codeunit "Email Notifications";
    begin
        IF Committee.Status = Committee.Status::Released THEN
          EXIT;

        Committee.Status := Committee.Status::Released ;
        Committee.MODIFY(TRUE);
    end;

    procedure ReopenFileMovement(FileMovementHeader: Record "File Movement Header")
    begin
        WITH FileMovementHeader DO BEGIN
          IF Status = Status::Open THEN
            EXIT;
         Status := Status::Open;
          MODIFY(TRUE);
        END;
    end;

    procedure ReleaseFileMovement(FileMovementHeader: Record "File Movement Header")
    var
        ApprovalEntry: Record "Approval Entry";
        ApprovalMgtNotification: Codeunit "Email Notifications";
    begin
        IF FileMovementHeader.Status = FileMovementHeader.Status::Approved THEN
          EXIT;
        FileMovementHeader.Status := FileMovementHeader.Status::Approved ;
        FileMovementHeader.MODIFY(TRUE);
    end;

    procedure ReopenReceipt(ReceiptsHeader1: Record "Receipts Header1")
    begin
        WITH ReceiptsHeader1 DO BEGIN
          IF Status = Status::Open THEN
            EXIT;
          Status := Status::Open;
          MODIFY(TRUE);
        END;
    end;

    procedure ReleaseReceipt(ReceiptsHeader1: Record "Receipts Header1")
    var
        ApprovalEntry: Record "Approval Entry";
        ApprovalMgtNotification: Codeunit "Email Notifications";
    begin
        IF ReceiptsHeader1.Status = ReceiptsHeader1.Status::Released THEN
          EXIT;

        ReceiptsHeader1.Status := ReceiptsHeader1.Status::Released;
        ReceiptsHeader1.MODIFY(TRUE);
    end;

    procedure ReopenIFP(IFP: Record "Request For Information")
    begin
        WITH IFP DO BEGIN
          IF Status = Status::Open THEN
            EXIT;
          Status := Status::Open;
          MODIFY(TRUE);
        END;
    end;

    procedure ReleaseIFP(IFP: Record "Request For Information")
    var
        ApprovalEntry: Record "Approval Entry";
        ApprovalMgtNotification: Codeunit "Email Notifications";
    begin
        IF IFP.Status = IFP.Status::Released THEN
          EXIT;

        IFP.Status := IFP.Status::Released;
        IFP.MODIFY(TRUE);
    end;

    procedure ReopenVendDebarment(VendDebarment: Record "Vendor Debarment Voucher")
    begin
        WITH VendDebarment DO BEGIN
          IF  "Approval Status"= "Approval Status"::Open THEN
            EXIT;
          "Approval Status" := "Approval Status"::Open;
          MODIFY(TRUE);
        END;
    end;

    procedure ReleaseVendDebarment(VendDebarment: Record "Vendor Debarment Voucher")
    var
        ApprovalEntry: Record "Approval Entry";
        ApprovalMgtNotification: Codeunit "Email Notifications";
    begin
        IF VendDebarment."Approval Status" = VendDebarment."Approval Status"::Released THEN
          EXIT;

        VendDebarment."Approval Status" := VendDebarment."Approval Status"::Released;
        VendDebarment.MODIFY(TRUE);
    end;

    procedure ReopenProcPlan(ProcPlan: Record "Procurement Plan")
    begin
        WITH ProcPlan DO BEGIN
          IF  "Approval Status"= "Approval Status"::Open THEN
            EXIT;
          "Approval Status" := "Approval Status"::Open;
          MODIFY(TRUE);
        END;
    end;

    procedure ReleaseProcPlan(ProcPlan: Record "Procurement Plan")
    var
        ApprovalEntry: Record "Approval Entry";
        ApprovalMgtNotification: Codeunit "Email Notifications";
    begin
        IF ProcPlan."Approval Status" = ProcPlan."Approval Status"::Released THEN
          EXIT;

        ProcPlan."Approval Status" := ProcPlan."Approval Status"::Released;
        ProcPlan.MODIFY(TRUE);
    end;

    procedure ReopenITT(ITT: Record "Standard Purchase Code")
    begin
        WITH ITT DO BEGIN
          IF Status = Status::Open THEN
            EXIT;
          Status := Status::Open;
          "Document Status":="Document Status"::Draft;
          MODIFY(TRUE);
        END;
    end;

    procedure ReleaseITT(ITT: Record "Standard Purchase Code")
    var
        ApprovalEntry: Record "Approval Entry";
        ApprovalMgtNotification: Codeunit "Email Notifications";
    begin
        IF ITT.Status = ITT.Status::Released THEN
          EXIT;

        ITT.Status := ITT.Status::Released;
        ITT.MODIFY(TRUE);
    end;

    local procedure "*******Bank Rec*******************"()
    begin
    end;

    procedure ReopenBankRecReq(BankAccReconciliation: Record "Bank Acc. Reconciliation")
    begin
        /*WITH BankAccReconciliation DO BEGIN
          IF  "Approval Status"= "Approval Status"::Open THEN
            EXIT;
          "Approval Status":="Approval Status"::Open;
          MODIFY(TRUE);
        END;*/
    end;

    procedure ReleaseBankRecReq(BankAccReconciliation: Record "Bank Acc. Reconciliation")
    var
        ApprovalEntry: Record "Approval Entry";
        ApprovalMgtNotification: Codeunit "Email Notifications";
    begin
        /*dIF BankAccReconciliation."Approval Status" = BankAccReconciliation."Approval Status"::Released THEN
          EXIT;
        BankAccReconciliation."Approval Status":=BankAccReconciliation."Approval Status"::Released;
        BankAccReconciliation.MODIFY(TRUE);*/
    end;

    procedure ReopenTenderCommitte(TenderCommitte: Record "IFS Tender Committee")
    begin
        WITH TenderCommitte DO BEGIN
          IF  "Approval Status"= "Approval Status"::Open THEN
            EXIT;
          "Approval Status" := "Approval Status"::Open;
          MODIFY(TRUE);
        END;
    end;

    procedure ReleaseTenderCommitte(TenderCommitte: Record "IFS Tender Committee")
    var
        ApprovalEntry: Record "Approval Entry";
        ApprovalMgtNotification: Codeunit "Email Notifications";
    begin
        IF TenderCommitte."Approval Status" = TenderCommitte."Approval Status"::Released THEN
          EXIT;

        TenderCommitte."Approval Status" := TenderCommitte."Approval Status"::Released;
        TenderCommitte.MODIFY(TRUE);
    end;

    procedure ReopenTenderAddendum(TenderAddendum: Record "Tender Addendum Notice")
    begin
        WITH TenderAddendum DO BEGIN
          IF  Status= Status::Open THEN
            EXIT;
          Status := Status::Open;
          MODIFY(TRUE);
        END;
    end;

    procedure ReleaseTenderAddendum(TenderAddendum: Record "Tender Addendum Notice")
    var
        ApprovalEntry: Record "Approval Entry";
        ApprovalMgtNotification: Codeunit "Email Notifications";
    begin
        IF TenderAddendum.Status = TenderAddendum.Status::Released THEN
          EXIT;

        TenderAddendum.Status := TenderAddendum.Status::Released;
        TenderAddendum.MODIFY(TRUE);
    end;

    local procedure "*******Tender Committe**********"()
    begin
    end;

    procedure ReopenBidEvaluation(BidEvaluation: Record "Bid Evaluation Register")
    begin
        WITH BidEvaluation DO BEGIN
          IF  "Approval Status"= "Approval Status"::Open THEN
            EXIT;
          "Approval Status" := "Approval Status"::Open;
          MODIFY(TRUE);
        END;
    end;

    procedure ReleaseBidEvaluation(BidEvaluation: Record "Bid Evaluation Register")
    var
        ApprovalEntry: Record "Approval Entry";
        ApprovalMgtNotification: Codeunit "Email Notifications";
    begin
        IF BidEvaluation."Approval Status" = BidEvaluation."Approval Status"::Released THEN
          EXIT;

        BidEvaluation."Approval Status" := BidEvaluation."Approval Status"::Released;
        BidEvaluation.MODIFY(TRUE);
    end;

    procedure ReopenBidOpening(BidOpening: Record "Bid Opening Register")
    begin
        WITH BidOpening DO BEGIN
          IF  "Approval Status"= "Approval Status"::Open THEN
            EXIT;
          "Approval Status" := "Approval Status"::Open;
          MODIFY(TRUE);
        END;
    end;

    procedure ReleaseBidOpening(BidOpening: Record "Bid Opening Register")
    var
        ApprovalEntry: Record "Approval Entry";
        ApprovalMgtNotification: Codeunit "Email Notifications";
    begin
        IF BidOpening."Approval Status" = BidOpening."Approval Status"::Released THEN
          EXIT;

        BidOpening."Approval Status" := BidOpening."Approval Status"::Released;
        BidOpening.MODIFY(TRUE);
    end;

    procedure ReopenBidTabulation(BidTabulation: Record "Bid Tabulation Header")
    begin
        WITH BidTabulation DO BEGIN
          IF  "Approval Status"= "Approval Status"::Open THEN
            EXIT;
          "Approval Status" := "Approval Status"::Open;
          MODIFY(TRUE);
        END;
    end;

    procedure ReleaseBidTabulation(BidTabulation: Record "Bid Tabulation Header")
    var
        ApprovalEntry: Record "Approval Entry";
        ApprovalMgtNotification: Codeunit "Email Notifications";
    begin
        IF BidTabulation."Approval Status" = BidTabulation."Approval Status"::Released THEN
          EXIT;

        BidTabulation."Approval Status" := BidTabulation."Approval Status"::Released;
        BidTabulation.MODIFY(TRUE);
    end;
}

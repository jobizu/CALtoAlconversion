codeunit 69017 "Leave Jnl.-Post Line"
{
    TableNo = "HR Journal Line";
    Permissions = tabledata "HR Leave Ledger Entries" = rimd, tabledata "HR Leave Register" = rimd;

    trigger OnRun()
    begin
        GLSetup.GET;
        RunWithCheck(Rec);
    end;

    var
        GLSetup: Record "General Ledger Setup";
        FA: Record Employee;
        Insurance: Record "HR Leave Application";
        InsuranceJnlLine: Record "HR Journal Line";
        InsCoverageLedgEntry: Record "HR Leave Ledger Entries";
        InsCoverageLedgEntry2: Record "HR Leave Ledger Entries";
        InsuranceReg: Record "HR Leave Register";
        InsuranceJnlCheckLine: Codeunit "Leave Jnl.-Check Line";
        MakeInsCoverageLedgEntry: Codeunit "HR Make Leave Ledg. Entry";
        NextEntryNo: Integer;

    procedure RunWithCheck(var InsuranceJnlLine2: Record "HR Journal Line")
    begin
        InsuranceJnlLine.COPY(InsuranceJnlLine2);
        Code(TRUE);
        InsuranceJnlLine2 := InsuranceJnlLine;
    end;

    procedure RunWithOutCheck(var InsuranceJnlLine2: Record "HR Journal Line")
    begin
        InsuranceJnlLine.COPY(InsuranceJnlLine2);
        Code(FALSE);
        InsuranceJnlLine2 := InsuranceJnlLine;
    end;

    local procedure Code(CheckLine: Boolean)
    begin
        WITH InsuranceJnlLine DO BEGIN
          IF "Document No." = '' THEN
            EXIT;
          IF CheckLine THEN
            //InsuranceJnlCheckLine.RunCheck(InsuranceJnlLine);
          //Insurance.GET("Document No.");
          //Insurance.TESTFIELD(Blocked,FALSE);
          FA.GET("Staff No.");
          //FA.TESTFIELD("Budgeted Asset",FALSE);
          //FA.TESTFIELD(Blocked,FALSE);
          //FA.TESTFIELD(Inactive,FALSE);
          MakeInsCoverageLedgEntry.CopyFromJnlLine(InsCoverageLedgEntry,InsuranceJnlLine);
          //MakeInsCoverageLedgEntry.CopyFromInsuranceCard(InsCoverageLedgEntry,Insurance);
        END;
        IF NextEntryNo = 0 THEN BEGIN
          InsCoverageLedgEntry.LOCKTABLE;
          IF InsCoverageLedgEntry2.FINDLAST THEN
            NextEntryNo := InsCoverageLedgEntry2."Entry No.";
          InsuranceReg.LOCKTABLE;
          IF InsuranceReg.FINDLAST THEN
            InsuranceReg."No." := InsuranceReg."No." + 1
          ELSE
            InsuranceReg."No." := 1;
          InsuranceReg.INIT;
          InsuranceReg."From Entry No." := NextEntryNo + 1;
          InsuranceReg."Creation Date" := TODAY;
          InsuranceReg."Source Code" := InsuranceJnlLine."Source Code";
          InsuranceReg."Journal Batch Name" := InsuranceJnlLine."Journal Batch Name";
          InsuranceReg."User ID" := USERID;
        END;
        NextEntryNo := NextEntryNo + 1;
        InsCoverageLedgEntry."Entry No." := NextEntryNo;
        InsCoverageLedgEntry."Dimension Set ID" := InsuranceJnlLine."Dimension Set ID";
        InsCoverageLedgEntry."Current Period":=TRUE;
        InsCoverageLedgEntry.INSERT;
        IF InsuranceReg."To Entry No." = 0 THEN BEGIN
          InsuranceReg."To Entry No." := NextEntryNo;
          InsuranceReg.INSERT;
        END ELSE BEGIN
          InsuranceReg."To Entry No." := NextEntryNo;
          InsuranceReg.MODIFY;
        END;
    end;
}

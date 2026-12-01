codeunit 69018 "Leave Jnl.-Check Line"
{
    TableNo = "HR Journal Line";

    trigger OnRun()
    begin
        GLSetup.GET;
        RunCheck(Rec);
    end;

    var
        Text000: Label 'The combination of dimensions used in %1 %2, %3, %4 is blocked. %5';
        Text001: Label 'A dimension used in %1 %2, %3, %4 has caused an error. %5';
        GLSetup: Record "General Ledger Setup";
        FASetup: Record "Human Resources Setup";
        DimMgt: Codeunit DimensionManagement;
        CallNo: Integer;
        LeaveEntries: Record "HR Leave Ledger Entries";

    procedure RunCheck(var InsuranceJnlLine: Record "HR Journal Line")
    var
        TableID: array[10] of Integer;
        No: array[10] of Code[20];
    begin
        WITH InsuranceJnlLine DO BEGIN

           IF "Leave Entry Type"="Leave Entry Type"::Negative THEN BEGIN
          TESTFIELD("Leave Application No.");
             END;

          IF "Document No." = '' THEN
            EXIT;

          TESTFIELD("Document No.");
          TESTFIELD("Posting Date");
          TESTFIELD("Staff No.");


          CallNo := 1;

          IF NOT DimMgt.CheckDimIDComb("Dimension Set ID") THEN
            ERROR(
              Text000,
              TABLECAPTION,"Journal Template Name","Journal Batch Name","Line No.",
              DimMgt.GetDimCombErr);

          TableID[1] := DATABASE::"HR Journal Line";
          No[1] := "Leave Application No.";
          IF NOT DimMgt.CheckDimValuePosting(TableID,No,"Dimension Set ID") THEN
            IF "Line No." <> 0 THEN
              ERROR(
                Text001,
                TABLECAPTION,"Journal Template Name","Journal Batch Name","Line No.",
                DimMgt.GetDimValuePostingErr)
            ELSE
              ERROR(DimMgt.GetDimValuePostingErr);
        END;
    end;
}

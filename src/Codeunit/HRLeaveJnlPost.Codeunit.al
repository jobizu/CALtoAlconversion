codeunit 69010 "HR Leave Jnl.-Post"
{
    TableNo = "HR Journal Line";

    trigger OnRun()
    begin
        InsuranceJnlLine.COPY(Rec);
        Code;
        Rec.COPY(InsuranceJnlLine);
    end;

    var
        Text000: Label 'Do you want to post the journal lines?';
        Text001: Label 'There is nothing to post.';
        Text002: Label 'The journal lines were successfully posted.';
        Text003: Label 'The journal lines were successfully posted. You are now in the %1 journal.';
        InsuranceJnlTempl: Record "HR Leave Journal Template";
        InsuranceJnlLine: Record "HR Journal Line";
        InsuranceJnlPostBatch: Codeunit "Leave Jnl.-Post Batch";
        TempJnlBatchName: Code[10];

    local procedure Code()
    begin
        WITH InsuranceJnlLine DO BEGIN
          InsuranceJnlTempl.GET("Journal Template Name");
          InsuranceJnlTempl.TESTFIELD("Force Posting Report",FALSE);

          //IF NOT CONFIRM(Text000,FALSE) THEN
            //EXIT;

          TempJnlBatchName := "Journal Batch Name";


          InsuranceJnlPostBatch.RUN(InsuranceJnlLine);

          IF "Line No." = 0 THEN
            MESSAGE(Text001)
          ELSE
            IF TempJnlBatchName = "Journal Batch Name" THEN
              MESSAGE(Text002)
            ELSE
              MESSAGE(
                Text003,
                "Journal Batch Name");

          IF NOT FIND('=><') OR (TempJnlBatchName <> "Journal Batch Name") THEN BEGIN
            RESET;
            FILTERGROUP := 2;
            SETRANGE("Journal Template Name","Journal Template Name");
            SETRANGE("Journal Batch Name","Journal Batch Name");
            FILTERGROUP := 0;
            "Line No." := 1;
          END;
        END;
    end;
}

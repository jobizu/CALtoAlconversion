codeunit 69012 "HR Leave Jnl.-Post Batch"
{
    TableNo = "HR Journal Line";

    trigger OnRun()
    begin
        InsuranceJnlLine.COPY(Rec);
        Code;
        Rec := InsuranceJnlLine;
    end;

    var
        Text000: Label 'cannot exceed %1 characters';
        Text001: Label 'Journal Batch Name    #1##########\\';
        Text002: Label 'Checking lines        #2######\';
        Text003: Label 'Posting lines         #3###### @4@@@@@@@@@@@@@';
        Text004: Label 'A maximum of %1 posting number series can be used in each journal.';
        InsuranceJnlLine: Record "HR Journal Line";
        InsuranceJnlTempl: Record "HR Leave Journal Template";
        InsuranceJnlBatch: Record "HR Leave Journal Batch";
        InsuranceReg: Record "HR Leave Register";
        InsCoverageLedgEntry: Record "HR Leave Ledger Entries";
        InsuranceJnlLine2: Record "HR Journal Line";
        InsuranceJnlLine3: Record "HR Journal Line";
        NoSeries: Record "No. Series" temporary;
        FAJnlSetup: Record "Human Resources Setup";
        InsuranceJnlPostLine: Codeunit "Missing Codeunit 69014";
        InsuranceJnlCheckLine: Codeunit "Missing Codeunit 69013";
        NoSeriesMgt: Codeunit "No. Series - Batch";
        NoSeriesMgt2: array[10] of Codeunit "No. Series - Batch";
        DimMgt: Codeunit DimensionManagement;
        Window: Dialog;
        LineCount: Integer;
        StartLineNo: Integer;
        NoOfRecords: Integer;
        InsuranceRegNo: Integer;
        LastDocNo: Code[20];
        LastDocNo2: Code[20];
        LastPostedDocNo: Code[20];
        NoOfPostingNoSeries: Integer;
        PostingNoSeriesNo: Integer;

    procedure Code()
    var
        UpdateAnalysisView: Codeunit "Update Analysis View";
    begin
        WITH InsuranceJnlLine DO BEGIN
          SETRANGE("Journal Template Name","Journal Template Name");
          SETRANGE("Journal Batch Name","Journal Batch Name");
          IF RECORDLEVELLOCKING THEN
            LOCKTABLE;

          InsuranceJnlTempl.GET("Journal Template Name");
          InsuranceJnlBatch.GET("Journal Template Name","Journal Batch Name");
          IF STRLEN(INCSTR(InsuranceJnlBatch.Name)) > MAXSTRLEN(InsuranceJnlBatch.Name) THEN
            InsuranceJnlBatch.FIELDERROR(
              Name,
              STRSUBSTNO(
                Text000,
                MAXSTRLEN(InsuranceJnlBatch.Name)));

          IF NOT FIND('=><') THEN BEGIN
            COMMIT;
            "Line No." := 0;
            EXIT;
          END;

          Window.OPEN(
            Text001 +
            Text002 +
            Text003);
          Window.UPDATE(1,"Journal Batch Name");

          // Check lines
          LineCount := 0;
          StartLineNo := "Line No.";
          REPEAT
            LineCount := LineCount + 1;
            Window.UPDATE(2,LineCount);

            /*JnlLineDim.SETRANGE("Table ID",DATABASE::"HR Journal Line");
            JnlLineDim.SETRANGE("Journal Template Name","Journal Template Name");
            JnlLineDim.SETRANGE("Journal Batch Name","Journal Batch Name");
            JnlLineDim.SETRANGE("Journal Line No.","Line No.");
            JnlLineDim.SETRANGE("Allocation Line No.",0);
            TempJnlLineDim.DELETEALL;
            DimMgt.CopyJnlLineDimToJnlLineDim(JnlLineDim,TempJnlLineDim);
            InsuranceJnlCheckLine.RunCheck(InsuranceJnlLine,TempJnlLineDim);*/

            IF NEXT = 0 THEN
              FIND('-');
          UNTIL "Line No." = StartLineNo;
          NoOfRecords := LineCount;

          //LedgEntryDim.LOCKTABLE;
          InsCoverageLedgEntry.LOCKTABLE;
          IF RECORDLEVELLOCKING THEN
            IF InsCoverageLedgEntry.FIND('+') THEN;
          InsuranceReg.LOCKTABLE;
          IF InsuranceReg.FIND('+') THEN
            InsuranceRegNo := InsuranceReg."No." + 1
          ELSE
            InsuranceRegNo := 1;

          // Post lines
          LineCount := 0;
          LastDocNo := '';
          LastDocNo2 := '';
          LastPostedDocNo := '';
          FIND('-');
          REPEAT
            LineCount := LineCount + 1;
            Window.UPDATE(3,LineCount);
            Window.UPDATE(4,ROUND(LineCount / NoOfRecords * 10000,1));
            IF NOT ("Leave Period" = '') AND
               (InsuranceJnlBatch."No. Series" <> '') AND
               ("Document No." <> LastDocNo2)
            THEN
              //TESTFIELD("Document No.",NoSeriesMgt.GetNextNo(InsuranceJnlBatch."No. Series","Posting Date",FALSE));

        //    LastDocNo2 := "Document No.";
             LastDocNo2:=NoSeriesMgt.GetNextNo(InsuranceJnlBatch."No. Series", "Posting Date");
            IF "Posting No. Series" = '' THEN
              "Posting No. Series" := InsuranceJnlBatch."No. Series"
            ELSE
              IF NOT ("Leave Period" = '') THEN
                IF "Document No." = LastDocNo THEN
                  "Document No." := LastPostedDocNo
                ELSE BEGIN
                  IF NOT NoSeries.GET("Posting No. Series") THEN BEGIN
                    NoOfPostingNoSeries := NoOfPostingNoSeries + 1;
                    IF NoOfPostingNoSeries > ARRAYLEN(NoSeriesMgt2) THEN
                      ERROR(
                        Text004,
                        ARRAYLEN(NoSeriesMgt2));
                    NoSeries.Code := "Posting No. Series";
                    NoSeries.Description := FORMAT(NoOfPostingNoSeries);
                    NoSeries.INSERT;
                  END;
                  LastDocNo := "Document No.";
                  EVALUATE(PostingNoSeriesNo,NoSeries.Description);
                  "Document No." := NoSeriesMgt2[PostingNoSeriesNo].GetNextNo("Posting No. Series", "Posting Date");
                  LastPostedDocNo := "Document No.";
                END;

            /*JnlLineDim.SETRANGE("Table ID",DATABASE::"HR Journal Line");
            JnlLineDim.SETRANGE("Journal Template Name","Journal Template Name");
            JnlLineDim.SETRANGE("Journal Batch Name","Journal Batch Name");
            JnlLineDim.SETRANGE("Journal Line No.","Line No.");
            JnlLineDim.SETRANGE("Allocation Line No.",0);
            TempJnlLineDim.DELETEALL;
            DimMgt.CopyJnlLineDimToJnlLineDim(JnlLineDim,TempJnlLineDim);
            InsuranceJnlPostLine.RunWithOutCheck(InsuranceJnlLine,TempJnlLineDim);*/
           UNTIL NEXT = 0;

          IF InsuranceReg.FIND('+') THEN;
          IF InsuranceReg."No." <> InsuranceRegNo THEN
            InsuranceRegNo := 0;

          INIT;
          "Line No." := InsuranceRegNo;

          // Update/delete lines
          IF InsuranceRegNo <> 0 THEN BEGIN
            IF NOT RECORDLEVELLOCKING THEN BEGIN
              //JnlLineDim.LOCKTABLE(TRUE,TRUE);
              LOCKTABLE(TRUE,TRUE);
            END;
            InsuranceJnlLine2.COPYFILTERS(InsuranceJnlLine);
            InsuranceJnlLine2.SETFILTER("Leave Period",'<>%1','');
            IF InsuranceJnlLine2.FIND('+') THEN; // Remember the last line

            /*JnlLineDim.SETRANGE("Table ID",DATABASE::"HR Journal Line");
            JnlLineDim.COPYFILTER("Journal Template Name","Journal Template Name");
            JnlLineDim.COPYFILTER("Journal Batch Name","Journal Batch Name");
            JnlLineDim.SETRANGE("Allocation Line No.",0);*/

            InsuranceJnlLine3.COPY(InsuranceJnlLine);
            IF InsuranceJnlLine3.FIND('-') THEN
              REPEAT
                //JnlLineDim.SETRANGE("Journal Line No.",InsuranceJnlLine3."Line No.");
                //JnlLineDim.DELETEALL;
                InsuranceJnlLine3.DELETE;
              UNTIL InsuranceJnlLine3.NEXT = 0;
            InsuranceJnlLine3.RESET;
            InsuranceJnlLine3.SETRANGE("Journal Template Name","Journal Template Name");
            InsuranceJnlLine3.SETRANGE("Journal Batch Name","Journal Batch Name");
            IF NOT InsuranceJnlLine3.FIND('+') THEN
              IF INCSTR("Journal Batch Name") <> '' THEN BEGIN
                InsuranceJnlBatch.GET("Journal Template Name","Journal Batch Name");
                InsuranceJnlBatch.DELETE;
                //FAJnlSetup.IncInsuranceJnlBatchName(InsuranceJnlBatch);
                InsuranceJnlBatch.Name := INCSTR("Journal Batch Name");
                IF InsuranceJnlBatch.INSERT THEN;
                "Journal Batch Name" := InsuranceJnlBatch.Name;
              END;

            InsuranceJnlLine3.SETRANGE("Journal Batch Name","Journal Batch Name");
            IF (InsuranceJnlBatch."No. Series" = '') AND NOT InsuranceJnlLine3.FIND('+') THEN BEGIN
              InsuranceJnlLine3.INIT;
              InsuranceJnlLine3."Journal Template Name" := "Journal Template Name";
              InsuranceJnlLine3."Journal Batch Name" := "Journal Batch Name";
              InsuranceJnlLine3."Line No." := 10000;
              InsuranceJnlLine3.INSERT;
              InsuranceJnlLine3.SetUpNewLine(InsuranceJnlLine2);
              InsuranceJnlLine3.MODIFY;
            END;
          END;
          IF InsuranceJnlBatch."No. Series" <> '' THEN
            NoSeriesMgt.SaveState();
          IF NoSeries.FIND('-') THEN
            REPEAT
              EVALUATE(PostingNoSeriesNo,NoSeries.Description);
              NoSeriesMgt2[PostingNoSeriesNo].SaveState();
            UNTIL NoSeries.NEXT = 0;

          COMMIT;
          CLEAR(InsuranceJnlCheckLine);
          CLEAR(InsuranceJnlPostLine);
        END;
        UpdateAnalysisView.UpdateAll(0,TRUE);
        COMMIT;
    end;
}

codeunit 69011 LeaveJnlManagement
{
    Permissions = tabledata "Insurance Journal Template" = imd, tabledata "Insurance Journal Batch" = imd;

    trigger OnRun()
    begin
    end;

    var
        Text000: Label 'Leave';
        Text001: Label 'Leave Journal';
        Text002: Label 'DEFAULT';
        Text003: Label 'Default Journal';
        OldInsuranceNo: Code[20];
        OldFANo: Code[20];
        OpenFromBatch: Boolean;

    procedure TemplateSelection(FormID: Integer; var InsuranceJnlLine: Record "HR Journal Line"; var JnlSelected: Boolean)
    var
        InsuranceJnlTempl: Record "HR Leave Journal Template";
    begin
        JnlSelected := TRUE;

        InsuranceJnlTempl.RESET;
        InsuranceJnlTempl.SETRANGE("Form ID",FormID);

        CASE InsuranceJnlTempl.COUNT OF

           0:

          BEGIN
              InsuranceJnlTempl.RESET;
              InsuranceJnlTempl.SETRANGE(InsuranceJnlTempl.Name,Text000);
              IF InsuranceJnlTempl.FIND('-') THEN
               InsuranceJnlTempl.DELETEALL;

              InsuranceJnlTempl.INIT;
              InsuranceJnlTempl.Name := Text000;
              InsuranceJnlTempl.Description := Text001;
              InsuranceJnlTempl.VALIDATE("Form ID");
              InsuranceJnlTempl.INSERT;
              COMMIT;
            END;

          1:
            InsuranceJnlTempl.FIND('-');
          ELSE
            JnlSelected := PAGE.RUNMODAL(0,InsuranceJnlTempl) = ACTION::LookupOK;
        END;
        IF JnlSelected THEN BEGIN
          InsuranceJnlLine.FILTERGROUP := 2;
          InsuranceJnlLine.SETRANGE("Journal Template Name",InsuranceJnlTempl.Name);
          InsuranceJnlLine.FILTERGROUP := 0;
          IF OpenFromBatch THEN BEGIN
            InsuranceJnlLine."Journal Template Name" := '';
            PAGE.RUN(InsuranceJnlTempl."Form ID",InsuranceJnlLine);
          END;
        END;
    end;

    procedure TemplateSelectionFromBatch(var InsuranceJnlBatch: Record "HR Leave Journal Batch")
    var
        InsuranceJnlLine: Record "HR Journal Line";
        InsuranceJnlTempl: Record "HR Leave Journal Template";
        JnlSelected: Boolean;
    begin
        OpenFromBatch := TRUE;
        InsuranceJnlTempl.GET(InsuranceJnlBatch."Journal Template Name");
        InsuranceJnlTempl.TESTFIELD("Form ID");
        InsuranceJnlBatch.TESTFIELD(Name);

        InsuranceJnlLine.FILTERGROUP := 2;
        InsuranceJnlLine.SETRANGE("Journal Template Name",InsuranceJnlTempl.Name);
        InsuranceJnlLine.FILTERGROUP := 0;

        InsuranceJnlLine."Journal Template Name" := '';
        InsuranceJnlLine."Journal Batch Name" := InsuranceJnlBatch.Name;
        PAGE.RUN(InsuranceJnlTempl."Form ID",InsuranceJnlLine);
    end;

    procedure OpenJournal(var CurrentJnlBatchName: Code[10]; var InsuranceJnlLine: Record "HR Journal Line")
    begin
        CheckTemplateName(InsuranceJnlLine.GETRANGEMAX("Journal Template Name"),CurrentJnlBatchName);
        InsuranceJnlLine.FILTERGROUP := 2;
        InsuranceJnlLine.SETRANGE("Journal Batch Name",CurrentJnlBatchName);
        InsuranceJnlLine.FILTERGROUP := 0;
    end;

    procedure OpenJnlBatch(var InsuranceJnlBatch: Record "HR Leave Journal Batch")
    var
        InsuranceJnlTemplate: Record "HR Leave Journal Template";
        InsuranceJnlLine: Record "HR Journal Line";
        JnlSelected: Boolean;
    begin
        IF InsuranceJnlBatch.GETFILTER("Journal Template Name") <> '' THEN
          EXIT;
        InsuranceJnlBatch.FILTERGROUP(2);
        IF InsuranceJnlBatch.GETFILTER("Journal Template Name") <> '' THEN BEGIN
          InsuranceJnlBatch.FILTERGROUP(0);
          EXIT;
        END;
        InsuranceJnlBatch.FILTERGROUP(0);

        IF NOT InsuranceJnlBatch.FIND('-') THEN BEGIN
          IF NOT InsuranceJnlTemplate.FIND('-') THEN
            TemplateSelection(0,InsuranceJnlLine,JnlSelected);
          IF InsuranceJnlTemplate.FIND('-') THEN
            CheckTemplateName(InsuranceJnlTemplate.Name,InsuranceJnlBatch.Name);
        END;
        InsuranceJnlBatch.FIND('-');
        JnlSelected := TRUE;
        IF InsuranceJnlBatch.GETFILTER("Journal Template Name") <> '' THEN
           InsuranceJnlTemplate.SETRANGE(Name,InsuranceJnlBatch.GETFILTER("Journal Template Name"));
        CASE InsuranceJnlTemplate.COUNT OF
          1:
            InsuranceJnlTemplate.FIND('-');
          ELSE
            JnlSelected := PAGE.RUNMODAL(0,InsuranceJnlTemplate) = ACTION::LookupOK;
        END;
        IF NOT JnlSelected THEN
          ERROR('');

        InsuranceJnlBatch.FILTERGROUP(2);
        InsuranceJnlBatch.SETRANGE("Journal Template Name",InsuranceJnlTemplate.Name);
        InsuranceJnlBatch.FILTERGROUP(0);
    end;

    procedure CheckName(CurrentJnlBatchName: Code[10]; var InsuranceJnlLine: Record "HR Journal Line")
    var
        InsuranceJnlBatch: Record "HR Leave Journal Batch";
    begin
        InsuranceJnlBatch.GET(InsuranceJnlLine.GETRANGEMAX("Journal Template Name"),CurrentJnlBatchName);
    end;

    procedure SetName(CurrentJnlBatchName: Code[10]; var InsuranceJnlLine: Record "HR Journal Line")
    begin
        InsuranceJnlLine.FILTERGROUP := 2;
        InsuranceJnlLine.SETRANGE("Journal Batch Name",CurrentJnlBatchName);
        InsuranceJnlLine.FILTERGROUP := 0;
        IF InsuranceJnlLine.FIND('-') THEN;
    end;

    procedure LookupName(var CurrentJnlBatchName: Code[10]; var InsuranceJnlLine: Record "HR Journal Line"): Boolean
    var
        InsuranceJnlBatch: Record "HR Leave Journal Batch";
    begin
        COMMIT;

        InsuranceJnlBatch."Journal Template Name" := InsuranceJnlLine.GETRANGEMAX("Journal Template Name");
        InsuranceJnlBatch.Name := InsuranceJnlLine.GETRANGEMAX("Journal Batch Name");
        InsuranceJnlBatch.FILTERGROUP(2);
        InsuranceJnlBatch.SETRANGE("Journal Template Name",InsuranceJnlBatch."Journal Template Name");
        InsuranceJnlBatch.FILTERGROUP(0);
        IF PAGE.RUNMODAL(0,InsuranceJnlBatch) = ACTION::LookupOK THEN BEGIN
          CurrentJnlBatchName := InsuranceJnlBatch.Name;
          SetName(CurrentJnlBatchName,InsuranceJnlLine);
        END;
    end;

    procedure CheckTemplateName(CurrentJnlTemplateName: Code[10]; var CurrentJnlBatchName: Code[10])
    var
        InsuranceJnlBatch: Record "HR Leave Journal Batch";
    begin
        IF NOT InsuranceJnlBatch.GET(CurrentJnlTemplateName,CurrentJnlBatchName) THEN BEGIN
          InsuranceJnlBatch.SETRANGE("Journal Template Name",CurrentJnlTemplateName);
          IF NOT InsuranceJnlBatch.FIND('-') THEN BEGIN
            InsuranceJnlBatch.INIT;
            InsuranceJnlBatch."Journal Template Name" := CurrentJnlTemplateName;
            InsuranceJnlBatch.SetupNewBatch;
            InsuranceJnlBatch.Name := Text002;
            InsuranceJnlBatch.Description := Text003;
            InsuranceJnlBatch.INSERT(TRUE);
            COMMIT;
          END;
          CurrentJnlBatchName := InsuranceJnlBatch.Name;
        END;
    end;

    procedure GetDescriptions(InsuranceJnlLine: Record "HR Journal Line"; var InsuranceDescription: Text[30]; var FADescription: Text[30])
    var
        Insurance: Record "HR Leave Application";
        FA: Record Employee;
    begin
        IF InsuranceJnlLine."Document No." <> OldInsuranceNo THEN BEGIN
          InsuranceDescription := '';
          IF InsuranceJnlLine."Document No." <> '' THEN
            IF Insurance.GET(InsuranceJnlLine."Document No.") THEN
              InsuranceDescription := Insurance.Description;
          OldInsuranceNo := InsuranceJnlLine."Document No.";
        END;
        IF InsuranceJnlLine."Staff No." <> OldFANo THEN BEGIN
          FADescription := '';
          IF InsuranceJnlLine."Staff No." <> '' THEN
            IF FA.GET(InsuranceJnlLine."Staff No.") THEN
              FADescription := FA."First Name";
          OldFANo := FA."No.";
        END;
    end;
}

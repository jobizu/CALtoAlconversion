table 69209 "HR Leave Journal Batch"
{
    DataCaptionFields = Name, Description;
    Caption = 'Leave Journal Batch';
    LookupPageId = "HR Leave Batches";
    DrillDownPageId = "HR Leave Batches";

    fields
    {
        field(1; "Journal Template Name"; Code[20])
        {
            TableRelation = "HR Leave Journal Template";
            Caption = 'Journal Template Name';
            NotBlank = true;
        }
        field(2; Name; Code[20])
        {
            Caption = 'Name';
            NotBlank = true;
        }
        field(3; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(4; "Reason Code"; Code[20])
        {
            TableRelation = "Reason Code";
            Caption = 'Reason Code';

            trigger OnValidate()
            begin
                IF "Reason Code" <> xRec."Reason Code" THEN BEGIN
                  InsuranceJnlLine.SETRANGE("Journal Template Name","Journal Template Name");
                  InsuranceJnlLine.SETRANGE("Journal Batch Name",Name);
                  InsuranceJnlLine.MODIFYALL("Reason Code","Reason Code");
                  MODIFY;
                END;
            end;
        }
        field(5; "No. Series"; Code[20])
        {
            TableRelation = "No. Series";
            Caption = 'No. Series';

            trigger OnValidate()
            begin
                IF ("No. Series" <> '') AND ("No. Series" = "Posting No. Series") THEN
                  VALIDATE("Posting No. Series",'');
            end;
        }
        field(6; "Posting No. Series"; Code[20])
        {
            TableRelation = "No. Series";
            Caption = 'Posting No. Series';

            trigger OnValidate()
            begin
                IF ("Posting No. Series" = "No. Series") AND ("Posting No. Series" <> '') THEN
                  FIELDERROR("Posting No. Series",STRSUBSTNO(Text000,"Posting No. Series"));
                InsuranceJnlLine.SETRANGE("Journal Template Name","Journal Template Name");
                InsuranceJnlLine.SETRANGE("Journal Batch Name",Name);
                InsuranceJnlLine.MODIFYALL("Posting No. Series","Posting No. Series");
                MODIFY;
            end;
        }
        field(18; Type; Option)
        {
            OptionCaption = 'Positive,Negative';
            OptionMembers = Positive,Negative;

            trigger OnValidate()
            begin
                /*
                //"Test Report ID" := REPORT::"General Journal - Test";
                //"Posting Report ID" := REPORT::"G/L Register";
                SourceCodeSetup.GET;
                CASE Type OF
                  Type::Positive:
                    BEGIN
                      "Source Code" := SourceCodeSetup."Leave Journal";
                      "Form ID" :=  PAGE::"HR Leave Journal Lines";
                    END;
                  Type::Negative:
                    BEGIN
                      "Source Code" := SourceCodeSetup."Leave Journal";
                      "Form ID" := PAGE::"HR Leave Journal Lines";
                    END;
                END;
                */
            end;
        }
        field(19; "Posting Description"; Text[50])
        {
        }
    }
    keys
    {
        key(Key1; "Journal Template Name", Name)
        {
            Clustered = true;
        }
    }

    var
        Text000: Label 'must not be %1';
        InsuranceJnlTempl: Record "HR Leave Journal Template";
        InsuranceJnlLine: Record "HR Journal Line";

    procedure SetupNewBatch()
    begin
        InsuranceJnlTempl.GET("Journal Template Name");
        "No. Series" := InsuranceJnlTempl."No. Series";
        "Posting No. Series" := InsuranceJnlTempl."Posting No. Series";
        "Reason Code" := InsuranceJnlTempl."Reason Code";
    end;

    trigger OnInsert()
    begin
        LOCKTABLE;
        InsuranceJnlTempl.GET("Journal Template Name");
    end;

    trigger OnDelete()
    begin
        InsuranceJnlLine.SETRANGE("Journal Template Name","Journal Template Name");
        InsuranceJnlLine.SETRANGE("Journal Batch Name",Name);
        InsuranceJnlLine.DELETEALL(TRUE);
    end;

    trigger OnRename()
    begin
        InsuranceJnlLine.SETRANGE("Journal Template Name",xRec."Journal Template Name");
        InsuranceJnlLine.SETRANGE("Journal Batch Name",xRec.Name);
        WHILE InsuranceJnlLine.FIND('-') DO
          InsuranceJnlLine.RENAME("Journal Template Name",Name,InsuranceJnlLine."Line No.");
    end;
}

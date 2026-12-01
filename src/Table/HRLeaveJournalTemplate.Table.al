table 69208 "HR Leave Journal Template"
{
    Caption = 'Leave Journal Template';
    LookupPageId = "HR Leave Jnl. Template List";
    DrillDownPageId = "HR Leave Jnl. Template List";

    fields
    {
        field(1; Name; Code[20])
        {
            Caption = 'Name';
            NotBlank = true;
        }
        field(2; Description; Text[80])
        {
            Caption = 'Description';
        }
        field(5; "Test Report ID"; Integer)
        {
            TableRelation = Object.ID where(Type = const("Report"));
            Caption = 'Test Report ID';
        }
        field(6; "Form ID"; Integer)
        {
            TableRelation = Object.ID where(Type = const("Page"));
            Caption = 'Form ID';
        }
        field(7; "Posting Report ID"; Integer)
        {
            TableRelation = Object.ID where(Type = const("Report"));
            Caption = 'Posting Report ID';
        }
        field(8; "Force Posting Report"; Boolean)
        {
            Caption = 'Force Posting Report';
        }
        field(10; "Source Code"; Code[20])
        {
            TableRelation = "Source Code";
            Caption = 'Source Code';

            trigger OnValidate()
            begin
                InsuranceJnlLine.SETRANGE("Journal Template Name",Name);
                InsuranceJnlLine.MODIFYALL("Source Code","Source Code");
                MODIFY;
            end;
        }
        field(11; "Reason Code"; Code[20])
        {
            TableRelation = "Reason Code";
            Caption = 'Reason Code';
        }
        field(13; "Test Report Name"; Text[80])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(AllObjWithCaption."Object Caption" where("Object Type" = const("Report"), "Object ID" = field("Test Report ID")));
            Caption = 'Test Report Name';
            Editable = false;
        }
        field(14; "Form Name"; Text[80])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(AllObjWithCaption."Object Caption" where("Object Type" = const("Page"), "Object ID" = field("Form ID")));
            Caption = 'Form Name';
            Editable = false;
        }
        field(15; "Posting Report Name"; Text[80])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(AllObjWithCaption."Object Caption" where("Object Type" = const("Report"), "Object ID" = field("Posting Report ID")));
            Caption = 'Posting Report Name';
            Editable = false;
        }
        field(16; "No. Series"; Code[10])
        {
            TableRelation = "No. Series";
            Caption = 'No. Series';

            trigger OnValidate()
            begin
                IF ("No. Series" <> '') AND ("No. Series" = "Posting No. Series") THEN
                  "Posting No. Series" := '';
            end;
        }
        field(17; "Posting No. Series"; Code[10])
        {
            TableRelation = "No. Series";
            Caption = 'Posting No. Series';

            trigger OnValidate()
            begin
                IF ("Posting No. Series" = "No. Series") AND ("Posting No. Series" <> '') THEN
                  FIELDERROR("Posting No. Series",STRSUBSTNO(Text000,"Posting No. Series"));
            end;
        }
    }
    keys
    {
        key(Key1; Name)
        {
            Clustered = true;
        }
    }

    var
        Text000: Label 'must not be %1';
        InsuranceJnlLine: Record "HR Journal Line";
        InsuranceJnlBatch: Record "HR Leave Journal Batch";
        SourceCodeSetup: Record "Source Code Setup";

    trigger OnInsert()
    begin
        VALIDATE("Form ID");
    end;

    trigger OnDelete()
    begin
        InsuranceJnlLine.SETRANGE("Journal Template Name",Name);
        InsuranceJnlLine.DELETEALL(TRUE);
        InsuranceJnlBatch.SETRANGE("Journal Template Name",Name);
        InsuranceJnlBatch.DELETEALL;
    end;
}

table 69106 "Job Requirementx"
{
    // BC29: Page 'Missing Page 52273' is missing
    // LookupPageId = "Missing Page 52273";
    // BC29: Page 'Missing Page 52273' is missing
    // DrillDownPageId = "Missing Page 52273";

    fields
    {
        field(1; "Job Id"; Code[20])
        {
            TableRelation = "Company Jobs"."Job ID";
            NotBlank = true;
        }
        field(2; "Qualification Type"; Option)
        {
            OptionMembers = " ",Academic,Professional,Technical,Experience,"Personal Attributes";
            NotBlank = false;
        }
        field(3; "Qualification Code"; Code[10])
        {
            // BC29: Reference 'Field50001'
            // TableRelation = Qualification.Code where(Field50001 = field("Qualification Type"));
            NotBlank = true;
            Editable = true;

            trigger OnValidate()
            begin
                QualificationSetUp.RESET;
                QualificationSetUp.SETRANGE(QualificationSetUp.Code,"Qualification Code");
                IF QualificationSetUp.FIND('-') THEN
                Qualification:=QualificationSetUp.Description;
            end;
        }
        field(4; Qualification; Text[200])
        {
            NotBlank = false;
        }
        field(5; "Job Requirements"; Text[250])
        {
            NotBlank = true;
        }
        field(6; Priority; Option)
        {
            OptionMembers = " ",High,Medium,Low;
        }
        field(7; "Job Specification"; Option)
        {
            OptionMembers = " ",Academic,Professional,Technical,Experience;
        }
        field(8; "Score ID"; Decimal)
        {
        }
        field(9; "Need code"; Code[10])
        {
            // BC29: Table 'Missing Table 0' is missing
            // TableRelation = "Missing Table 0";
            DataClassification = ToBeClassified;
        }
        field(10; "Stage Code"; Code[10])
        {
            TableRelation = "HR Models".Code where(Type = const(Scores));
            DataClassification = ToBeClassified;
        }
        field(11; Mandatory; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Desired Score"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Total (Stage)Desired Score"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(14; "Qualification Description"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Job Id", "Qualification Type", "Qualification Code")
        {
            SumIndexFields = "Score ID";
            Clustered = true;
        }
    }

    var
        QualificationSetUp: Record Qualification;
}

table 69122 "Succession Gaps"
{
    LookupPageId = "Training Needs-Approved";
    DrillDownPageId = "Training Needs-Approved";

    fields
    {
        field(1; "Employee No"; Code[20])
        {
            NotBlank = true;
        }
        field(2; "Job Id"; Code[20])
        {
            TableRelation = "Company Jobs"."Job ID";
            NotBlank = true;
        }
        field(3; "Qualification Type"; Option)
        {
            OptionMembers = " ",Academic,Professional,Technical,Experience,"Personal Attributes";
            NotBlank = false;
        }
        field(4; "Qualification Code"; Code[10])
        {
            // BC29: Reference 'Field50000'
            // TableRelation = Qualification.Code where(Field50000 = field("Qualification Type"));
            NotBlank = true;
            Editable = true;

            trigger OnValidate()
            begin
                QualificationSetUp.RESET;
                QualificationSetUp.SETRANGE(QualificationSetUp.Code,Qualification);
                IF QualificationSetUp.FIND('-') THEN
                "Qualification Code":=QualificationSetUp.Description;
            end;
        }
        field(5; Qualification; Text[200])
        {
            NotBlank = false;
        }
        field(6; "Job Requirements"; Text[250])
        {
            NotBlank = true;
        }
        field(7; Priority; Option)
        {
            OptionMembers = " ",High,Medium,Low;
        }
        field(8; "Job Specification"; Option)
        {
            OptionMembers = " ",Academic,Professional,Technical,Experience;
        }
        field(9; "Score ID"; Decimal)
        {
            TableRelation = Qualification."Qualified Employees";
        }
    }
    keys
    {
        key(Key1; "Employee No", "Job Id", "Qualification Code")
        {
            Clustered = true;
        }
    }

    var
        QualificationSetUp: Record Qualification;
}

table 56207 "Values Appraisal"
{

    fields
    {
        field(1; "Appraisal No"; Code[20])
        {
            Editable = false;
        }
        field(2; "Line No."; Integer)
        {
            AutoIncrement = true;
            Editable = false;
        }
        field(4; "Demonstrated application"; Text[250])
        {
        }
        field(6; Description; Text[250])
        {
        }
        field(7; Code; Code[20])
        {
            TableRelation = "Comptency/Skill".No where(Managerial = filter(false));

            trigger OnValidate()
            begin
                Competency.RESET;
                Competency.SETRANGE(No,Code);
                IF Competency.FINDSET THEN
                BEGIN
                  "Competency/Skills" := Competency.Name;
                  Description := Competency.Description;
                END;
            end;
        }
        field(8; "Competency/Skills"; Text[250])
        {
        }
        field(9; "Self Rating"; Decimal)
        {
        }
        field(10; "Supervisor Rating"; Decimal)
        {
        }
    }
    keys
    {
        key(Key1; "Appraisal No", "Line No.")
        {
            Clustered = true;
        }
    }

    var
        Competency: Record "Comptency/Skill";
}

table 56208 "Values Managerial competencies"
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
        field(4; "Appraisal positive comments"; Text[250])
        {
        }
        field(5; Rating; Decimal)
        {
        }
        field(6; "Appraisal negative comments"; Text[250])
        {
        }
        field(7; Competency; Text[250])
        {
        }
        field(8; Code; Code[20])
        {
            TableRelation = "Comptency/Skill".No where(Managerial = filter(true));

            trigger OnValidate()
            begin
                CompetencyRec.RESET;
                CompetencyRec.SETRANGE(No,Code);
                IF CompetencyRec.FINDSET THEN
                BEGIN
                  Competency := CompetencyRec.Name;
                END;
            end;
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
        CompetencyRec: Record "Comptency/Skill";
}

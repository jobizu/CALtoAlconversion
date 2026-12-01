table 56206 "Staff Training Appraisal"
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
        field(3; "Training & Development Need"; Text[250])
        {
        }
        field(4; "Duration of training"; Decimal)
        {
        }
        field(5; "Comments by Appraisee"; Text[250])
        {
        }
        field(6; "Comments by supervisor"; Text[250])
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
}

table 56211 "Departmental ObjectisAppraisal"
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
        field(3; Objectives; Text[250])
        {
        }
        field(4; Description; Text[250])
        {
        }
        field(5; Rating; Text[250])
        {
        }
        field(6; "Rating %"; Code[100])
        {
        }
        field(7; Rate; Boolean)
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

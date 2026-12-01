table 56210 "Departmental Objectives Lines"
{

    fields
    {
        field(1; Code; Code[20])
        {
        }
        field(2; "Line No"; Integer)
        {
            AutoIncrement = true;
        }
        field(3; Objective; Text[250])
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
    }
    keys
    {
        key(Key1; Code, "Line No")
        {
            Clustered = true;
        }
    }
}

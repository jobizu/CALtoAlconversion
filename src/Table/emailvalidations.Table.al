table 56901 emailvalidations
{

    fields
    {
        field(1; id; Integer)
        {
            AutoIncrement = true;
        }
        field(2; user; Code[100])
        {
        }
        field(3; "key"; Text[50])
        {
        }
        field(4; generatedAt; DateTime)
        {
        }
        field(5; used; Boolean)
        {
        }
        field(6; Email; Text[250])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; id)
        {
            Clustered = true;
        }
    }
}

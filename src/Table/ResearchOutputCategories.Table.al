table 65007 "Research Output Categories"
{

    fields
    {
        field(1; code; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[245])
        {
            DataClassification = ToBeClassified;
        }
        field(3; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; code)
        {
            Clustered = true;
        }
    }
}

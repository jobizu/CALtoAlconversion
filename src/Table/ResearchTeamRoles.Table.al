table 65018 "Research Team Roles"
{

    fields
    {
        field(1; "Role ID"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[200])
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
        key(Key1; "Role ID")
        {
            Clustered = true;
        }
    }
}

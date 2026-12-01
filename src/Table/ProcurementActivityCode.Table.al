table 70104 "Procurement Activity Code"
{

    fields
    {
        field(1; "Activity Code"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[50])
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
        key(Key1; "Activity Code")
        {
            Clustered = true;
        }
    }
}

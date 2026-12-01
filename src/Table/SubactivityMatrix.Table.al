table 59061 "Subactivity Matrix"
{

    fields
    {
        field(1; "Activity Code"; Code[100])
        {
            TableRelation = "Strategic Activities";
            DataClassification = ToBeClassified;
        }
        field(2; Subactivity; Text[250])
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

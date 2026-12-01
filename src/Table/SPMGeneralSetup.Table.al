table 80021 "SPM General Setup"
{

    fields
    {
        field(1; "Primary key"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Corp Strategic Plan Nos"; Code[50])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(3; "Work Plan Nos"; Code[30])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Primary key")
        {
            Clustered = true;
        }
    }
}

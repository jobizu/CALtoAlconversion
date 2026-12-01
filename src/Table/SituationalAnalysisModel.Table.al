table 80022 "Situational Analysis Model"
{

    fields
    {
        field(1; code; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[255])
        {
            DataClassification = ToBeClassified;
        }
        field(3; Default; Boolean)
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

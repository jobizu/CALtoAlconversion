table 80024 "Situational Analysis Matrix"
{

    fields
    {
        field(1; Code; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Strategy Plan ID"; Code[100])
        {
            TableRelation = "Corporate Strategic Plans";
            DataClassification = ToBeClassified;
        }
        field(3; "Situational Analysis Model"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(4; Description; Text[255])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
    }
}

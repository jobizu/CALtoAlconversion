table 80023 "Situational Analysis Aspects"
{

    fields
    {
        field(1; "Analysis Model ID"; Code[30])
        {
            TableRelation = "Situational Analysis Model";
            DataClassification = ToBeClassified;
        }
        field(2; Perspective; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(3; Description; Text[255])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Analysis Model ID", Perspective)
        {
            Clustered = true;
        }
    }
}

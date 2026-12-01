table 80009 "Strategy Framework Perspective"
{
    LookupPageId = "Strategy Framework Perspective";
    DrillDownPageId = "Strategy Framework Perspective";

    fields
    {
        field(1; Code; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Strategy Framework"; Code[100])
        {
            TableRelation = "Strategy Framework";
            DataClassification = ToBeClassified;
        }
        field(3; Perspective; Code[100])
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
        key(Key2; "Strategy Framework")
        {
        }
    }
}

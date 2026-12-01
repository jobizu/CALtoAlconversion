table 80008 "Strategy Framework"
{
    LookupPageId = "Strategy Framework";
    DrillDownPageId = "Strategy Framework";

    fields
    {
        field(1; Code; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[100])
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
        key(Key1; Code)
        {
            Clustered = true;
        }
    }
}

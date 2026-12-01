table 59056 "Strategic KPI"
{
    LookupPageId = "KPI List";
    DrillDownPageId = "KPI List";

    fields
    {
        field(1; No; Code[250])
        {
            DataClassification = ToBeClassified;
            Description = 'Number';
        }
        field(2; Name; Text[200])
        {
            DataClassification = ToBeClassified;
            Description = 'Name';
        }
        field(3; Description; Text[200])
        {
            DataClassification = ToBeClassified;
            Description = 'Description';
        }
        field(4; "Activities Code"; Code[100])
        {
            TableRelation = "Strategic Activities";
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; No, "Activities Code")
        {
            Clustered = true;
        }
    }
}

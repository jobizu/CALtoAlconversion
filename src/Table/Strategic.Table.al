table 59053 Strategic
{
    LookupPageId = "Strategic List";
    DrillDownPageId = "Strategic List";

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
        field(4; "Objective Code"; Code[30])
        {
            TableRelation = "Strategies Objective";
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; No, "Objective Code")
        {
            Clustered = true;
        }
    }
}

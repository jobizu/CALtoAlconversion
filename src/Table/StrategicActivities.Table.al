table 59055 "Strategic Activities"
{
    LookupPageId = "Activities list";
    DrillDownPageId = "Activities list";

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
        field(4; "Strategies Code"; Text[50])
        {
            TableRelation = Strategic;
            DataClassification = ToBeClassified;
            Description = 'Strategies Code';
        }
    }
    keys
    {
        key(Key1; No, "Strategies Code")
        {
            Clustered = true;
        }
    }
}

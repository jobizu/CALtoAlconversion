table 59054 "Strategies Objective"
{
    LookupPageId = "Strategic Obj List";
    DrillDownPageId = "Strategic Obj List";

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
        field(4; "Theme Code"; Code[100])
        {
            TableRelation = Themes;
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; No, "Theme Code")
        {
            Clustered = true;
        }
    }
}

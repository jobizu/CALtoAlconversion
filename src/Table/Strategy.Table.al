table 80014 Strategy
{
    LookupPageId = Strategies;
    DrillDownPageId = Strategies;

    fields
    {
        field(1; "Strategic Plan ID"; Code[50])
        {
            TableRelation = "Corporate Strategic Plans".Code;
            DataClassification = ToBeClassified;
        }
        field(2; "Theme ID"; Code[50])
        {
            TableRelation = "Strategic Theme"."Theme ID";
            DataClassification = ToBeClassified;
        }
        field(3; "Objective ID"; Code[50])
        {
            TableRelation = "Strategic Objective".Code;
            DataClassification = ToBeClassified;
        }
        field(4; Code; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(5; Description; Text[255])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "No. of Strategic Activities"; Integer)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Strategic Plan ID", "Theme ID", "Objective ID", Code)
        {
            Clustered = true;
        }
    }
}

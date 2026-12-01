table 80013 "Strategic Objective"
{
    LookupPageId = "Strategic Objectives";
    DrillDownPageId = "Strategic Objectives";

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
        field(3; Code; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(4; Description; Text[255])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "No. of Strategies"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "No. of Strategic Initiatives"; Integer)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Strategic Plan ID", "Theme ID", Code)
        {
            Clustered = true;
        }
    }
}

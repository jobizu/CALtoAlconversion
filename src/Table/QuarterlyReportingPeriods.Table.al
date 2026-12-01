table 80003 "Quarterly Reporting Periods"
{
    LookupPageId = "Quarterly Reporting Periods";
    DrillDownPageId = "Quarterly Reporting Periods";

    fields
    {
        field(1; Code; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Year Code"; Code[100])
        {
            TableRelation = "Annual Reporting Codes";
            DataClassification = ToBeClassified;
        }
        field(3; Description; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Reporting Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Reporting End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Current Year?"; Boolean)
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

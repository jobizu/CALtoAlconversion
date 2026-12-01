table 65026 "Grant Budget Summary"
{
    LookupPageId = "Grant Budget Summary List";
    DrillDownPageId = "Grant Budget Summary List";

    fields
    {
        field(1; "Entry No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(2; "Grant Application ID"; Code[20])
        {
            TableRelation = "Grant Funding Application";
            DataClassification = ToBeClassified;
        }
        field(3; Code; Code[50])
        {
            TableRelation = "Job Budget Templates";
            DataClassification = ToBeClassified;
        }
        field(4; "Budget Currency"; Code[50])
        {
            TableRelation = Currency;
            DataClassification = ToBeClassified;
        }
        field(5; "Budget Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Budget Amount(LCY)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Entry No", "Grant Application ID")
        {
            Clustered = true;
        }
    }
}

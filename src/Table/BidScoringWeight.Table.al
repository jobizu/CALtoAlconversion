table 70069 "Bid Scoring Weight"
{
    LookupPageId = "Grant Types List";
    DrillDownPageId = "Grant Types List";

    fields
    {
        field(1; "Bid Scoring Template ID"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Score Section ID"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Total Weight %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;
        }
    }
    keys
    {
        key(Key1; "Bid Scoring Template ID", "Score Section ID")
        {
            Clustered = true;
        }
    }
}

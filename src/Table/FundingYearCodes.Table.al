table 65030 "Funding Year Codes"
{
    LookupPageId = "Funding Year Codes";
    DrillDownPageId = "Funding Year Codes";

    fields
    {
        field(1; "Year Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Description; Code[50])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Year Code")
        {
            Clustered = true;
        }
    }
}

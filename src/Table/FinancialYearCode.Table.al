table 65040 "Financial Year Code"
{
    LookupPageId = "Financial Year Code";
    DrillDownPageId = "Financial Year Code";

    fields
    {
        field(1; Code; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Starting Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Ending Date"; Date)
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

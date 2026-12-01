table 70054 "Target Groups SubCategories"
{
    LookupPageId = "Vendor Target Groups";
    DrillDownPageId = "Vendor Target Groups";

    fields
    {
        field(1; Code; Code[20])
        {
        }
        field(2; Description; Text[60])
        {
        }
        field(3; Blocked; Boolean)
        {
        }
        field(4; "Target group code"; Code[20])
        {
            TableRelation = "Vendor Target Groups".Code;
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; Code, "Target group code")
        {
            Clustered = true;
        }
    }
}

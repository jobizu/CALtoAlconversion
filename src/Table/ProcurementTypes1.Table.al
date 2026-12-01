table 51001 "Procurement Types 1"
{
    LookupPageId = "Procurement Types 1";
    DrillDownPageId = "Procurement Types 1";

    fields
    {
        field(1; Code; Code[20])
        {
        }
        field(2; Description; Text[60])
        {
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

table 57003 "Pay Mode"
{
    LookupPageId = "Pay Mode";
    DrillDownPageId = "Pay Mode";

    fields
    {
        field(1; Code; Code[20])
        {
        }
        field(2; Description; Text[50])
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

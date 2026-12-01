table 56046 "Case Year Setups"
{
    LookupPageId = "Case Year Setups";
    DrillDownPageId = "Case Year Setups";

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

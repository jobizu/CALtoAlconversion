table 51004 "table"
{

    fields
    {
        field(1; code; Code[10])
        {
        }
        field(2; test; Code[20])
        {
        }
    }
    keys
    {
        key(Key1; code)
        {
            Clustered = true;
        }
    }
}

table 69118 "HR Union Names"
{

    fields
    {
        field(1; Code; Code[20])
        {
        }
        field(2; "Union Name"; Text[150])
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

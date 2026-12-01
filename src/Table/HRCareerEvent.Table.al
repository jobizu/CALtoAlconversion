table 69045 "HR Career Event"
{

    fields
    {
        field(1; Code; Code[20])
        {
        }
        field(2; "Career Event"; Text[80])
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

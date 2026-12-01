table 57016 Destinations
{

    fields
    {
        field(1; "District Code"; Code[20])
        {
        }
        field(2; Name; Text[50])
        {
        }
    }
    keys
    {
        key(Key1; "District Code")
        {
            Clustered = true;
        }
    }
}

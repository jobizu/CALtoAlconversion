table 56005 "Pay Mode1"
{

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

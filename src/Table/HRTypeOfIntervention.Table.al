table 69155 "HR Type Of Intervention"
{

    fields
    {
        field(1; Code; Code[20])
        {
        }
        field(2; "Type Of Intervention"; Text[100])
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

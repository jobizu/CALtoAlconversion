table 70009 "Vendor Target Groups"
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
    }
    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
    }
}

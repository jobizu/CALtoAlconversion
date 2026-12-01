table 69162 "Appraisal Format Header"
{
    LookupPageId = "HR Lookup Values Factbox";
    DrillDownPageId = "HR Lookup Values Factbox";

    fields
    {
        field(1; Header; Text[50])
        {
        }
        field(2; Priority; Integer)
        {
        }
    }
    keys
    {
        key(Key1; Header)
        {
            Clustered = true;
        }
    }
}

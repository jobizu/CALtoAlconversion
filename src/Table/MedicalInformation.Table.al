table 69117 "Medical Information"
{
    // BC29: Page 'Missing Page 69142' is missing
    // LookupPageId = "Missing Page 69142";
    // BC29: Page 'Missing Page 69142' is missing
    // DrillDownPageId = "Missing Page 69142";

    fields
    {
        field(1; Description; Code[50])
        {
        }
        field(2; Remarks; Text[200])
        {
        }
    }
    keys
    {
        key(Key1; Description)
        {
            Clustered = true;
        }
    }
}

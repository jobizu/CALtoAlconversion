table 69022 Institution
{
    // BC29: Page 'Missing Page 69018' is missing
    // LookupPageId = "Missing Page 69018";
    // BC29: Page 'Missing Page 69018' is missing
    // DrillDownPageId = "Missing Page 69018";

    fields
    {
        field(1; Code; Code[20])
        {
            NotBlank = true;
        }
        field(2; Name; Text[30])
        {
        }
        field(3; Address; Text[30])
        {
        }
        field(4; City; Text[30])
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

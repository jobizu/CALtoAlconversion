table 69138 "Disciplinary Case Ratings"
{
    // BC29: Page 'Missing Page 69176' is missing
    // LookupPageId = "Missing Page 69176";

    fields
    {
        field(1; Code; Code[50])
        {
            NotBlank = true;
        }
        field(2; Description; Text[100])
        {
        }
        field(3; Comments; Text[200])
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

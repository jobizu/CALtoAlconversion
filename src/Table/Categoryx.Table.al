table 69048 Categoryx
{
    LookupPageId = "Approved Stock Returns";
    DrillDownPageId = "Approved Stock Returns";

    fields
    {
        field(1; Code; Code[10])
        {
            NotBlank = true;
        }
        field(2; Description; Text[30])
        {
        }
    }
    keys
    {
        key(Key1; Code, Description)
        {
            Clustered = true;
        }
    }
}

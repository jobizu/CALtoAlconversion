table 69145 "Appraisal Periods"
{
    LookupPageId = "Missing Page 69185";
    DrillDownPageId = "Missing Page 69185";

    fields
    {
        field(1; Period; Code[30])
        {
            NotBlank = true;
        }
        field(2; Comments; Text[250])
        {
        }
    }
    keys
    {
        key(Key1; Period)
        {
            Clustered = true;
        }
    }
}

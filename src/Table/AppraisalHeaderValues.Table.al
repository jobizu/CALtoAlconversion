table 69163 "Appraisal Header Values"
{
    // BC29: Page 'Missing Page 69445' is missing
    // LookupPageId = "Missing Page 69445";
    // BC29: Page 'Missing Page 69445' is missing
    // DrillDownPageId = "Missing Page 69445";

    fields
    {
        field(1; "Appraisal Header"; Text[50])
        {
            TableRelation = "Appraisal Format Header";
        }
        field(2; Value; Text[30])
        {
        }
    }
    keys
    {
        key(Key1; "Appraisal Header", Value)
        {
            Clustered = true;
        }
    }
}

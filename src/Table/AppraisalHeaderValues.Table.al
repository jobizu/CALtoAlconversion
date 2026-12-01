table 69163 "Appraisal Header Values"
{
    LookupPageId = "Missing Page 69445";
    DrillDownPageId = "Missing Page 69445";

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

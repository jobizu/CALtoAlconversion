table 59058 Directorate
{
    LookupPageId = "Directorates List";
    DrillDownPageId = "Directorates List";

    fields
    {
        field(1; No; Code[250])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Name; Text[200])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; No)
        {
            Clustered = true;
        }
    }
}

table 56032 "Applicant category setup"
{
    LookupPageId = "Applicant category setup";
    DrillDownPageId = "Applicant category setup";

    fields
    {
        field(1; Code; Code[10])
        {
        }
        field(2; Description; Code[20])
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

    fieldgroups
    {
    }
}

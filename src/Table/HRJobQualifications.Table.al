table 69228 "HR Job Qualifications"
{
    DataCaptionFields = Code, Description;
    Caption = 'HR Qualifications';
    LookupPageId = "HR Job Qualifications";
    DrillDownPageId = "HR Job Qualifications";

    fields
    {
        field(1; "Qualification Type"; Code[50])
        {
            TableRelation = "HR Lookup Values".Code where(Type = const("Qualification Type"));
        }
        field(2; Code; Code[10])
        {
            Caption = 'Code';
        }
        field(6; Description; Text[100])
        {
            Caption = 'Description';
            NotBlank = true;
        }
    }
    keys
    {
        key(Key1; "Qualification Type", Code)
        {
            Clustered = true;
        }
    }
}

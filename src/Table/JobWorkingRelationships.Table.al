table 69165 "Job Working Relationships"
{

    fields
    {
        field(1; "Job ID"; Code[20])
        {
            TableRelation = "Company Jobs"."Job ID";
            NotBlank = true;
        }
        field(2; Type; Option)
        {
            OptionCaption = 'Internal,External';
            OptionMembers = "Internal",External;
            NotBlank = false;
        }
        field(3; Relationship; Text[200])
        {
            NotBlank = true;
        }
        field(4; Remarks; Text[250])
        {
        }
    }
    keys
    {
        key(Key1; "Job ID", Type, Relationship)
        {
            Clustered = true;
        }
    }
}

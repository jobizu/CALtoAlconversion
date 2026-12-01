table 55005 "Agenda Supporting Documents"
{

    fields
    {
        field(1; Code; Code[20])
        {
        }
        field(2; "Meeting code"; Code[20])
        {
            TableRelation = "Board Meetings";
        }
        field(3; "Agenda No"; Code[20])
        {
            TableRelation = "Meeting Agenda";
        }
        field(4; Type; Option)
        {
            OptionCaption = 'Document,URL';
            OptionMembers = Document,URL;
        }
        field(5; Description; Text[250])
        {
        }
        field(6; "Link/Location"; Text[250])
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

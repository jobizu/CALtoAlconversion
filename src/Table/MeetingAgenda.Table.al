table 55004 "Meeting Agenda"
{

    fields
    {
        field(1; "Agenda code"; Code[20])
        {
        }
        field(2; "Meeting Code"; Code[10])
        {
            TableRelation = "Board Meetings";
        }
        field(3; Description; Text[250])
        {
        }
        field(4; "Person responsiblee"; Code[20])
        {
        }
        field(5; "Scheduled time"; Time)
        {
        }
    }
    keys
    {
        key(Key1; "Agenda code")
        {
            Clustered = true;
        }
    }
}

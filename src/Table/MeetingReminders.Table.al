table 55003 "Meeting Reminders"
{

    fields
    {
        field(1; "Reminder code"; Code[20])
        {
        }
        field(2; "Meeting Code"; Code[10])
        {
            TableRelation = "Board Meetings";
        }
        field(3; "Reminder date"; Date)
        {
        }
        field(4; Status; Option)
        {
            OptionCaption = 'Sent,Failed';
            OptionMembers = Sent,Failed;
        }
    }
    keys
    {
        key(Key1; "Reminder code")
        {
            Clustered = true;
        }
    }
}

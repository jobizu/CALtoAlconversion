table 55006 "Agenda vote items"
{

    fields
    {
        field(1; "Item No"; Code[20])
        {
        }
        field(2; "Meeting No"; Code[20])
        {
            TableRelation = "Board Meetings";
        }
        field(3; "Agenda No"; Code[20])
        {
            TableRelation = "Meeting Agenda";
        }
        field(4; Description; Text[250])
        {
        }
        field(5; "Yes Count"; Integer)
        {
        }
        field(6; "No Count"; Integer)
        {
        }
        field(7; "Abstain Count"; Integer)
        {
        }
        field(8; "Total Votes"; Decimal)
        {
        }
        field(9; Status; Option)
        {
            OptionCaption = 'Planned,Active,Completed';
            OptionMembers = Planned,Active,Completed;
        }
        field(10; "Vote start Date"; Date)
        {
        }
        field(11; "Vote start Time"; Time)
        {
        }
        field(12; "Vote Enda date"; Date)
        {
        }
        field(13; "Vote Enda Time"; Time)
        {
        }
    }
    keys
    {
        key(Key1; "Item No")
        {
            Clustered = true;
        }
    }
}

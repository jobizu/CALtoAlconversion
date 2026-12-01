table 90003 Agenda
{

    fields
    {
        field(1; "Agenda No"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Meeting Code"; Code[20])
        {
            TableRelation = "Board Meetings1";
            DataClassification = ToBeClassified;
        }
        field(4; Comments; Text[30])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Agenda No")
        {
            Clustered = true;
        }
    }

    var
        Agenda: Record Agenda;
        AgendaLines: Record "Agenda Lines";
}

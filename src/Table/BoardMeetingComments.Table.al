table 55010 "Board Meeting Comments"
{
    LookupPageId = "Board Meeting Comments";
    DrillDownPageId = "Board Meeting Comments";

    fields
    {
        field(1; EntryNo; Integer)
        {
            AutoIncrement = true;
        }
        field(2; "Meeting Code"; Code[20])
        {
            TableRelation = "Board Meetings";
        }
        field(3; "Member No"; Code[20])
        {
            TableRelation = "Committee Board Members".Code;
        }
        field(4; Comment; Text[250])
        {
            Editable = false;
        }
        field(5; "Date Created"; Date)
        {
            Editable = false;
        }
        field(6; "Time Created"; Time)
        {
        }
        field(7; "Comment Reply"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; EntryNo)
        {
            Clustered = true;
        }
    }

    var
        Memb: Record "Committee Board Members";
        Meeting: Record "Board Meetings";
        Committe: Record "Board Committees";
}

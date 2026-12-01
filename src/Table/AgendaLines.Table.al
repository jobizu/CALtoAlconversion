table 90002 "Agenda Lines"
{

    fields
    {
        field(1; "Agenda No"; Code[30])
        {
            TableRelation = Agenda."Agenda No";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Agenda.RESET;
                Agenda.SETRANGE("Agenda No","Agenda No");
                IF Agenda.FINDSET THEN BEGIN
                 "Agenda Item":=Agenda.Description;
                END;
            end;
        }
        field(2; "Agenda Item"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(3; Responsibility; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Action taken"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(5; Comments; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Board Meeting No"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Board Meeting No", "Agenda No")
        {
            Clustered = true;
        }
    }

    var
        Agenda: Record Agenda;
        AgendaLines: Record "Agenda Lines";
}

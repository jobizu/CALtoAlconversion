table 59012 "Travel Requisition Staff"
{

    fields
    {
        field(1; "Req No"; Code[20])
        {
        }
        field(2; "Employee No"; Code[20])
        {
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                IF  HrEmployee.GET("Employee No") THEN BEGIN
                  "Employee Name":=HrEmployee."First Name"+' '+HrEmployee."Middle Name"+' '+HrEmployee."Last Name";
                   Position:=HrEmployee."Job Title";
                END;
            end;
        }
        field(3; "Employee Name"; Text[70])
        {
        }
        field(4; Position; Text[70])
        {
        }
        field(5; "Daily Work Ticket"; Code[20])
        {

            trigger OnValidate()
            begin
                DwTicket.RESET;
                DwTicket.SETRANGE(DwTicket."Transport Requisition No","Req No");
                IF DwTicket.FIND('-') THEN
                "Daily Work Ticket":=DwTicket."Work Ticket No";
            end;
        }
        field(6; EntryNo; Integer)
        {
            AutoIncrement = true;
        }
    }
    keys
    {
        key(Key1; "Req No", EntryNo)
        {
            Clustered = true;
        }
    }

    var
        HrEmployee: Record Employee;
        DwTicket: Record "Transport Requisition";
}

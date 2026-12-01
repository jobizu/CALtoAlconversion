table 69501 "CRM Traineees"
{

    fields
    {
        field(1; "Training Code"; Code[20])
        {
        }
        field(2; "Member No"; Code[30])
        {
            TableRelation = Employee."No.";
            Caption = 'Employee No';

            trigger OnValidate()
            begin
                IF ObjCust.GET("Member No") THEN BEGIN
                  "Member Name":=ObjCust."First Name"+' '+ObjCust."Middle Name"+' '+ObjCust."Last Name";
                  "Member ID No":=ObjCust."ID Number"
                  END;
            end;
        }
        field(3; "Member Name"; Code[50])
        {
        }
        field(4; "Member ID No"; Code[20])
        {
        }
        field(5; "Member Phone No"; Code[20])
        {
        }
        field(6; "Member House Group"; Code[20])
        {
        }
        field(7; "Member House Group Name"; Code[50])
        {
        }
        field(8; Attended; Boolean)
        {
        }
    }
    keys
    {
        key(Key1; "Training Code", "Member ID No")
        {
            Clustered = true;
        }
    }

    var
        Cust: Record Employee;
        ObjCust: Record Employee;
}

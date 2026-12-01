table 69024 "Advance Payment"
{

    fields
    {
        field(2; Date; Date)
        {
        }
        field(3; "Employee No."; Code[20])
        {
            TableRelation = Employee;
        }
        field(4; Amount; Decimal)
        {
        }
        field(5; "First Name"; Text[30])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Employee."First Name" where("No." = field("Employee No.")));
            Caption = 'First Name';
        }
        field(6; "Middle Name"; Text[30])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Employee."Middle Name" where("No." = field("Employee No.")));
            Caption = 'Middle Name';
        }
        field(7; "Last Name"; Text[30])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Employee."Last Name" where("No." = field("Employee No.")));
            Caption = 'Last Name';
        }
    }
    keys
    {
        key(Key1; Date, "Employee No.")
        {
            Clustered = true;
        }
    }
}

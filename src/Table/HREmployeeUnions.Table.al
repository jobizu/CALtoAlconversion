table 69120 "HR Employee Unions"
{
    // BC29: Page 'Missing Page 69145' is missing
    // LookupPageId = "Missing Page 69145";

    fields
    {
        field(1; "Employee No."; Code[20])
        {
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                OK:= Employee.GET("Employee No.");
                IF OK THEN BEGIN
                 "Employee First Name":= Employee."Known As";
                 "Employee Last Name":= Employee."Last Name";
                END;
            end;
        }
        field(2; "Union Name"; Code[20])
        {
            TableRelation = "HR Union Names".Code;
        }
        field(3; "Shop Steward"; Text[150])
        {
        }
        field(4; "Union Join Date"; Date)
        {
        }
        field(5; "Union Number"; Text[150])
        {
        }
        field(11; "Union Contact Number"; Text[20])
        {
        }
        field(12; "Union Contact Are Code"; Text[10])
        {
        }
        field(13; "Union Contact Person"; Text[150])
        {
        }
        field(14; "Employee First Name"; Text[30])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Employee."Known As" where("No." = field("Employee No.")));
        }
        field(15; "Employee Last Name"; Text[30])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Employee."Last Name" where("No." = field("Employee No.")));
        }
        field(16; Comment; Boolean)
        {
            FieldClass = Normal;
            Editable = false;
        }
    }
    keys
    {
        key(Key1; "Employee No.")
        {
            Clustered = true;
        }
    }

    var
        Employee: Record Employee;
        OK: Boolean;

    trigger OnInsert()
    begin
        OK:= Employee.GET("Employee No.");
        IF OK THEN BEGIN
         "Employee First Name":= Employee."Known As";
         "Employee Last Name":= Employee."Last Name";
        END;
    end;
}

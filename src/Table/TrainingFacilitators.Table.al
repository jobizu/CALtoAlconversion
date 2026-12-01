table 69128 "Training Facilitators"
{

    fields
    {
        field(1; "Training Need"; Code[20])
        {
            TableRelation = "Training Needs"."No.";
            NotBlank = true;
        }
        field(2; Code; Code[20])
        {
            TableRelation = Employee."No.";
            NotBlank = true;

            trigger OnValidate()
            begin
                Employees.RESET;
                IF Employees.GET(Code) THEN
                Names:= Employees."First Name" + ' ' + Employees."Middle Name" + ' ' + Employees."Last Name";
            end;
        }
        field(3; Names; Text[200])
        {
        }
        field(4; Remarks; Text[200])
        {
        }
    }
    keys
    {
        key(Key1; "Training Need", Code)
        {
            Clustered = true;
        }
    }

    var
        Employees: Record Employee;
}

table 56040 "Case Investigator"
{

    fields
    {
        field(1; "Case No"; Code[20])
        {
        }
        field(2; "Employee No"; Code[20])
        {
            TableRelation = Employee;

            trigger OnValidate()
            begin
                IF emp.GET("Employee No") THEN
                  "Employee Name":=emp.FullName;
            end;
        }
        field(3; "Employee Name"; Text[60])
        {
            Editable = false;
        }
        field(4; "Effective Date"; Date)
        {
        }
        field(5; "Allocation Comments"; Text[60])
        {
        }
        field(6; "Created By"; Code[50])
        {
        }
        field(7; "Date Created"; Date)
        {
        }
        field(8; "Time Created"; Time)
        {
        }
    }
    keys
    {
        key(Key1; "Case No", "Employee No")
        {
            Clustered = true;
        }
    }

    var
        emp: Record Employee;

    trigger OnInsert()
    begin
        "Date Created":=TODAY;
        "Time Created":=TIME;
        "Created By":=USERID;
    end;
}

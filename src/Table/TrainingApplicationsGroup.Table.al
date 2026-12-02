table 69223 "Training Applications Group"
{
    // BC29: Page 'Missing Page 39005690' is missing
    // LookupPageId = "Missing Page 39005690";
    // BC29: Page 'Missing Page 39005690' is missing
    // DrillDownPageId = "Missing Page 39005690";

    fields
    {
        field(1; "Line No."; Integer)
        {
            AutoIncrement = true;
        }
        field(2; "Application No."; Code[20])
        {
        }
        field(3; "Employee No."; Code[20])
        {
            TableRelation = Employee."No." where(Status = const(Active));
            Editable = false;

            trigger OnValidate()
            begin
                HREmployees.RESET;
                IF HREmployees.GET("Employee No.") THEN
                BEGIN
                    Name:=HREmployees.FullName;
                    "Job Title":=HREmployees.Position;
                    "Job Description":=HREmployees."Job Title";
                END ELSE
                BEGIN
                    Name:='';
                    "Job Title":='';
                    "Job Description":='';
                END;
            end;
        }
        field(4; Name; Text[50])
        {
        }
        field(5; Objectives; Text[250])
        {
        }
        field(6; "Job Title"; Code[10])
        {
        }
        field(7; "Job Description"; Text[50])
        {
        }
        field(8; Notified; Boolean)
        {
        }
        field(9; Suggested; Boolean)
        {
            Editable = false;
        }
        field(10; Attended; Boolean)
        {
        }
    }
    keys
    {
        key(Key1; "Line No.")
        {
            Clustered = true;
        }
    }

    var
        HREmployees: Record Employee;
}

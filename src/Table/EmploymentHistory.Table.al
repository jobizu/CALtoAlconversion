table 69109 "Employment History"
{
    LookupPageId = "Employment History";

    fields
    {
        field(1; "Employee No."; Code[20])
        {
            TableRelation = Employee."No.";
            NotBlank = true;
        }
        field(2; From; Date)
        {
            NotBlank = true;
        }
        field(3; "To"; Date)
        {
            NotBlank = true;
        }
        field(4; "Company Name"; Text[150])
        {
            NotBlank = true;
        }
        field(5; "Postal Address"; Text[40])
        {
        }
        field(6; "Address 2"; Text[40])
        {
        }
        field(7; "Job Title"; Text[150])
        {
        }
        field(8; "Key Experience"; Text[150])
        {
        }
        field(9; "Salary On Leaving"; Decimal)
        {
        }
        field(10; "Reason For Leaving"; Text[150])
        {
        }
        field(16; Comment; Text[200])
        {
            FieldClass = Normal;
            Editable = false;
        }
    }
    keys
    {
        key(Key1; "Employee No.", "Company Name")
        {
            Clustered = true;
        }
    }

    var
        Employee: Record Employee;
        OK: Boolean;
}

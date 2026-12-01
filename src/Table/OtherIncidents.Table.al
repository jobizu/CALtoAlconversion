table 69142 "Other Incidents"
{

    fields
    {
        field(1; "Employee No"; Code[20])
        {
            TableRelation = Employee."No.";
            NotBlank = true;
        }
        field(2; "Incident Date"; Date)
        {
            NotBlank = true;
        }
        field(3; Incident; Text[200])
        {
            NotBlank = true;
        }
        field(4; Comments; Text[250])
        {
        }
    }
    keys
    {
        key(Key1; "Employee No", "Incident Date", Incident)
        {
            Clustered = true;
        }
    }
}

table 69219 "HR Leave Family Employees"
{
    // BC29: Page 'Missing Page 39005662' is missing
    // LookupPageId = "Missing Page 39005662";
    // BC29: Page 'Missing Page 39005662' is missing
    // DrillDownPageId = "Missing Page 39005662";

    fields
    {
        field(1; Family; Code[20])
        {
            TableRelation = "HR Leave Family Groups".Code;
            NotBlank = true;
        }
        field(2; "Employee No"; Code[20])
        {
            TableRelation = Employee."No.";
            NotBlank = true;
        }
        field(3; Remarks; Text[100])
        {
        }
    }
    keys
    {
        key(Key1; Family, "Employee No")
        {
            Clustered = true;
        }
    }
}

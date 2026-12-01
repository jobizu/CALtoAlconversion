table 69157 "Salary Pointers2"
{
    LookupPageId = "Employee Leave Balances";
    DrillDownPageId = "Employee Leave Balances";

    fields
    {
        field(1; "Salary Pointer"; Text[7])
        {
        }
        field(2; "Basic Pay int"; Integer)
        {
        }
        field(3; "Basic Pay"; Decimal)
        {
        }
    }
    keys
    {
        key(Key1; "Salary Pointer")
        {
            Clustered = true;
        }
    }
}

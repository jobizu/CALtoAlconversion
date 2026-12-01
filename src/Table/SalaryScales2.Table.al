table 69158 "Salary Scales2"
{
    LookupPageId = "Salary pointers";
    DrillDownPageId = "Salary pointers";

    fields
    {
        field(1; Scale; Code[10])
        {
        }
        field(2; "Minimum Pointer"; Code[10])
        {
            TableRelation = "Salary Pointers2";
        }
        field(3; "Maximum Pointer"; Code[10])
        {
            TableRelation = "Salary Pointers2";
        }
        field(4; "Responsibility Allowance"; Decimal)
        {
        }
        field(5; "Commuter Allowance"; Decimal)
        {
        }
    }
    keys
    {
        key(Key1; Scale)
        {
            Clustered = true;
        }
    }
}

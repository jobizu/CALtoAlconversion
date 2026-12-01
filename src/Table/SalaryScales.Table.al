table 69015 "Salary Scales"
{
    LookupPageId = "Salary Scale List";
    DrillDownPageId = "Salary Scale List";

    fields
    {
        field(1; Scale; Code[10])
        {
        }
        field(2; "Minimum Pointer"; Code[10])
        {
            TableRelation = "Salary Pointers"."Salary Pointer" where("Salary Scale" = field(Scale));
        }
        field(3; "Maximum Pointer"; Code[10])
        {
            TableRelation = "Salary Pointers"."Salary Pointer" where("Salary Scale" = field(Scale));
        }
        field(4; "Responsibility Allowance"; Decimal)
        {
        }
        field(5; "Commuter Allowance"; Decimal)
        {
        }
        field(6; "In Patient Limit"; Decimal)
        {
        }
        field(7; "Out Patient Limit"; Decimal)
        {
        }
        field(8; Description; Text[50])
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

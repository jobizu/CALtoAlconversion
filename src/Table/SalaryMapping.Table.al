table 69023 "Salary Mapping"
{

    fields
    {
        field(1; Rank; Code[20])
        {
            TableRelation = "Employee Rank";
        }
        field(2; "Profit Centre"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Dimension Code" = const('PROFITCTR'));
        }
        field(3; "Basic Salary"; Decimal)
        {
        }
        field(4; "House Allowance"; Decimal)
        {
        }
        field(5; "Uniform Cleaning Allowance"; Decimal)
        {
        }
        field(6; "Responsibility Allowance"; Decimal)
        {
        }
        field(7; "Meal Allowance"; Decimal)
        {
        }
        field(8; "Night Allowance"; Decimal)
        {
        }
    }
    keys
    {
        key(Key1; Rank, "Profit Centre")
        {
            Clustered = true;
        }
    }
}

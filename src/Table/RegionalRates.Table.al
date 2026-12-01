table 69026 "Regional Rates"
{
    LookupPageId = "Regional Rates List";
    DrillDownPageId = "Regional Rates List";

    fields
    {
        field(1; Code; Code[20])
        {
        }
        field(2; Description; Text[100])
        {
        }
        field(3; "Night Allowance Rate"; Decimal)
        {
        }
        field(4; "Guards Wages Daily Rate"; Decimal)
        {
        }
        field(5; "Drivers Wages Daily Rate"; Decimal)
        {
        }
    }
    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
    }
}

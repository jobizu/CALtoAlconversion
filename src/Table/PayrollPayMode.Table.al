table 69027 "Payroll Pay Mode"
{
    LookupPageId = "Payroll Pay Mode";
    DrillDownPageId = "Payroll Pay Mode";

    fields
    {
        field(1; Code; Code[20])
        {
        }
        field(2; Description; Text[150])
        {
        }
        field(3; "Total Earnings"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where(Type = const(Payment), "Pay Mode" = field(Code), "Payroll Period" = field("Pay Period Filter"), "Non-Cash Benefit" = const(false)));
        }
        field(4; "Total Deductions"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = -sum("Assignment Matrix-X".Amount where(Type = const(Deduction), "Pay Mode" = field(Code), "Payroll Period" = field("Pay Period Filter")));
        }
        field(5; "Pay Period Filter"; Date)
        {
            FieldClass = FlowFilter;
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

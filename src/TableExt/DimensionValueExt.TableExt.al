tableextension 50050 "Dimension Value Ext" extends "Dimension Value"
{
    fields
    {
        field(50023; "Pay Period Filter"; Date)
        {
            FieldClass = FlowFilter;
            TableRelation = "Payroll PeriodX"."Starting Date";
        }
    }
}

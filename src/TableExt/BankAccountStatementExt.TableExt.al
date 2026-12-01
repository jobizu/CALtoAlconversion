tableextension 50040 "Bank Account Statement Ext" extends "Bank Account Statement"
{
    fields
    {
        field(50000; "Cash Book Balance"; Decimal)
        {
            Editable = false;
        }
    }
}

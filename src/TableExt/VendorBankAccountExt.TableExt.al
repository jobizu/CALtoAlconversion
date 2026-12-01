tableextension 50043 "Vendor Bank Account Ext" extends "Vendor Bank Account"
{
    fields
    {
        field(70000; "Available Credit Line Valu"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Available Credit Line Value (LCY)';
            Description = 'Customized field used to track the available credit line value for each bank (e.g. OD value). It is vital during bid assessment for Work IFSs where financiing is a factor to consider when evaluating the vendor''s financial capacity';
        }
    }
}

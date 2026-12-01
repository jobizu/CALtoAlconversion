tableextension 50020 "Purch. Rcpt. Line Ext" extends "Purch. Rcpt. Line"
{
    fields
    {
        field(50000; "Quantity Received"; Integer)
        {
        }
        field(55001; Specifications; Text[250])
        {
            // Field ID 5001 in the C/AL database (outside the extension ID range).
            DataClassification = ToBeClassified;
        }
    }
}

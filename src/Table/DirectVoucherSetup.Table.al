table 57013 "Direct Voucher Setup"
{

    fields
    {
        field(1; Code; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(2; "Customer Posting Group"; Code[30])
        {
            TableRelation = "Customer Posting Group";
            DataClassification = ToBeClassified;
        }
        field(3; "Income Account"; Code[30])
        {
            TableRelation = "G/L Account";
            DataClassification = ToBeClassified;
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

table 70095 "Solictation Procurement Type"
{

    fields
    {
        field(1; "Solicitation Type"; Code[30])
        {
            TableRelation = "Solicitation Type".Code;
            DataClassification = ToBeClassified;
        }
        field(2; "Procument Type"; Code[30])
        {
            TableRelation = "Procurement Types".Code;
            DataClassification = ToBeClassified;
        }
        field(3; "Strict Purchase Limits"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Min Purchase Value (LCY)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Max Purchase Value (LCY)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Solicitation Type", "Procument Type")
        {
            Clustered = true;
        }
    }
}

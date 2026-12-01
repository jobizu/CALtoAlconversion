table 70010 "Procurement Financial ceilings"
{

    fields
    {
        field(1; "Method of Procurement"; Code[20])
        {
            TableRelation = "Procurement Method";
            DataClassification = ToBeClassified;
        }
        field(2; "Minimum Ceiling"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Maximum Ceiling"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Procument Description"; Text[30])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Procurement Method".Description where(Code = field("Method of Procurement")));
            Editable = false;
        }
        field(5; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Effective date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Procurement Class"; Code[20])
        {
            TableRelation = "Procurement Classes";
            DataClassification = ToBeClassified;
        }
        field(8; "Procurement Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = " ",Goods,Services,Works;
        }
    }
    keys
    {
        key(Key1; "Method of Procurement", "Procurement Type")
        {
            Clustered = true;
        }
    }
}

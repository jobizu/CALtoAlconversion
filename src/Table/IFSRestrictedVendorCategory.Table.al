table 70146 "IFS Restricted Vendor Category"
{

    fields
    {
        field(1; "Document No"; Code[30])
        {
            TableRelation = "Standard Purchase Code";
            DataClassification = ToBeClassified;
        }
        field(2; "Restricted Vendor Category ID"; Code[30])
        {
            TableRelation = "Special Vendor Category".Code;
            DataClassification = ToBeClassified;
        }
        field(3; Description; Text[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Special Vendor Category".Description where(Code = field("Restricted Vendor Category ID")));
            Editable = false;
        }
    }
    keys
    {
        key(Key1; "Document No", "Restricted Vendor Category ID")
        {
            Clustered = true;
        }
    }
}

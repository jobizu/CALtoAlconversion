table 70194 "IFP Response Line RC"
{

    fields
    {
        field(1; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'IFP Response,EOI Response';
            OptionMembers = "IFP Response","EOI Response";
        }
        field(2; "Document No."; Code[20])
        {
            TableRelation = "RFI Response"."Document No.";
            DataClassification = ToBeClassified;
        }
        field(3; "Procurement Category"; Code[30])
        {
            TableRelation = "RFI Prequalification Category"."Prequalification Category ID";
            DataClassification = ToBeClassified;
        }
        field(4; "Responsibility Center Code"; Code[30])
        {
            TableRelation = "Responsibility Center".Code;
            DataClassification = ToBeClassified;
        }
        field(5; Description; Text[30])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Responsibility Center".Name where(Code = field("Responsibility Center Code")));
        }
    }
    keys
    {
        key(Key1; "Document Type")
        {
            Clustered = true;
        }
    }
}

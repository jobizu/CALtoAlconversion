table 70097 "Proc Regulation Version"
{

    fields
    {
        field(1; "Version Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Primary Document No"; Code[10])
        {
            TableRelation = "Procurement Law & Regulation".Code;
            DataClassification = ToBeClassified;
        }
        field(3; "External Document No"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(4; Description; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Effective Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Version Code")
        {
            Clustered = true;
        }
    }
}

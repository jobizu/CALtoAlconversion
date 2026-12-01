table 70138 "BoQ Template Work Category"
{

    fields
    {
        field(1; "BoQ Template Code"; Code[50])
        {
            TableRelation = "Purchase Requisition Template";
            DataClassification = ToBeClassified;
        }
        field(2; "Works Category Code"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(3; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "BoQ Template Code", "Works Category Code")
        {
            Clustered = true;
        }
    }
}

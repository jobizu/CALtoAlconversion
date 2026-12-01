table 70148 "IFS Required Equipment"
{

    fields
    {
        field(1; "Document No"; Code[30])
        {
            TableRelation = "Standard Purchase Code";
            DataClassification = ToBeClassified;
        }
        field(2; "Equipment Type Code"; Code[60])
        {
            TableRelation = "Works Equipment Type".Code;
            DataClassification = ToBeClassified;
        }
        field(3; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(4; Category; Code[50])
        {
            TableRelation = "Works Equipment Category".Code;
            DataClassification = ToBeClassified;
        }
        field(5; "Minimum Required Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(6; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Document No", "Equipment Type Code")
        {
            Clustered = true;
        }
    }
}

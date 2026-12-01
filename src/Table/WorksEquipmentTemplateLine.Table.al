table 70198 "Works Equipment Template Line"
{

    fields
    {
        field(1; "Equipment Template ID"; Code[20])
        {
            TableRelation = "Works Equipment Template".Code;
            DataClassification = ToBeClassified;
        }
        field(2; "Equipment Type"; Code[30])
        {
            TableRelation = "Works Equipment Type".Code;
            DataClassification = ToBeClassified;
        }
        field(3; Category; Code[50])
        {
            TableRelation = "Works Equipment Category".Code;
            DataClassification = ToBeClassified;
        }
        field(4; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Minimum Required Qty"; Integer)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Equipment Template ID", "Equipment Type")
        {
            Clustered = true;
        }
    }

    var
        ProcurementSetup: Record "Procurement Setup";
        NoMgt: Codeunit "No. Series";
}

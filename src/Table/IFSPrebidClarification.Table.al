table 70157 "IFS Prebid Clarification"
{

    fields
    {
        field(1; "Prebid Register ID"; Code[30])
        {
            TableRelation = "IFS Prebid Register".Code;
            DataClassification = ToBeClassified;
        }
        field(2; "IFS Code"; Code[30])
        {
            TableRelation = "Standard Purchase Code";
            DataClassification = ToBeClassified;
        }
        field(3; "Agenda Code"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Agenda Description"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Entry No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Prebid Register ID", "IFS Code", "Entry No")
        {
            Clustered = true;
        }
    }

    var
        Vend: Record "Standard Vendor Purchase Code";
        ProcurementSetup: Record "Procurement Setup";
        NoMgt: Codeunit "No. Series";
}

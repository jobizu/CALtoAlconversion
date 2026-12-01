table 59072 "File Locations Setup"
{

    fields
    {
        field(1; Location; Code[20])
        {
        }
        field(2; Description; Text[100])
        {
        }
        field(3; "Custodian Code"; Code[20])
        {
            TableRelation = Employee."No.";
        }
        field(4; "Custodian Name"; Text[50])
        {
        }
        field(5; "File Disposal No. Series"; Code[30])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(6; "File Receiving Nos"; Code[30])
        {
            TableRelation = "No. Series".Code;
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; Location)
        {
            Clustered = true;
        }
    }
}

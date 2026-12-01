table 70072 "Vendor Classification"
{

    fields
    {
        field(1; "Vendor No"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Vendor Category"; Code[20])
        {
            TableRelation = "Special Vendor Category".Code;
            DataClassification = ToBeClassified;
        }
        field(3; "Certifying Agency"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Certifcate No"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Certificate Expiry Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Effective Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(8; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Vendor No", "Vendor Category")
        {
            Clustered = true;
        }
    }
}

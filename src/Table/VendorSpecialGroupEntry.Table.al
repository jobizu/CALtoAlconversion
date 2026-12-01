table 70112 "Vendor Special Group Entry"
{

    fields
    {
        field(1; "Certifcate No"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Vendor No"; Code[30])
        {
            TableRelation = Vendor."No.";
            DataClassification = ToBeClassified;
        }
        field(3; "Vendor Category"; Code[30])
        {
            TableRelation = "Special Vendor Category".Code;
            DataClassification = ToBeClassified;
        }
        field(4; "Certifying Agency"; Code[30])
        {
            TableRelation = Contact;
            DataClassification = ToBeClassified;
        }
        field(5; "Products/Service Category"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Certificate Expiry Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Effective Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(9; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(10; EntryNo; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(11; "Registered Special Group"; Code[30])
        {
            TableRelation = "Special Vendor Category".Code;
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Certifcate No", "Vendor No")
        {
            Clustered = true;
        }
    }
}

table 70103 "Vendor Registration Document"
{

    fields
    {
        field(1; Code; Code[50])
        {
            TableRelation = "Procurement Document Type".Code;
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Global Requirement"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Special Group Requirement"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Contractor (Works Requirement)"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
    }
}

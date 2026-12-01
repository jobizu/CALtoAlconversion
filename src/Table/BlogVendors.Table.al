table 55020 Blog_Vendors
{

    fields
    {
        field(1; Blog_Id; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(2; "Blog Title"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Blog Body"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Created ByVendorNo"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Date Created"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Created ByVendorName"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Time Created"; Time)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; Blog_Id)
        {
            Clustered = true;
        }
    }
}

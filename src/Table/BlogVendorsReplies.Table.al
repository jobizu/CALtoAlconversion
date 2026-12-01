table 55021 BlogVendors_Replies
{

    fields
    {
        field(1; "Entry Id"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(2; BlogIdCode; Integer)
        {
            TableRelation = Blog_Vendors.Blog_Id;
            DataClassification = ToBeClassified;
        }
        field(3; "Blog Reply"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Replier Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Replier VendorNo"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Date Replied"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Time Replied"; Time)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Entry Id")
        {
            Clustered = true;
        }
    }
}

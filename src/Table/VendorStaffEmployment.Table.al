table 70078 "Vendor Staff Employment"
{

    fields
    {
        field(1; "Entry No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(2; "Staff ID"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Vendor No"; Code[20])
        {
            TableRelation = Vendor;
            DataClassification = ToBeClassified;
        }
        field(4; "Previous Employer"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Title Held"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Start Year"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "End Year"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(8; Country; Code[20])
        {
            TableRelation = "Country/Region";
            DataClassification = ToBeClassified;
        }
        field(9; Location; Text[30])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Entry No", "Staff ID")
        {
            Clustered = true;
        }
    }
}

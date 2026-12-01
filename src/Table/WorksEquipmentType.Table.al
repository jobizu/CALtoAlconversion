table 70124 "Works Equipment Type"
{

    fields
    {
        field(1; Code; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Equipment Category"; Code[60])
        {
            TableRelation = "Works Equipment Category".Code;
            DataClassification = ToBeClassified;
        }
        field(3; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(5; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "No. of Equipment (Ongoing)"; Integer)
        {
            DataClassification = ToBeClassified;
            Caption = 'No. of Equipment (Ongoing Projects)';
            Description = 'No. of Equipment (Ongoing Projects)';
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

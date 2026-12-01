table 70123 "Works Equipment Category"
{
    LookupPageId = "Works Equipment Category";
    DrillDownPageId = "Works Equipment Category";

    fields
    {
        field(1; Code; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[60])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "No. of Equipment Types"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(4; "No. of Equipment (Ongoing)"; Integer)
        {
            DataClassification = ToBeClassified;
            Caption = 'No. of Equipment (Ongoing Projects)';
            Description = 'No. of Equipment (Ongoing Projects)';
        }
        field(5; Blocked; Boolean)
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

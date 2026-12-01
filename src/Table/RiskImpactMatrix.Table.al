table 80031 "Risk Impact Matrix"
{

    fields
    {
        field(1; code; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[255])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Effective Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(4; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; code)
        {
            Clustered = true;
        }
    }
}

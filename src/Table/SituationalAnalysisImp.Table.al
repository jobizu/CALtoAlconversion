table 80026 "Situational Analysis Imp"
{

    fields
    {
        field(1; "Matrix ID"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Line No"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Entry No"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(4; Description; Text[255])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Matrix ID", "Line No", "Entry No")
        {
            Clustered = true;
        }
    }
}

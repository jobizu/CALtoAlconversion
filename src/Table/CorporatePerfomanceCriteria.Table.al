table 80016 "Corporate Perfomance Criteria"
{

    fields
    {
        field(1; Code; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Perfomance Criteria Category"; Text[255])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Weight (%)"; Decimal)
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

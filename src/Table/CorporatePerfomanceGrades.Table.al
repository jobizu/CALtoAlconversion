table 80017 "Corporate Perfomance Grades"
{

    fields
    {
        field(1; Code; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[255])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Min Score (%) Per. Contract"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Max Score (%) Per. Contract"; Decimal)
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

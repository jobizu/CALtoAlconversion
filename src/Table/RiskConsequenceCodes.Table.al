table 80033 "Risk Consequence Codes"
{

    fields
    {
        field(1; Code; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[255])
        {
            DataClassification = ToBeClassified;
        }
        field(3; KPI; Code[150])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Unit of Measure"; Code[15])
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

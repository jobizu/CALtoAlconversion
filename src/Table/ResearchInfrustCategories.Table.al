table 65003 "Research Infrust Categories"
{
    Caption = 'Research Infrastucture Categories';
    LookupPageId = "Research Infrast Categories";
    DrillDownPageId = "Research Infrast Categories";

    fields
    {
        field(1; Code; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Category; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(3; Blocked; Boolean)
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

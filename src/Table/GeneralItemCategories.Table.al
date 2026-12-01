table 70053 "General Item Categories"
{
    LookupPageId = "General Item Categories";
    DrillDownPageId = "General Item Categories";

    fields
    {
        field(1; Code; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Item No"; Code[20])
        {
            TableRelation = Item."No.";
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

table 65008 "Research Output Subcategories"
{

    fields
    {
        field(1; Code; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Category; Code[50])
        {
            TableRelation = "Research Output Categories";
            DataClassification = ToBeClassified;
        }
        field(3; Descriptions; Text[100])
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
        key(Key1; Code, Category)
        {
            Clustered = true;
        }
    }
}

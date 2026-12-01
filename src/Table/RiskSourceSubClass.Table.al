table 80028 "Risk Source Sub-Class"
{

    fields
    {
        field(1; "Source Class ID"; Code[50])
        {
            TableRelation = "Risk Categories";
            DataClassification = ToBeClassified;
        }
        field(2; Code; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(3; Description; Text[255])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Source Class ID")
        {
            Clustered = true;
        }
    }
}

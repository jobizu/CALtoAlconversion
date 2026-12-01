table 70107 "IFS Major Work_Deliverable"
{

    fields
    {
        field(1; "Document No"; Code[30])
        {
            TableRelation = "Standard Purchase Code".Code;
            DataClassification = ToBeClassified;
        }
        field(2; "Entry No"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Major Activity Description"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Document No", "Entry No")
        {
            Clustered = true;
        }
    }
}

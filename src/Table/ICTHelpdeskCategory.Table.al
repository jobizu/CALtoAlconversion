table 56055 "ICT Helpdesk Category"
{
    LookupPageId = "ICT Category List";
    DrillDownPageId = "ICT Category List";

    fields
    {
        field(1; Code; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "No. Series"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Category Head"; Text[250])
        {
            TableRelation = "User Setup";
            DataClassification = ToBeClassified;
        }
        field(5; "Expected Duration"; Duration)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; Code, "Category Head")
        {
            Clustered = true;
        }
    }
}

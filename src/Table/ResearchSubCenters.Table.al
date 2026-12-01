table 65001 "Research Sub-Centers"
{
    LookupPageId = "Research Sub-Center List";
    DrillDownPageId = "Research Sub-Center List";

    fields
    {
        field(1; Code; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Research Centre"; Code[50])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Department), "Research Center?" = const(true));
            DataClassification = ToBeClassified;
        }
        field(3; Name; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(4; Contact; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(5; Email; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(6; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; Code, "Research Centre")
        {
            Clustered = true;
        }
    }
}

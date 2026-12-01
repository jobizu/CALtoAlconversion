table 56063 "ICT Asset Category"
{
    LookupPageId = "ICT Category";
    DrillDownPageId = "ICT Category";

    fields
    {
        field(1; Code; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Name; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "FA Class Code"; Code[30])
        {
            TableRelation = "FA Class".Code;
            DataClassification = ToBeClassified;
        }
        field(4; "FA SubClass"; Code[30])
        {
            TableRelation = "FA Subclass".Code where("FA Class Code" = field("FA Class Code"));
            DataClassification = ToBeClassified;
        }
        field(5; Category; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Hardware,Software';
            OptionMembers = " ",Hardware,Software;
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

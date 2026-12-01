table 65036 "Project Research Objectives"
{

    fields
    {
        field(1; "Entry No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(2; "Project No"; Code[50])
        {
            TableRelation = Job."No.";
            DataClassification = ToBeClassified;
        }
        field(3; "Research Objective"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Research Program"; Code[100])
        {
            TableRelation = "Research Program";
            DataClassification = ToBeClassified;
        }
        field(5; "Project Area"; Code[50])
        {
            TableRelation = "Research Project Area" where("Research Program ID" = field("Research Program"));
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Entry No", "Project No")
        {
            Clustered = true;
        }
    }
}

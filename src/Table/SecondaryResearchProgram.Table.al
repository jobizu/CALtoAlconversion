table 65043 "Secondary Research Program"
{

    fields
    {
        field(1; "GFA No"; Code[50])
        {
            TableRelation = "Grant Funding Application"."Application No";
            DataClassification = ToBeClassified;
        }
        field(2; "Research Center"; Code[50])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Department), "Research Center?" = const(true));
            DataClassification = ToBeClassified;
        }
        field(3; "Research Program"; Code[100])
        {
            TableRelation = "Research Center Programs"."Program Code" where("Center Code" = field("Research Center"));
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "GFA No", "Research Center", "Research Program")
        {
            Clustered = true;
        }
    }
}

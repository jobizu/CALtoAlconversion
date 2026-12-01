table 65010 "Grants Setup"
{

    fields
    {
        field(1; "Primary Key"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Research Iinfrastructure Nos"; Code[30])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(3; "Research Output Nos"; Code[30])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(4; "Researcher Nos"; Code[30])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(5; "Grantor Nos"; Code[30])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(6; "Funding Opportunity Nos"; Code[30])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(7; "Primary Role"; Code[30])
        {
            TableRelation = "Research Team Roles";
            DataClassification = ToBeClassified;
        }
        field(8; "Grant Proposal Nos"; Code[30])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(9; "Grant Admin Nos"; Code[30])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(10; "Project Admin Nos"; Code[30])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(11; "Research Project Nos"; Code[30])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(12; "Project Contract Nos"; Code[30])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(13; "Email Notification Path"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }
}

table 65014 "Research Approval Committee"
{

    fields
    {
        field(1; "Contact  ID"; Code[50])
        {
            TableRelation = Contact;
            DataClassification = ToBeClassified;
        }
        field(2; Name; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Core Mandate"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "No of Research Submissions"; Decimal)
        {
        }
    }
    keys
    {
        key(Key1; "Contact  ID")
        {
            Clustered = true;
        }
    }
}

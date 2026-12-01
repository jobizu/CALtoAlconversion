table 65012 "Research Output Affiliations"
{
    LookupPageId = "Research Collaboration List";
    DrillDownPageId = "Research Collaboration List";

    fields
    {
        field(1; "Research Output ID"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Contact ID"; Code[50])
        {
            TableRelation = Contact;
            DataClassification = ToBeClassified;
        }
        field(3; "Affiliation Details"; Text[150])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Research Output ID", "Contact ID")
        {
            Clustered = true;
        }
    }
}

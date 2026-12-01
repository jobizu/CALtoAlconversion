table 65011 "Research Output Authorship"
{
    LookupPageId = "Research Authorship List";
    DrillDownPageId = "Research Authorship List";

    fields
    {
        field(1; "Research Output Id"; Code[30])
        {
            TableRelation = "Research Output Register";
            DataClassification = ToBeClassified;
        }
        field(2; "Author No"; Code[30])
        {
            TableRelation = Resource;
            DataClassification = ToBeClassified;
        }
        field(3; "Author Name"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Author Contribution(%)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Author Category"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Internal,External';
            OptionMembers = "Internal",External;
        }
    }
    keys
    {
        key(Key1; "Research Output Id", "Author No")
        {
            Clustered = true;
        }
    }
}

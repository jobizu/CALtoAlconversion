table 80006 "Organization Hierarchy"
{

    fields
    {
        field(1; Level; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Level 1,Level 2,Level 3,Level 4,Level 5';
            OptionMembers = " ","Level 1","Level 2","Level 3","Level 4","Level 5";
        }
        field(2; Description; Text[50])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; Level)
        {
            Clustered = true;
        }
    }
}

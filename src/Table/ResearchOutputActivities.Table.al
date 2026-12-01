table 65013 "Research Output Activities"
{
    LookupPageId = "Research Activities List";
    DrillDownPageId = "Research Activities List";

    fields
    {
        field(1; "Research Output ID"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Activity ID"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(3; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(6; Status; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Planned,Cancelled,Complete';
            OptionMembers = Planned,Cancelled,Complete;
        }
        field(7; Priority; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Low,Normal,High';
            OptionMembers = Low,Normal,High;
        }
    }
    keys
    {
        key(Key1; "Research Output ID", "Activity ID")
        {
            Clustered = true;
        }
    }
}

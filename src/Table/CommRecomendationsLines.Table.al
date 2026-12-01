table 55018 "Comm Recomendations  Lines"
{

    fields
    {
        field(1; Recommendation; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Action Owner"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Action Taken"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Date of the Meeting"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(5; Status; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Pending,Closed';
            OptionMembers = Pending,Closed;
        }
        field(6; Comments; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Date Closed"; Date)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; Recommendation)
        {
            Clustered = true;
        }
    }
}

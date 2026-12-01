table 80025 "Situational Analysis Lines"
{

    fields
    {
        field(1; "Matrix ID"; Code[30])
        {
            TableRelation = "Situational Analysis Matrix";
            DataClassification = ToBeClassified;
        }
        field(2; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(3; "Situational Analysis Model"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Entry Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Strength,Weakness,Opportunity,Threat';
            OptionMembers = Strength,Weakness,Opportunity,Threat;
        }
        field(5; Description; Text[255])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Primary Directorate"; Code[50])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Directorate));
            DataClassification = ToBeClassified;
        }
        field(7; "Primary Department"; Code[50])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Department));
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Matrix ID", "Line No")
        {
            Clustered = true;
        }
    }
}

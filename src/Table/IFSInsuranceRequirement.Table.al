table 70145 "IFS Insurance Requirement"
{

    fields
    {
        field(1; "IFS Code"; Code[30])
        {
            TableRelation = "Standard Purchase Code";
            DataClassification = ToBeClassified;
        }
        field(2; "Insurance Type"; Code[30])
        {
            TableRelation = "Insurance Type".Code;
            DataClassification = ToBeClassified;
        }
        field(3; "Policy Cover Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Third Party,Comprehensive';
            OptionMembers = "Third Party",Comprehensive;
        }
        field(4; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Minimum Policy Coverage (LCY)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "IFS Code")
        {
            Clustered = true;
        }
    }
}

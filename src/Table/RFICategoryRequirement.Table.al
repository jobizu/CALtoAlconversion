table 70083 "RFI Category Requirement"
{

    fields
    {
        field(1; "Category ID"; Code[30])
        {
            TableRelation = "Procurement Category".Code;
            DataClassification = ToBeClassified;
        }
        field(2; "Requirement Code"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(3; Description; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Requirement Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Mandatory,Supporting';
            OptionMembers = " ",Mandatory,Supporting;
        }
    }
    keys
    {
        key(Key1; "Category ID", "Requirement Code")
        {
            Clustered = true;
        }
    }
}

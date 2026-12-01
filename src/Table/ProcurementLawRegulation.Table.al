table 70096 "Procurement Law & Regulation"
{

    fields
    {
        field(1; Code; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Laws, Regulations,Policy,Procdere & Guidelines';
            OptionMembers = " ",Laws," Regulations",Policy,"Procdere & Guidelines";
        }
        field(3; Description; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "No. of Versions"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Current Version No"; Code[10])
        {
            TableRelation = "Proc Regulation Version"."Version Code";
            DataClassification = ToBeClassified;
        }
        field(6; Status; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Draft,Active,Blocked';
            OptionMembers = Draft,Active,Blocked;
        }
    }
    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
    }
}

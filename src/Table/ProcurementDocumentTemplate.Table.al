table 70064 "Procurement Document Template"
{
    Caption = 'Procurement Document Template';
    LookupPageId = "Procurement Document Template";
    DrillDownPageId = "Procurement Document Template";

    fields
    {
        field(1; "Template ID"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Procurement Type"; Code[30])
        {
            TableRelation = "Procurement Types".Code;
            DataClassification = ToBeClassified;
        }
        field(4; "Effective Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(5; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Template ID")
        {
            Clustered = true;
        }
    }
}

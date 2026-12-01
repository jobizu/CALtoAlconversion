table 65015 "GFO Approval Committee Entry"
{

    fields
    {
        field(1; "RAC ID"; Code[30])
        {
            TableRelation = "Research Approval Committee";
            DataClassification = ToBeClassified;
        }
        field(2; "Grant Funding Application Id"; Code[30])
        {
            TableRelation = "Grant Funding Application";
            DataClassification = ToBeClassified;
        }
        field(3; "Final Approval Verdict"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Approved,Rejected,Re-Submission';
            OptionMembers = Approved,Disapproved,"Re-Submission";
        }
        field(4; "Final Approval Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "External Document No"; Code[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'Refference No';
        }
        field(6; Comments; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Entry No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "RAC ID", "Entry No")
        {
            Clustered = true;
        }
    }
}

table 70207 "IFS Prebid Summary Note"
{

    fields
    {
        field(1; "Prebid Register ID"; Code[20])
        {
            TableRelation = "IFS Prebid Register".Code;
            DataClassification = ToBeClassified;
        }
        field(2; "Agenda Code"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Line No."; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(4; "Item Discussed"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Summary Notes"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Referenced Section of Tender"; Text[250])
        {
            DataClassification = ToBeClassified;
            Caption = 'Referenced Section of Tender Document';
            Description = 'Referenced Section of Tender Document';
        }
        field(7; "Referenced Clause of Tender"; Text[100])
        {
            DataClassification = ToBeClassified;
            Caption = 'Referenced Clause of Tender Document';
            Description = 'Referenced Clause of Tender Document';
        }
    }
    keys
    {
        key(Key1; "Prebid Register ID", "Agenda Code", "Line No.")
        {
            Clustered = true;
        }
    }
}

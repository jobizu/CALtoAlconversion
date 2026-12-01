table 56056 "ICT Helpdesk Global Parameters"
{
    LookupPageId = "ICT Helpdesk Setups";
    DrillDownPageId = "ICT Helpdesk Setups";

    fields
    {
        field(1; "Primary Key"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "User Feedback Duration"; DateFormula)
        {
            DataClassification = ToBeClassified;
            Description = '//Gives the user a time for a feedback before the issue is closed completely.';
        }
        field(3; "Assigned Issue Duration"; DateFormula)
        {
            DataClassification = ToBeClassified;
        }
        field(4; "ICT Email"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "ICT Issuance Voucher Nos."; Code[10])
        {
            TableRelation = "No. Series".Code;
            DataClassification = ToBeClassified;
        }
        field(6; "ICT Inventory Nos"; Code[10])
        {
            TableRelation = "No. Series".Code;
            DataClassification = ToBeClassified;
        }
        field(7; "Project Meeting Register Nos"; Code[10])
        {
            TableRelation = "No. Series".Code;
            DataClassification = ToBeClassified;
        }
        field(8; "ICT Project Nos"; Code[10])
        {
            TableRelation = "No. Series".Code;
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }
}

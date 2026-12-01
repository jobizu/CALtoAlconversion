table 70147 "IFS Required Document"
{

    fields
    {
        field(1; "Document No"; Code[20])
        {
            TableRelation = "Standard Purchase Code";
            DataClassification = ToBeClassified;
        }
        field(2; "Procurement Document Type ID"; Code[30])
        {
            TableRelation = "Procurement Document Type".Code;
            DataClassification = ToBeClassified;
            Description = 'Linked to Procurement Document Type table';
        }
        field(3; Description; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Track Certificate Expiry"; Boolean)
        {
            DataClassification = ToBeClassified;
            Description = 'Used to mark documents where expiry dates are important hence have to be tracked for each vendor as a compliance requirement during vendor prequalification/registratiand EOI processes. The field shall be updated on validation of the Procurement Document Type ID (System picks value from Procurement Document Type Table)';
        }
        field(5; "Requirement Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Mandatory,Optional';
            OptionMembers = " ",Mandatory,Optional;
        }
        field(6; "Special Group Requirement"; Boolean)
        {
            DataClassification = ToBeClassified;
            Description = 'All special group documents shall automatically update the Requirement Type field to OPTIONAL';
        }
        field(7; "Specialized Provider Req"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Specialized Provider Requirement';
            Description = 'All Contractor group documents shall automatically update the Requirement Type field to OPTIONAL';
        }
    }
    keys
    {
        key(Key1; "Document No", "Procurement Document Type ID", Description)
        {
            Clustered = true;
        }
    }
}

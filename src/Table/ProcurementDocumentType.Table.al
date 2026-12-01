table 70063 "Procurement Document Type"
{
    Caption = 'Procurement Document Type';
    LookupPageId = "Procurement Document Type";

    fields
    {
        field(1; Code; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Document Category"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Statutory,Regulatory,Accreditation/Professional,Supplier-Internal';
            OptionMembers = " ",Statutory,Regulatory,"Accreditation/Professional","Supplier-Internal";
        }
        field(4; "Track Certificate Expiry"; Boolean)
        {
            DataClassification = ToBeClassified;
            Description = 'Used to mark documents where expiry dates are important hence have to be tracked for each vendor as a compliance requirement during vendor registration and management';
        }
        field(5; "Document Class"; Option)
        {
            OptionCaption = 'Pre-Contract Stage,Contract Stage,Post-Contract/Transactional';
            OptionMembers = "Pre-Contract Stage","Contract Stage","Post-Contract/Transactional";
            Description = 'Used to classify Documents based on what stage they fall under the P2P cycle';
        }
        field(6; "Issuing Agency Code"; Code[20])
        {
            TableRelation = Contact;
            DataClassification = ToBeClassified;
        }
        field(7; "Local Verification URL"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(8; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Special Group Requirement"; Boolean)
        {
            DataClassification = ToBeClassified;
            Description = 'All special group documents shall automatically update the Requirement Type field to OPTIONAL';
        }
        field(10; "No. of Filed RFI-Response"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("RFI Response Filed Document" where("Procurement Document Type ID" = field(Code)));
            Caption = 'No. of Filed RFI-Response Records';
            Editable = false;
        }
        field(11; "No. of Filed Bid Response"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Bid Filed Document" where("Procurement Document Type ID" = field(Code)));
            Caption = 'No. of Filed Bid Response';
            Description = 'No. of Filed RFI-Response Records';
            Editable = false;
        }
        field(12; "No. of Filed Registration Rec"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Vendor Filed Reg Document" where("Procurement Document Type ID" = field(Code)));
            Caption = 'No. of Filed Registration Records';
            Editable = false;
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

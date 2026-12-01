table 70189 "Vendor Filed Reg Document"
{

    fields
    {
        field(1; "Vendor No"; Code[30])
        {
            TableRelation = Vendor;
            DataClassification = ToBeClassified;
        }
        field(2; "Entry No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(3; "Procurement Document Type ID"; Code[30])
        {
            TableRelation = "Procurement Document Type".Code;
            DataClassification = ToBeClassified;
            Description = 'Linked to Procurement Document Type table';
        }
        field(4; "Date Filed"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(5; Description; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Certificate No."; Code[30])
        {
            DataClassification = ToBeClassified;
            Caption = 'External Document/Certificate No.';
            Description = 'External Document/Certificate No.';
        }
        field(7; "Issue Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Expiry Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "File Name"; Text[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'Specialized Provider Requirement';
        }
        field(10; "File Type"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(11; "File Extension"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Procurement Process"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Registration,EOI Response,RFQ Response,ITT Response,Negotiations/Contract,Transactional';
            OptionMembers = " ",Registration,"EOI Response","RFQ Response","ITT Response","Negotiations/Contract",Transactional;
        }
    }
    keys
    {
        key(Key1; "Vendor No", "Entry No")
        {
            Clustered = true;
        }
    }
}

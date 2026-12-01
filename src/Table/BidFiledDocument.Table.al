table 70171 "Bid Filed Document"
{

    fields
    {
        field(1; "Entry No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(2; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Document Type';
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order,Store Requisition,Purchase Requisition,,,,,,IEC Materials';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","Store Requisition","Purchase Requisition"," ","  ","   ","    ","     ","IEC Materials";
        }
        field(3; "No."; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'No.';
        }
        field(4; "Date Filed"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Vendor No"; Code[30])
        {
            TableRelation = Vendor;
            DataClassification = ToBeClassified;
        }
        field(6; "Procurement Document Type ID"; Code[30])
        {
            TableRelation = "Procurement Document Type".Code;
            DataClassification = ToBeClassified;
            Description = 'Linked to Procurement Document Type table';
        }
        field(7; Description; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Certificate No."; Code[30])
        {
            DataClassification = ToBeClassified;
            Caption = 'External Document/Certificate No.';
            Description = 'External Document/Certificate No.';
        }
        field(9; "Issue Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Expiry Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "File Name"; Text[100])
        {
            DataClassification = ToBeClassified;
            Caption = 'Specialized Provider Requirement';
        }
        field(12; "File Type"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(13; "File Extension"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(14; "Procurement Process"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Registration,EOI Response,RFQ Response,ITT Response,Negotiations/Contract,Transactional';
            OptionMembers = " ",Registration,"EOI Response","RFQ Response","ITT Response","Negotiations/Contract",Transactional;
        }
        field(15; DocumentLink; Text[250])
        {
            ExtendedDatatype = URL;
            DataClassification = ToBeClassified;
        }
        field(16; "Evaluation Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Technical,Financial';
            OptionMembers = " ",Technical,Financial;
        }
    }
    keys
    {
        key(Key1; "Entry No", "Vendor No", "No.")
        {
            Clustered = true;
        }
    }
}

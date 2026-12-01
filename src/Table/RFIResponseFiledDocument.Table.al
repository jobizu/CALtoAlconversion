table 70089 "RFI Response Filed Document"
{

    fields
    {
        field(1; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',IFP Response,EOI Response';
            OptionMembers = " ","IFP Response","EOI Response";
        }
        field(2; "Document No"; Code[20])
        {
            TableRelation = "RFI Response"."Document No.";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                RFIResponse.RESET;
                RFIResponse.SETRANGE("Document No.","Document No");
                IF RFIResponse.FINDSET THEN BEGIN
                  "Vendor No":=RFIResponse."Vendor No.";
                  //"RFI Document No." := RFIResponse."RFI Document No.";

                  END;
            end;
        }
        field(3; "Entry No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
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
        field(6; "Procurement Document Type ID"; Code[100])
        {
            TableRelation = "Procurement Document Type".Code;
            DataClassification = ToBeClassified;
            Description = 'Linked to Procurement Document Type table';

            trigger OnValidate()
            begin
                ProcDocType.RESET;
                ProcDocType.SETRANGE(Code,"Procurement Document Type ID");
                IF ProcDocType.FINDSET THEN
                  "Document Description":=ProcDocType.Description
            end;
        }
        field(7; "Document Description"; Text[250])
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
        field(11; "File Name"; Text[750])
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
            OptionCaption = ',Registration,Prequalification,EOI Response,RFQ Response,ITT Response,Negotiations/Contract,Transactional';
            OptionMembers = " ",Registration,Prequalification,"EOI Response","RFQ Response","ITT Response","Negotiations/Contract",Transactional;
        }
        field(15; "Document Link"; Text[750])
        {
            ExtendedDatatype = URL;
            DataClassification = ToBeClassified;
        }
        field(16; "RFI Document No."; Code[30])
        {
            TableRelation = "Request For Information".Code;
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Document Type", "Document No", "Entry No")
        {
            Clustered = true;
        }
    }

    var
        RFIResponse: Record "RFI Response";
        ProcDocType: Record "Procurement Document Type";
}

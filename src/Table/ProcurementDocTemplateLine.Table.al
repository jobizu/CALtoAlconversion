table 70065 "Procurement Doc Template Line"
{
    Caption = 'Procurement Document Template Line';
    LookupPageId = "Procurement Doc Template Line";
    DrillDownPageId = "Procurement Doc Template Line";

    fields
    {
        field(1; "Template ID"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Procurement Process"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Registration,Prequalification,EOI Response,RFQ Response,ITT Response,Contract Issuance,Transactional';
            OptionMembers = " ",Registration,Prequalification,"EOI Response","RFQ Response","ITT Response","Contract Issuance",Transactional;
        }
        field(3; "Procurement Document Type"; Code[30])
        {
            TableRelation = "Procurement Document Type".Code;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                ProcDocType.RESET;
                ProcDocType.SETRANGE(Code,"Procurement Document Type");
                IF ProcDocType.FINDSET THEN BEGIN
                  Description:=ProcDocType.Description;
                  END;
            end;
        }
        field(4; Description; Text[250])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(5; "Requirement Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Mandatory,Optional';
            OptionMembers = " ",Mandatory,Optional;
        }
    }
    keys
    {
        key(Key1; "Template ID", "Procurement Process", "Procurement Document Type")
        {
            Clustered = true;
        }
    }

    var
        ProcDocType: Record "Procurement Document Type";
}

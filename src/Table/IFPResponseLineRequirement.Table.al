table 70193 "IFP Response Line Requirement"
{

    fields
    {
        field(1; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'IFP Response,EOI Response';
            OptionMembers = "IFP Response","EOI Response";
        }
        field(2; "Document No."; Code[20])
        {
            TableRelation = "RFI Response"."Document No.";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                RFIResp.RESET;
                RFIResp.SETRANGE("Document No.","Document No.");
                IF RFIResp.FINDSET THEN BEGIN
                  "RFI Document No.":=RFIResp."RFI Document No.";
                  END;
            end;
        }
        field(3; "Procurement Category"; Code[50])
        {
            TableRelation = "RFI Prequalification Category"."Prequalification Category ID" where("Document No" = field("RFI Document No."));
            DataClassification = ToBeClassified;
            Description = 'Linked to RFI Prequalification Category Table. When the procurement category is selcted, the system shall validate the Procurement Category Description, Special Group Reservation, Unique Category Requirement, Restricted Responsibility Center ID, Prequalification Start Date and Prequalification ENd Date fields in the RFI Response Line table';
        }
        field(4; "Entry No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(5; "Requirement Code"; Code[40])
        {
            TableRelation = "RFI Category Requirement"."Requirement Code";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                RFIReq.RESET;
                RFIReq.SETRANGE("Requirement Code","Requirement Code");
                IF RFIReq.FINDSET THEN BEGIN
                  Description:=RFIReq.Description;
                  END;
            end;
        }
        field(6; Description; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Requirement Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Mandatory,Supporting';
            OptionMembers = " ",Mandatory,Supporting;
        }
        field(8; "RFI Document No."; Code[30])
        {
            TableRelation = "Request For Information".Code;
            DataClassification = ToBeClassified;
        }
        field(9; "Meets Requirement"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Proof of compliance summary"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Document Type", "Document No.", "Procurement Category")
        {
            Clustered = true;
        }
    }

    var
        PrequalificationCategory: Record "RFI Prequalification Category";
        RFIResp: Record "RFI Response";
        RFIReq: Record "RFI Category Requirement";
}

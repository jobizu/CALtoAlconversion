table 70170 "Bid Insurance"
{

    fields
    {
        field(1; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Document Type';
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order,Store Requisition,Purchase Requisition,,,,,,IEC Materials';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","Store Requisition","Purchase Requisition"," ","  ","   ","    ","     ","IEC Materials";
        }
        field(2; "No."; Code[20])
        {
            TableRelation = "Purchase Header"."No.";
            DataClassification = ToBeClassified;
            Caption = 'Entry No.';
        }
        field(3; "Insurance Type"; Code[20])
        {
            TableRelation = "Insurance Type".Code;
            DataClassification = ToBeClassified;
            Caption = 'Insurance Type';
            Description = 'Submitted Bid Security Form/Type';
        }
        field(4; "Policy Cover Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Third Party,Comprehensive';
            OptionMembers = "Third Party",Comprehensive;
        }
        field(5; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Policy Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Policy Expiry Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Issuer Insurance Name"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Insurance Address"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Policy No."; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Policy Coverage (LCY)"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Bid Security Validity Expiry Date';
            Description = 'Bid Security Validity Expiry Date';
        }
    }
    keys
    {
        key(Key1; "Document Type", "No.", "Insurance Type")
        {
            Clustered = true;
        }
    }
}

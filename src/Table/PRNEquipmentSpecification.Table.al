table 70202 "PRN Equipment Specification"
{

    fields
    {
        field(1; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order,Store Requisition,Purchase Requisition,,,,,,IEC Materials';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","Store Requisition","Purchase Requisition"," ","  ","   ","    ","     ","IEC Materials";
        }
        field(2; "Document No."; Code[50])
        {
            TableRelation = "Purchase Header"."No.";
            DataClassification = ToBeClassified;
        }
        field(3; "Equipment Type"; Code[60])
        {
            TableRelation = "Works Equipment Type".Code;
            DataClassification = ToBeClassified;
        }
        field(4; Category; Code[50])
        {
            TableRelation = "Works Equipment Category".Code;
            DataClassification = ToBeClassified;
        }
        field(5; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Minimum Required Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(7; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Document Type", "Document No.", "Equipment Type")
        {
            Clustered = true;
        }
    }
}

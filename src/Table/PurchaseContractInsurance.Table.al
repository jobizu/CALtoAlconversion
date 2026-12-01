table 70218 "Purchase Contract Insurance"
{

    fields
    {
        field(1; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order,Store Requisition,Purchase Requisition,,,,,,IEC Materials';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","Store Requisition","Purchase Requisition"," ","  ","   ","    ","     ","IEC Materials";
        }
        field(2; "No."; Code[20])
        {
            TableRelation = "Purchase Header"."No." where("Document Type" = const("Blanket Order"));
            DataClassification = ToBeClassified;
        }
        field(3; "Insurance Type"; Code[50])
        {
            TableRelation = "Insurance Type".Code;
            DataClassification = ToBeClassified;
        }
        field(4; "Policy Cover Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Third Party,Comprehensive';
            OptionMembers = " ","Third Party",Comprehensive;
        }
        field(5; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Policy Coverage (LCY)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Policy ID"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Insurance Company"; Text[30])
        {
            DataClassification = ToBeClassified;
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

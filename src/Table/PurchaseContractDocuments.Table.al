table 70214 "Purchase Contract Documents"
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
            DataClassification = ToBeClassified;
        }
        field(3; "Document Type ID"; Code[30])
        {
            TableRelation = "Procurement Doc Template Line"."Procurement Document Type" where("Procurement Process" = filter("Contract Issuance"));
            DataClassification = ToBeClassified;
        }
        field(4; Description; Text[80])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Document Type", "No.", "Document Type ID")
        {
            Clustered = true;
        }
    }
}

table 70219 "Purchase Contract Payment Term"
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
        field(3; "Instalment Code"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Payment Certificate Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Advance,Interim,Final';
            OptionMembers = " ",Advance,Interim,Final;
        }
        field(5; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Payment %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;
        }
        field(7; "Currency Code"; Code[20])
        {
            TableRelation = Currency.Code;
            DataClassification = ToBeClassified;
        }
        field(8; "Planned Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Planned Amount (LCY)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Paid Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Paid Amount (LCY)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Document Type", "No.", "Instalment Code")
        {
            Clustered = true;
        }
    }
}

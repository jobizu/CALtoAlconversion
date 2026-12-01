table 70167 "Bid Equipment Compliance"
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
        field(3; "Equipment Type Code"; Code[60])
        {
            TableRelation = "Works Equipment Type".Code;
            DataClassification = ToBeClassified;
        }
        field(4; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Total No. of Equipment"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'Un-editable field that sums up the number of equipment defined on the Bid Equipment Ownership Table';
            Editable = false;
        }
        field(6; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Requirement Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Mandatory,Optional';
            OptionMembers = Mandatory,Optional;
        }
        field(8; "Minimum Required Quantity"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Actual Owned Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Actual Leased Equipment"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Total Owned/Leased Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Compliance Check"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Equipment Counter"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Document Type", "No.", "Equipment Type Code", "Equipment Counter")
        {
            Clustered = true;
        }
    }
}

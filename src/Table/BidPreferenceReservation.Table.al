table 70210 "Bid Preference & Reservation"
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
        field(2; "Document No."; Code[20])
        {
            TableRelation = "Purchase Header"."No.";
            DataClassification = ToBeClassified;
            Caption = 'Document No';
        }
        field(3; "Vendor No."; Code[20])
        {
            TableRelation = Vendor;
            DataClassification = ToBeClassified;
            Caption = 'Vendor No.';
        }
        field(4; "AGPO Certificate No"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Registered Special Group"; Code[30])
        {
            TableRelation = "Special Vendor Category".Code;
            DataClassification = ToBeClassified;
        }
        field(6; "Products/Service Category"; Text[80])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Certificate Effective Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Certificate Expiry Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Certifying Agency"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(10; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Entry No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Document Type", "Entry No", "Vendor No.")
        {
            Clustered = true;
        }
    }
}

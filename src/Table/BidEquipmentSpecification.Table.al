table 70168 "Bid Equipment Specification"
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
            Caption = 'No';
        }
        field(3; "Equipment Type Code"; Code[60])
        {
            TableRelation = "Works Equipment Type".Code;
            DataClassification = ToBeClassified;
        }
        field(4; "Entry No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(5; "Ownership Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Owned,Leased,Purchase Proposal';
            OptionMembers = " ",Owned,Leased,"Purchase Proposal";
        }
        field(6; "Equipment Serial"; Code[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'Equipment Serial/Registration No.';
            Description = 'Equipment Serial/Registration No.';
        }
        field(7; "Equipment Usability Code"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Excellent,Good,Fair,Beyond  Useful Life';
            OptionMembers = " ",Excellent,Good,Fair,"Beyond  Useful Life";
        }
        field(8; "Equipment Condition Code"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',New Eqpm,Reconditioned Eqpm,Serviced Eqpm';
            OptionMembers = " ","New Eqpm","Reconditioned Eqpm","Serviced Eqpm";
        }
        field(9; "Qty of Equipment"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = true;
        }
        field(10; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(11; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Years of Previous Use"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Document Type", "No.", "Equipment Type Code")
        {
            Clustered = true;
        }
    }
}

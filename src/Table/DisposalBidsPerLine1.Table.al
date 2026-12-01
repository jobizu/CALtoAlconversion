table 70050 "Disposal Bids Per Line 1"
{
    LookupPageId = "Quotation Bids Per vendor";
    DrillDownPageId = "Quotation Bids Per vendor";

    fields
    {
        field(1; "Disposal No"; Code[50])
        {
            TableRelation = "Procurement Request";
            DataClassification = ToBeClassified;
        }
        field(2; "Document No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(3; Type; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Non Stock Item,Item,G/L Account,Fixed Asset';
            OptionMembers = " ","Non Stock Item",Item,"G/L Account","Fixed Asset";
        }
        field(4; No; Code[20])
        {
            TableRelation = if (Type = const("Non Stock Item")) "G/L Account" else if (Type = const(Item)) Item else if (Type = const("Fixed Asset")) "Fixed Asset";
            DataClassification = ToBeClassified;
        }
        field(5; Description; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(6; Quantity; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(7; Amount; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(8; Award; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(9; Customer; Code[30])
        {
            TableRelation = Customer;
            DataClassification = ToBeClassified;
        }
        field(10; "Quoted Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Disposal No", "Document No.")
        {
            Clustered = true;
        }
    }

    var
        ReqHeader: Record "Requisition Header1";
        ProcurementPlan: Record "Procurement Header";
        RFQHDR: Record "Requisition Header1";
}

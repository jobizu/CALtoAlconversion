tableextension 50019 "General Ledger Setup Ext" extends "General Ledger Setup"
{
    fields
    {
        field(50146; "Bank Balances"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Bank Account Ledger Entry"."Amount (LCY)" where("Global Dimension 1 Code" = field("Global Dimension 1 Filter"), "Global Dimension 2 Code" = field("Global Dimension 2 Filter"), "Posting Date" = field("Date Filter")));
            Caption = 'Bank Balances';
            Editable = false;
            AutoFormatType = 1;
        }
        field(50147; "Pending L.O.P"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Purchase Line"."Outstanding Amount (LCY)" where("Shortcut Dimension 1 Code" = field("Global Dimension 1 Filter"), "Shortcut Dimension 2 Code" = field("Global Dimension 2 Filter"), "Expected Receipt Date" = field("Date Filter"), Amount = filter(<> 0), "Document Type" = filter(<> Quote)));
        }
        field(50148; "Current Budget"; Code[20])
        {
            TableRelation = "G/L Budget Name".Name;
        }
        field(59002; "Service Nos."; Code[10])
        {
            TableRelation = "No. Series";
            Caption = 'Service Nos.';
        }
        field(59003; "File Movement Nos"; Code[30])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(59004; "DMS Link"; Text[70])
        {
            DataClassification = ToBeClassified;
        }
        field(59005; "File Creation Nos"; Code[30])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
    }
}

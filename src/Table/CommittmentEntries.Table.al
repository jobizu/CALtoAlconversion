table 57007 "Committment Entries"
{

    fields
    {
        field(1; "Commitment No"; Code[20])
        {

            trigger OnValidate()
            begin
                /*
                IF "Commitment No" <> xRec."Commitment No" THEN BEGIN
                    GenLedgerSetup.GET();
                    NoSeriesMgt.TestManual( GenLedgerSetup."Commitment No");
                     "Commitment No" := '';
                END;
                 */
            end;
        }
        field(2; "Commitment Date"; Date)
        {
        }
        field(3; "Commitment Type"; Option)
        {
            OptionMembers = Committed,Reversal;
        }
        field(4; Account; Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(5; "Committed Amount"; Decimal)
        {
        }
        field(6; User; Code[50])
        {
        }
        field(7; "Document No"; Code[20])
        {
        }
        field(8; InvoiceNo; Code[20])
        {
        }
        field(9; "No. Series"; Code[10])
        {
            TableRelation = "No. Series";
            Caption = 'No. Series';
            Editable = false;
        }
        field(10; No; Code[20])
        {
        }
        field(11; "Entry No"; Integer)
        {
            AutoIncrement = false;
        }
        field(12; "Global Dimension 1"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            CaptionClass = '1,1,1';
        }
        field(13; "Global Dimension 2"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            CaptionClass = '1,1,2';
        }
        field(14; "Line No."; Integer)
        {
        }
        field(15; "Account No."; Code[20])
        {
            TableRelation = if ("Account Type" = const("G/L Account")) "G/L Account" else if ("Account Type" = const(Customer)) Customer else if ("Account Type" = const(Vendor)) Vendor else if ("Account Type" = const("Fixed Asset")) "Fixed Asset";
        }
        field(16; "Account Name"; Text[100])
        {
        }
        field(17; Description; Text[250])
        {
        }
        field(18; "Account Type"; Option)
        {
            OptionCaption = 'G/L Account,Customer,Vendor,Bank Account,Fixed Asset';
            OptionMembers = "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset";
        }
        field(19; "Uncommittment Date"; Date)
        {
        }
    }
    keys
    {
        key(Key1; "Entry No")
        {
            SumIndexFields = "Committed Amount";
            Clustered = true;
        }
        key(Key2; "Commitment No", "Commitment Type", No)
        {
            SumIndexFields = "Committed Amount";
        }
        key(Key3; "Document No", "Commitment Type")
        {
            SumIndexFields = "Committed Amount";
        }
        key(Key4; Account, "Commitment Date", "Global Dimension 1", "Global Dimension 2")
        {
            SumIndexFields = "Committed Amount";
        }
        key(Key5; No, "Commitment Date")
        {
            SumIndexFields = "Committed Amount";
        }
    }
}

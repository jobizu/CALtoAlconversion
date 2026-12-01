table 70013 "Commitment Entries1"
{
    LookupPageId = "Commitment Entries";
    DrillDownPageId = "Commitment Entries";

    fields
    {
        field(1; "Entry No"; Integer)
        {
        }
        field(2; "Commitment Date"; Date)
        {
        }
        field(3; "Document No."; Code[20])
        {
        }
        field(4; Amount; Decimal)
        {
        }
        field(5; "Budget Line"; Code[10])
        {
        }
        field(6; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            Caption = 'Department';
            CaptionClass = '1,1,1';
        }
        field(7; "Commitment Type"; Option)
        {
            OptionMembers = " ",LPO,LSO,IMPREST;
        }
        field(8; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            Caption = 'Department';
            CaptionClass = '1,1,2';
        }
        field(9; "Budget Year"; Code[10])
        {
            TableRelation = "G/L Budget Name";
        }
        field(10; "User ID"; Code[50])
        {
        }
        field(11; "Time Stamp"; Time)
        {
        }
        field(12; Description; Text[150])
        {
        }
        field(13; "Commitment No"; Code[20])
        {
        }
        field(15; Type; Option)
        {
            OptionMembers = Committed,Reversal;
        }
        field(16; GLAccount; Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(18; InvoiceNo; Code[20])
        {
        }
        field(19; "No. Series"; Code[10])
        {
            TableRelation = "No. Series";
            Caption = 'No. Series';
            Editable = false;
        }
        field(20; No; Code[20])
        {
        }
        field(24; "Line No."; Integer)
        {
        }
        field(25; "Account No."; Code[20])
        {
            TableRelation = if ("Account Type" = const("G/L Account")) "G/L Account" else if ("Account Type" = const(Customer)) Customer else if ("Account Type" = const(Vendor)) Vendor else if ("Account Type" = const("Fixed Asset")) "Fixed Asset";
        }
        field(26; "Account Name"; Text[100])
        {
        }
        field(28; "Account Type"; Option)
        {
            OptionCaption = 'G/L Account,Customer,Vendor,Bank Account,Fixed Asset,IC Partner,Employee';
            OptionMembers = "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Employee;
        }
        field(29; "Uncommittment Date"; Date)
        {
        }
        field(30; "Vote Item"; Code[50])
        {
        }
        field(31; "PE Admin Code"; Code[50])
        {
        }
        field(32; "Procurement Plan"; Code[50])
        {
        }
        field(33; Created; Boolean)
        {
        }
        field(34; "Source Type"; Option)
        {
            Caption = 'Type';
            OptionCaption = ' ,G/L Account,Item,,Fixed Asset,Charge (Item)';
            OptionMembers = " ","G/L Account",Item,"  ","Fixed Asset","Charge (Item)";
        }
        field(35; "Unit Cost"; Decimal)
        {
        }
        field(36; Quantity; Integer)
        {
        }
        field(37; "Remaining Quanity"; Integer)
        {
        }
        field(38; "Item Budget Entry"; Boolean)
        {
        }
        field(39; "BD Test280617"; Boolean)
        {
        }
        field(40; "Last Entry"; Boolean)
        {
        }
        field(41; "Remaining in Batch"; Integer)
        {
        }
        field(50001; Quantity_; Decimal)
        {
        }
        field(50002; "Posted?"; Boolean)
        {
            FieldClass = FlowField;
            CalcFormula = exist("Item Ledger Entry" where("Item No." = field("Procurement Plan"), "Posting Date" = field("Commitment Date"), Positive = const(true), "Invoiced Quantity" = field(Quantity_)));
        }
        field(50003; "Purchase Posted"; Boolean)
        {
        }
        field(50004; Job; Code[50])
        {
            TableRelation = Job;
            DataClassification = ToBeClassified;
        }
        field(50005; "Job Task No"; Code[50])
        {
            TableRelation = "Job Task"."Job Task No." where("Job No." = field(Job));
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Entry No")
        {
            Clustered = true;
        }
        key(Key2; "Budget Line", "Global Dimension 1 Code", "Global Dimension 2 Code", "Commitment Date", "Budget Year")
        {
            SumIndexFields = Amount;
        }
        key(Key3; "Procurement Plan", "Commitment Date")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Entry No", "Document No.", "Remaining in Batch")
        {
        }
    }
}

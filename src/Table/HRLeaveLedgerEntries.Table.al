table 69215 "HR Leave Ledger Entries"
{
    Caption = 'Leave Ledger Entry';
    LookupPageId = "Hr Leave Ledger Entries";
    DrillDownPageId = "Hr Leave Ledger Entries";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; "Leave Period"; Code[20])
        {
            Caption = 'Leave Period';
        }
        field(3; Closed; Boolean)
        {
            Caption = 'Closed';
        }
        field(4; "Staff No."; Code[20])
        {
            Caption = 'Staff No.';
        }
        field(5; "Staff Name"; Text[70])
        {
            Caption = 'Staff Name';
        }
        field(6; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(7; "Leave Entry Type"; Option)
        {
            Caption = 'Leave Entry Type';
            OptionCaption = 'Positive,Negative,Reimbursement';
            OptionMembers = Positive,Negative,Reimbursement;
        }
        field(8; "Leave Approval Date"; Date)
        {
            Caption = 'Leave Approval Date';
        }
        field(9; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(10; "External Document No."; Code[20])
        {
            Caption = 'External Document No.';
        }
        field(11; "Job ID"; Code[100])
        {
            // BC29: Table 'Missing Table 0' is missing
            // TableRelation = "Missing Table 0".Field4;
        }
        field(12; "Job Group"; Code[20])
        {
            TableRelation = "Company Jobs".Grade;
        }
        field(13; "Contract Type"; Code[20])
        {
        }
        field(14; "No. of days"; Decimal)
        {
            Caption = 'No. of days';
            AutoFormatType = 1;
        }
        field(15; "Leave Start Date"; Date)
        {
        }
        field(16; "Leave Posting Description"; Text[50])
        {
            Caption = 'Leave Posting Description';
        }
        field(17; "Leave End Date"; Date)
        {
        }
        field(18; "Leave Return Date"; Date)
        {
        }
        field(20; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            Caption = 'Global Dimension 1 Code';
            CaptionClass = '1,1,1';
        }
        field(21; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            Caption = 'Global Dimension 2 Code';
            CaptionClass = '1,1,2';
        }
        field(22; "Location Code"; Code[10])
        {
            TableRelation = Location where("Use As In-Transit" = const(false));
            Caption = 'Location Code';
        }
        field(23; "User ID"; Code[50])
        {
            TableRelation = User;
            TestTableRelation = false;
            Caption = 'User ID';

            trigger OnLookup()
            var
                LoginMgt: Codeunit "User Management";
            begin
                BC14Compatibility.LookupUserID("User ID");
            end;
        }
        field(24; "Source Code"; Code[10])
        {
            TableRelation = "Source Code";
            Caption = 'Source Code';
        }
        field(25; "Journal Batch Name"; Code[10])
        {
            Caption = 'Journal Batch Name';
        }
        field(26; "Reason Code"; Code[10])
        {
            TableRelation = "Reason Code";
            Caption = 'Reason Code';
        }
        field(27; "Index Entry"; Boolean)
        {
            Caption = 'Index Entry';
        }
        field(28; "No. Series"; Code[10])
        {
            TableRelation = "No. Series";
            Caption = 'No. Series';
        }
        field(29; "Leave Recalled No."; Code[20])
        {
            // BC29: The option value '7' is not defined on field 'Status'.
            // TableRelation = "HR Leave Application"."Application Code" where("Employee No" = field("Staff No."), Status = const(7));
            Caption = 'Leave Application No.';
        }
        field(30; "Leave Type"; Code[20])
        {
            TableRelation = "HR Leave Types".Code;
        }
        field(31; "Current Period"; Boolean)
        {
        }
        field(480; "Dimension Set ID"; Integer)
        {
            TableRelation = "Dimension Set Entry";
            Caption = 'Dimension Set ID';
            Editable = false;

            trigger OnLookup()
            begin
                ShowDimensions;
            end;
        }
        field(481; BF; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Leave Period", "Posting Date")
        {
            SumIndexFields = "No. of days";
        }
        key(Key3; "Leave Period", Closed, "Posting Date")
        {
            SumIndexFields = "No. of days";
        }
        key(Key4; "Staff No.", "Leave Period", Closed, "Posting Date")
        {
            SumIndexFields = "No. of days";
        }
        key(Key5; "Staff No.", Closed, "Posting Date")
        {
        }
        key(Key6; "Posting Date", "Leave Entry Type", "Staff No.")
        {
            SumIndexFields = "No. of days";
        }
        key(Key7; "Staff No.")
        {
            SumIndexFields = "No. of days";
        }
        key(Key8; "Leave Entry Type", "Staff No.", "Leave Type", Closed)
        {
            SumIndexFields = "No. of days";
        }
        key(Key9; "Leave Entry Type", "Staff No.", Closed)
        {
            Enabled = false;
            SumIndexFields = "No. of days";
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Entry No.", "Leave Period", "Staff No.", "Staff Name", "Posting Date")
        {
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
        DimMgt: Codeunit DimensionManagement;

    procedure ShowDimensions()
    begin
        DimMgt.ShowDimensionSet("Dimension Set ID",STRSUBSTNO('%1 %2',TABLECAPTION,"Entry No."));
    end;
}

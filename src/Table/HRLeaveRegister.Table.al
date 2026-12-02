table 69211 "HR Leave Register"
{
    Caption = 'Leave Register';

    fields
    {
        field(1; "No."; Integer)
        {
            Caption = 'No.';
        }
        field(2; "From Entry No."; Integer)
        {
            // BC29: Table 'Missing Table 39003920' is missing
            // TableRelation = "Missing Table 39003920";
            Caption = 'From Entry No.';
        }
        field(3; "To Entry No."; Integer)
        {
            // BC29: Table 'Missing Table 39003920' is missing
            // TableRelation = "Missing Table 39003920";
            Caption = 'To Entry No.';
        }
        field(4; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
        }
        field(5; "Source Code"; Code[20])
        {
            TableRelation = "Source Code";
            Caption = 'Source Code';
        }
        field(6; "User ID"; Code[50])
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
        field(7; "Journal Batch Name"; Code[20])
        {
            Caption = 'Journal Batch Name';
        }
    }
    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Creation Date")
        {
        }
        key(Key3; "Source Code", "Journal Batch Name", "Creation Date")
        {
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
}

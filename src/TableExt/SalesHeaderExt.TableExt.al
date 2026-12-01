tableextension 50008 "Sales Header Ext" extends "Sales Header"
{
    fields
    {
        field(50020; "Shortcut Dimension 3 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3));
            Caption = 'Shorstcut Dimension 3 Code';
            CaptionClass = '1,1,3';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(3,"Shortcut Dimension 3 Code");
            end;
        }
        field(50021; "Shortcut Dimension 4 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(4));
            Caption = 'Shortcut Dimension 4 Code';
            CaptionClass = '1,1,4';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(4,"Shortcut Dimension 4 Code");
            end;
        }
        field(50022; "Shortcut Dimension 5 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(5));
            Caption = 'Shortcut Dimension 5 Code';
            CaptionClass = '1,1,5';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(5,"Shortcut Dimension 5 Code");
            end;
        }
        field(50023; Cancelled; Boolean)
        {
        }
        field(50024; "Cancelled By"; Code[20])
        {
        }
        field(50025; "Cancelled Date"; Date)
        {
        }
        field(50026; "Created By"; Code[20])
        {
        }
        field(50027; "Created Date Time"; DateTime)
        {
        }
        field(50028; Type; Option)
        {
            OptionCaption = 'Normal,Authentication Device';
            OptionMembers = Normal,"Authentication Device";
        }
    }
}

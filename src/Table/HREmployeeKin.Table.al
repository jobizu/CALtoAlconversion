table 69245 "HR Employee Kin"
{
    Caption = 'Employee Relative';

    fields
    {
        field(1; "Employee Code"; Code[20])
        {
            TableRelation = Employee."No.";
            NotBlank = true;
        }
        field(2; Relationship; Code[20])
        {
            TableRelation = "HR Lookup Values".Code where(Type = const("Next of Kin"));
            NotBlank = true;
        }
        field(3; SurName; Text[50])
        {
            NotBlank = true;
        }
        field(4; "Other Names"; Text[100])
        {
            NotBlank = true;
        }
        field(5; "ID No/Passport No"; Text[50])
        {
        }
        field(6; "Date Of Birth"; Date)
        {
        }
        field(7; Occupation; Text[100])
        {
        }
        field(8; Address; Text[250])
        {
        }
        field(9; "Office Tel No"; Text[100])
        {
        }
        field(10; "Home Tel No"; Text[50])
        {
        }
        field(12; Type; Option)
        {
            OptionMembers = "Next of Kin",Beneficiary;
        }
        field(13; "Line No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'Line No.';
        }
        field(14; Comment; Boolean)
        {
            FieldClass = FlowField;
            CalcFormula = exist("Human Resource Comment Line" where("Table Name" = const("Employee Relative"), "No." = field("Employee Code"), "Table Line No." = field("Line No.")));
            Caption = 'Comment';
            Editable = false;
        }
        field(50000; "E-mail"; Text[60])
        {
        }
    }
    keys
    {
        key(Key1; "Employee Code", Type, Relationship, SurName, "Other Names", "Line No.")
        {
            Clustered = true;
        }
    }

    trigger OnDelete()
    var
        HRCommentLine: Record "Human Resource Comment Line";
    begin
        /*HRCommentLine.SETRANGE("Table Name",HRCommentLine."Table Name"::"Employee Relative");
        HRCommentLine.SETRANGE("No.","Employee Code");
        HRCommentLine.DELETEALL;
        */
    end;
}

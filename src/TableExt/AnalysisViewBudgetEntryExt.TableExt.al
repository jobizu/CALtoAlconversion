tableextension 50052 "Analysis View Budget Entry Ext" extends "Analysis View Budget Entry"
{
    fields
    {
        field(50000; Description; Text[150])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("G/L Entry".Description where("Entry No." = field("Entry No.")));
        }
        field(50001; "Document No."; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("G/L Entry"."Document No." where("Entry No." = field("Entry No.")));
        }
        field(50002; "External Document No."; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("G/L Entry"."External Document No." where("Entry No." = field("Entry No.")));
        }
        field(50003; "G/L Account"; Text[50])
        {
        }
        field(50004; "Dimension 1 Value Name"; Text[50])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Dimension Value".Name where(Code = field("Dimension 1 Value Code")));
            Caption = 'Dimension 1 Value Code';
            CaptionClass = GetCaptionClass(1);
        }
        field(50005; "Dimension 2 Value Name"; Text[50])
        {
            Caption = 'Dimension 2 Value Code';
            CaptionClass = GetCaptionClass(2);
        }
        field(50006; "Dimension 3 Value Name"; Text[50])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Dimension Value".Name where(Code = field("Dimension 3 Value Code")));
            Caption = 'Dimension 3 Value Code';
            CaptionClass = GetCaptionClass(3);
        }
        field(50007; "Dimension 4 Value Name"; Text[50])
        {
            Caption = 'Dimension 4 Value Code';
            CaptionClass = GetCaptionClass(4);
        }
    }
}

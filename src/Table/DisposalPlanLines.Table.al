table 70044 "Disposal Plan Lines"
{
    LookupPageId = "Disposal Plan Lines";
    DrillDownPageId = "Disposal Plan Lines";

    fields
    {
        field(1; "Disposal header"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Line No."; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(3; Type; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Fixed Asset,Item';
            OptionMembers = "Fixed Asset",Item;
        }
        field(4; "Item No."; Code[20])
        {
            TableRelation = if (Type = const(Item)) Item else if (Type = const("Fixed Asset")) "Fixed Asset";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Item.RESET;
                Item.SETRANGE("No.","Item No.");
                IF Item.FINDSET THEN
                  "Description of Item":=Item.Description;

                FA.RESET;
                FA.SETRANGE("No.","Item No.");
                IF FA.FINDSET THEN
                  "Description of Item":=FA.Description
            end;
        }
        field(5; "Description of Item"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Unit of Issue"; Code[10])
        {
            TableRelation = "Unit of Measure";
            DataClassification = ToBeClassified;
        }
        field(7; Quantity; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Date Of Purchase"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Purchase Unit Price"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Total Purchase Price"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "General Condition"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Disposal committee Recommend"; Text[250])
        {
            TableRelation = "Tender Commitee Appointment1"."Committee Name";
            DataClassification = ToBeClassified;
        }
        field(13; "Estimated current value"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(14; "Accounting Officer Decision"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Disposal Type"; Code[20])
        {
            TableRelation = "Disposal Types".Code where(Blocked = const(false));
            DataClassification = ToBeClassified;
        }
        field(16; "Disposal Methods"; Text[50])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Disposal Types".Description where(Code = field("Disposal Type")));
        }
    }
    keys
    {
        key(Key1; "Disposal header", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Description of Item")
        {
        }
    }

    var
        Item: Record Item;
        FA: Record "Fixed Asset";
}

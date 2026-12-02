table 72011 Constituency
{
    // BC29: Page 'Missing Page 72009' is missing
    // LookupPageId = "Missing Page 72009";
    // BC29: Page 'Missing Page 72009' is missing
    // DrillDownPageId = "Missing Page 72009";

    fields
    {
        field(1; Code; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "County Code"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Region Code"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "No. of Road Links"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Road Inventory" where("Primary Region ID" = field(Code)));
            Editable = false;
        }
        field(6; "Total Road Network Length (Km)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Road Inventory"."Gazetted Road Length (KMs)" where("Primary Region ID" = field(Code)));
            Editable = false;
        }
        field(7; "Paved Road Length (Km)"; Decimal)
        {
            FieldClass = Normal;
            Editable = false;
        }
        field(8; "Paved Road Length %"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(9; "Unpaved Road Length %"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 10 : 10;
            Editable = false;
        }
        field(10; "No. of Planned Road Projects"; Integer)
        {
            FieldClass = Normal;
            Editable = false;
        }
        field(11; "No. of Ongoing Road Projects"; Integer)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(12; "No. of Completed Road Projects"; Integer)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(13; "Budget (Total Cost)"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(14; "Actual (Total Cost)"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(15; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
    }
}

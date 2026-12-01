table 70067 "Special Vendor Category"
{
    LookupPageId = "Special Vendor Category";
    DrillDownPageId = "Special Vendor Category";

    fields
    {
        field(1; Code; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Vendor Group"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',General,Special';
            OptionMembers = " ",General,Special;
        }
        field(4; "Vendor Type"; Option)
        {
            OptionCaption = 'Local,Foreign';
            OptionMembers = "Local",Foreign;
        }
        field(5; "Default Certifiying Agency"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Certifiying Agency URL"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "No of Active Vendors"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Vendor where("Current Vendor Class" = field(Code)));
            Editable = false;
        }
        field(8; Blocked; Boolean)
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

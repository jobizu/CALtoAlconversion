table 70062 "Business Types"
{
    LookupPageId = "Business Types";
    DrillDownPageId = "Business Types";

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
        field(3; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Ownership Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Sole Ownership,Partnership,Registered Company';
            OptionMembers = " ","Sole Ownership",Partnership,"Registered Company";
        }
        field(5; "No. of Active Vendors"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Vendor where("Business Type" = field(Code)));
            Editable = false;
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

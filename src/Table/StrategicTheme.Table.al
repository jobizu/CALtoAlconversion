table 80012 "Strategic Theme"
{
    LookupPageId = "Strategic Theme";
    DrillDownPageId = "Strategic Theme";

    fields
    {
        field(1; "Strategic Plan ID"; Code[100])
        {
            TableRelation = "Corporate Strategic Plans".Code;
            DataClassification = ToBeClassified;
        }
        field(2; "Theme ID"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(3; Description; Text[255])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Primary Strategic Issue"; Text[255])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "No. of Strategic Objectives"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Strategic Objective" where("Theme ID" = field("Theme ID")));
        }
        field(6; "No. of Strategies"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Strategy where("Theme ID" = field("Theme ID")));
        }
        field(7; "No. of Strategic Initiatives"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Strategic Initiative" where("Theme ID" = field("Theme ID")));
        }
    }
    keys
    {
        key(Key1; "Strategic Plan ID", "Theme ID")
        {
            Clustered = true;
        }
    }
}

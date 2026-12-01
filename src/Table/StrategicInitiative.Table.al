table 80015 "Strategic Initiative"
{
    LookupPageId = "Strategic Initiatives";
    DrillDownPageId = "Strategic Initiatives";

    fields
    {
        field(1; "Strategic Plan ID"; Code[50])
        {
            TableRelation = "Corporate Strategic Plans".Code;
            DataClassification = ToBeClassified;
        }
        field(2; "Theme ID"; Code[50])
        {
            TableRelation = "Strategic Theme"."Theme ID";
            DataClassification = ToBeClassified;
        }
        field(3; "Objective ID"; Code[50])
        {
            TableRelation = "Strategic Objective".Code;
            DataClassification = ToBeClassified;
        }
        field(4; "Strategy ID"; Code[50])
        {
            TableRelation = Strategy.Code;
            DataClassification = ToBeClassified;
        }
        field(5; Code; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(6; Description; Text[255])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Framework Perspective"; Code[255])
        {
            TableRelation = "Strategy Framework Perspective".Code where("Strategy Framework" = field("Strategy Framework"));
            DataClassification = ToBeClassified;
        }
        field(8; "Strategy Planned Target"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Strategy Sub_Activity Entry".Quantity where("Strategic Plan ID" = field("Strategic Plan ID"), "Entry Type" = const(Planned), "Activity ID" = field(Code)));
        }
        field(9; "PC Planned Target"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Achieved Target"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Strategy Sub_Activity Entry".Quantity where("Strategic Plan ID" = field("Strategic Plan ID"), "Entry Type" = const(Actual), "Activity ID" = field(Code)));
        }
        field(11; "Planned Budget"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Strategy Sub_Activity Entry"."Cost Amount" where("Strategic Plan ID" = field("Strategic Plan ID"), "Entry Type" = const(Planned), "Activity ID" = field(Code)));
        }
        field(12; "Usage Budget"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Strategy Sub_Activity Entry"."Cost Amount" where("Strategic Plan ID" = field("Strategic Plan ID"), "Entry Type" = const(Actual), "Activity ID" = field(Code)));
        }
        field(13; "Strategy Framework"; Code[10])
        {
            TableRelation = "Strategy Framework";
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Strategic Plan ID", "Theme ID", "Objective ID", "Strategy ID", Code, "Strategy Framework")
        {
            Clustered = true;
        }
    }
}

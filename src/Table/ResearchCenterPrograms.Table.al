table 65002 "Research Center Programs"
{
    LookupPageId = "Research Center Programs List";
    DrillDownPageId = "Research Center Programs List";

    fields
    {
        field(1; "Center Code"; Code[50])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Department), "Research Center?" = const(true));
            DataClassification = ToBeClassified;
        }
        field(2; "Program Code"; Code[50])
        {
            TableRelation = "Research Program".Code;
            DataClassification = ToBeClassified;
        }
        field(3; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Center Name"; Code[150])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Research Center".Name where(Code = field("Center Code")));
        }
        field(5; "Program Name"; Code[150])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Research Program".Name where(Code = field("Program Code")));
        }
    }
    keys
    {
        key(Key1; "Center Code", "Program Code")
        {
            Clustered = true;
        }
    }
}

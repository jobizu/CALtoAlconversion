table 80005 "Stakeholder Sub-Group"
{
    LookupPageId = "Stakeholder Sub-Groups";
    DrillDownPageId = "Stakeholder Sub-Groups";

    fields
    {
        field(1; Code; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Stakeholder Group"; Code[100])
        {
            TableRelation = "Stakeholder Group";
            DataClassification = ToBeClassified;
        }
        field(3; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "No. of Stakeholders"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Contact where("Sub-Group" = field(Code)));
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

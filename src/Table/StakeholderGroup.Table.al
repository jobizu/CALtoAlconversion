table 80004 "Stakeholder Group"
{
    LookupPageId = "Stakeholder Groups";
    DrillDownPageId = "Stakeholder Groups";

    fields
    {
        field(1; Code; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Page ID Link"; Code[10])
        {
            TableRelation = AllObjWithCaption;
            DataClassification = ToBeClassified;
        }
        field(4; "No. of Sub-Groups"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Stakeholder Sub-Group" where("Stakeholder Group" = field(Code)));
        }
        field(5; "Blocked?"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(17; "Object Type"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Link Page To';
            OptionCaption = ',,,Report,,,,,Page';
            OptionMembers = " ","  ","   ","Report","    ","     ","      ","       ","Page";
        }
        field(18; "Object ID"; Integer)
        {
            TableRelation = AllObj."Object ID" where("Object Type" = field("Object Type"));
            DataClassification = ToBeClassified;
            Caption = 'Object ID';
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

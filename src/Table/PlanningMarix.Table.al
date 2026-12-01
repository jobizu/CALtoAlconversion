table 59059 "Planning Marix"
{
    LookupPageId = "Planning Matrix List";
    DrillDownPageId = "Planning Matrix List";

    fields
    {
        field(1; No; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Strategic Themes"; Text[200])
        {
            TableRelation = Themes;
            DataClassification = ToBeClassified;
        }
        field(3; "Strategic Objectives"; Text[250])
        {
            TableRelation = "Strategies Objective" where("Theme Code" = field("Strategic Themes"));
            DataClassification = ToBeClassified;
        }
        field(4; Strategies; Text[250])
        {
            TableRelation = Strategic where("Objective Code" = field("Strategic Objectives"));
            DataClassification = ToBeClassified;
        }
        field(5; Activities; Text[250])
        {
            TableRelation = "Strategic Activities" where("Strategies Code" = field(Strategies));
            DataClassification = ToBeClassified;
        }
        field(6; KPI; Text[250])
        {
            TableRelation = "Strategic KPI" where("Activities Code" = field(Activities));
            DataClassification = ToBeClassified;
            Description = 'Key Performance Indicators';
        }
        field(7; Target; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(10; EntryNo; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(11; "Sub Activites"; Blob)
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Fund Code"; Code[50])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            DataClassification = ToBeClassified;
        }
        field(13; "Achieved Targets"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(14; Achieved; Integer)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; No, "Strategic Themes", EntryNo)
        {
            Clustered = true;
        }
    }
}

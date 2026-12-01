table 56212 "Comptency/Skill"
{
    LookupPageId = "Competency/skill";
    DrillDownPageId = "Competency/skill";

    fields
    {
        field(1; No; Code[20])
        {
        }
        field(2; Name; Text[250])
        {
        }
        field(3; Description; Text[250])
        {
        }
        field(4; Managerial; Boolean)
        {
        }
    }
    keys
    {
        key(Key1; No)
        {
            Clustered = true;
        }
    }
}

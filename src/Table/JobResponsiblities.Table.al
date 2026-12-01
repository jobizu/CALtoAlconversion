table 69108 "Job Responsiblities"
{
    LookupPageId = "Job Responsibilites";
    DrillDownPageId = "Job Responsibilites";

    fields
    {
        field(1; "Job ID"; Code[20])
        {
            TableRelation = "Company Jobs"."Job ID";
            NotBlank = true;
        }
        field(2; Responsibility; Text[220])
        {
            NotBlank = true;
        }
        field(3; Remarks; Text[80])
        {
        }
        field(4; "Entry No."; Integer)
        {
        }
    }
    keys
    {
        key(Key1; "Job ID", Responsibility)
        {
            Clustered = true;
        }
        key(Key2; "Entry No.")
        {
        }
    }
}

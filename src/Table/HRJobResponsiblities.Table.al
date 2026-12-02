table 69231 "HR Job Responsiblities"
{
    // BC29: Page 'Missing Page 55564' is missing
    // LookupPageId = "Missing Page 55564";
    // BC29: Page 'Missing Page 55564' is missing
    // DrillDownPageId = "Missing Page 55564";

    fields
    {
        field(2; "Job ID"; Code[50])
        {
            TableRelation = "Company Jobs"."Job ID";
        }
        field(3; "Responsibility Description"; Text[250])
        {
        }
        field(4; Remarks; Text[150])
        {
        }
        field(5; "Responsibility Code"; Code[20])
        {

            trigger OnValidate()
            begin
                HRAppEvalArea.RESET;
                HRAppEvalArea.SETRANGE(HRAppEvalArea."Assign To","Responsibility Code");
                IF HRAppEvalArea.FIND('-') THEN
                BEGIN
                    "Responsibility Description":=HRAppEvalArea.Code;
                END;
            end;
        }
    }
    keys
    {
        key(Key1; "Job ID", "Responsibility Code")
        {
            Clustered = true;
        }
    }

    var
        HRAppEvalArea: Record "HR Appraisal Eval Areas";
}

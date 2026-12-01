table 69149 "Career Developement Plan"
{

    fields
    {
        field(1; "Employee No"; Code[20])
        {
            TableRelation = Employee."No.";
            NotBlank = true;

            trigger OnValidate()
            begin
                IF Employee.GET("Employee No") THEN
                "Job ID":=Employee.Position;
            end;
        }
        field(2; "Appraisal Type"; Code[20])
        {
            TableRelation = "Appraisal Types".Code;
        }
        field(3; "Appraisal Period"; Code[20])
        {
            TableRelation = "Appraisal Periods".Period;
            NotBlank = true;
        }
        field(4; "Job ID"; Code[20])
        {
            TableRelation = "Company Jobs"."Job ID";
        }
        field(5; Type; Option)
        {
            OptionMembers = "Major Strenghts","Areas for Development","Training Needs","On Job Activities","Job Rotation";
        }
        field(6; Description; Code[20])
        {
            TableRelation = if (Type = const("Major Strenghts")) "Job Requirementx"."Qualification Code" where("Qualification Type" = const(Experience), "Qualification Type" = const("Personal Attributes"), "Job Id" = field("Job ID")) else if (Type = const("Areas for Development")) "Job Requirementx"."Qualification Code" where("Job Id" = field("Job ID")) else if (Type = const("Training Needs")) "Training Needs"."No.";
            NotBlank = true;

            trigger OnValidate()
            begin
                IF Type=Type::"Training Needs" THEN
                BEGIN
                TrainingReq.INIT;
                TrainingReq."Employee No":=xRec."Employee No";
                TrainingReq."Course Title":=Description;
                TrainingReq.VALIDATE(TrainingReq."Course Title");
                TrainingReq."Need Source":=TrainingReq."Need Source"::Appraisal;
                TrainingReq.INSERT(TRUE);
                END;
            end;
        }
        field(7; Remarks; Text[250])
        {
        }
        field(8; "Remarks Appraisee"; Text[250])
        {
        }
    }
    keys
    {
        key(Key1; "Employee No", "Appraisal Type", "Appraisal Period", "Job ID", Type, Description)
        {
            Clustered = true;
        }
    }

    var
        Employee: Record Employee;
        TrainingReq: Record "Training Request";
}

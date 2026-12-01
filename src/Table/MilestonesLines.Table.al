table 65045 "Milestones Lines"
{

    fields
    {
        field(1; "Project No"; Code[50])
        {
            TableRelation = Job where("Document Type" = const(Project));
            DataClassification = ToBeClassified;
        }
        field(2; "Task No"; Code[50])
        {
            TableRelation = "Job Task"."Job Task No." where("Job No." = field("Project No"));
            DataClassification = ToBeClassified;
        }
        field(3; "Milestone Code"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Milestone Description"; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Milestone Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Milestone End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Notification Period"; DateFormula)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                "Notfification Date":=CALCDATE('-'+FORMAT("Notification Period"),"Milestone End Date");
            end;
        }
        field(8; "Notfification Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Project No", "Task No", "Milestone Code")
        {
            Clustered = true;
        }
    }
}

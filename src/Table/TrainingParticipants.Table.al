table 69221 "Training Participants"
{
    // BC29: Page 'Missing Page 39005559' is missing
    // LookupPageId = "Missing Page 39005559";
    // BC29: Page 'Missing Page 39005559' is missing
    // DrillDownPageId = "Missing Page 39005559";

    fields
    {
        field(1; "Line No"; Integer)
        {
            AutoIncrement = true;
        }
        field(2; "Employee Code"; Code[30])
        {
            TableRelation = Employee."No.";

            trigger OnValidate()
            var
                TrainingNeed: Record "Training Needs";
            begin
                HRemp.RESET;
                IF HRemp.GET("Employee Code") THEN BEGIN
                "Employee Name":=HRemp."First Name"+' '+HRemp."Middle Name"+' '+HRemp."Last Name";
                "Job Title":=HRemp."Job Title";
                "Job Description":=HRemp.Position;
                "Global Dimension 1 Code":=HRemp."Global Dimension 1 Code";
                "Global Dimension 2 Code":=HRemp."Global Dimension 2 Code";
                //***********Added to facilitate the development of bondage report
                TrainingNeed.GET("Training Code");
                Bonded := TrainingNeed."Bondage Required";
                END
            end;
        }
        field(3; "Employee Name"; Text[60])
        {
        }
        field(4; Objectives; Text[100])
        {
        }
        field(5; "Training Code"; Code[20])
        {
        }
        field(6; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            Caption = 'Shortcut Dimension 2 Code';
            CaptionClass = '1,2,2';
        }
        field(7; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            Caption = 'Shortcut Dimension 1 Code';
            CaptionClass = '1,2,1';
        }
        field(8; "Job Title"; Code[30])
        {
            TableRelation = "Company Jobs";
        }
        field(9; "Job Description"; Text[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Company Jobs"."Job Description" where("Job ID" = field("Job Title")));
            Editable = false;
        }
        field(10; Bonded; Boolean)
        {
        }
    }
    keys
    {
        key(Key1; "Training Code", "Employee Code")
        {
            Clustered = true;
        }
    }

    var
        HRemp: Record Employee;
}

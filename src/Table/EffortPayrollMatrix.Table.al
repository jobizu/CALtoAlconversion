table 65033 "Effort & Payroll Matrix"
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
        field(3; "Resource ID"; Code[50])
        {
            TableRelation = "Project Research Team"."Researcher ID" where("Default Payment Mentod" = const(Payroll));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF Resource.GET("Resource ID") THEN BEGIN
                   "Emp No":=Resource."Employee No";
                  END;
            end;
        }
        field(4; "Employee No"; Code[50])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Resource."Employee No" where("No." = field("Resource ID")));
            Editable = false;
        }
        field(5; "Employee Name"; Code[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Resource."Employee Name" where("No." = field("Resource ID")));
            Editable = false;
        }
        field(6; "Project Position"; Code[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Project Research Team"."Primary Role" where("Researcher ID" = field("Resource ID")));
            Editable = false;
        }
        field(7; "FTE Effort (%)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Project Invoice Currency Code"; Code[50])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Job."Invoice Currency Code" where("No." = field("Project No")));
            Editable = false;
        }
        field(9; "Payroll Earning Code"; Code[50])
        {
            TableRelation = EarningsX;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF EarningX.GET("Payroll Earning Code") THEN BEGIN
                   "Earning Description":=EarningX.Description;
                  END;
            end;
        }
        field(10; "Earning Description"; Code[100])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(11; "FTE Annual Earning Amount"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                "Monthly Earned Amount":=ROUND("FTE Annual Earning Amount"/12,0.01,'=');
            end;
        }
        field(12; "FTE Annual Earning Amount(LCY)"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                "Monthly Earned Amount(LCY)":=ROUND("FTE Annual Earning Amount(LCY)"/12,0.01,'=');
            end;
        }
        field(13; "Monthly Earned Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(14; "Monthly Earned Amount(LCY)"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(15; "Starting Pay Period"; Date)
        {
            TableRelation = "Payroll PeriodX" where(Closed = const(false));
            DataClassification = ToBeClassified;
        }
        field(16; "Ending Pay Period"; Date)
        {
            TableRelation = "Payroll PeriodX" where(Closed = const(false));
            DataClassification = ToBeClassified;
        }
        field(17; "Last Payroll Run Period"; Date)
        {
            FieldClass = FlowField;
            CalcFormula = max("Assignment Matrix-X"."Payroll Period");
            Editable = false;
        }
        field(18; "Total Posted Earnin(LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field("Emp No"), Code = field("Payroll Earning Code")));
            Editable = false;
        }
        field(19; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(20; "Emp No"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Project No", "Task No", "Resource ID")
        {
            Clustered = true;
        }
    }

    var
        EarningX: Record EarningsX;
        Resource: Record Resource;
}

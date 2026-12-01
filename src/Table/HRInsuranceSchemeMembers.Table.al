table 69242 "HR Insurance Scheme Members"
{

    fields
    {
        field(1; "Scheme No"; Code[10])
        {
            TableRelation = "HR Medical Schemes"."Scheme No";

            trigger OnValidate()
            begin

                Medscheme.RESET;
                Medscheme.SETRANGE(Medscheme."Scheme No","Scheme No");
                 IF Medscheme.FIND('-') THEN BEGIN
                "Out-Patient Limit":=Medscheme."Out-patient limit";
                "In-patient Limit":=Medscheme."In-patient limit";
                "Balance In- Patient":="In-patient Limit"-"Cumm.Amount Spent";
                "Balance Out- Patient":="Out-Patient Limit"-"Cumm.Amount Spent Out";
                 END;
            end;
        }
        field(2; "Employee No"; Code[10])
        {
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                Emp.RESET;
                Emp.SETRANGE(Emp."No.","Employee No");
                IF Emp.FIND('-') THEN BEGIN
                "First Name":=Emp."First Name"+' '+Emp."Middle Name";
                "Last Name":=Emp."Last Name";
                Designation:=Emp."Job Title";
                //Department:=Emp."Department Code";
                "Scheme Join Date":=Emp."Medical Scheme Join Date";

                //"In-patient Limit":=Medscheme."In-patient limit";
                 END;
            end;
        }
        field(3; "First Name"; Text[30])
        {
        }
        field(4; "Last Name"; Text[30])
        {
        }
        field(5; Designation; Text[50])
        {
        }
        field(6; Department; Text[100])
        {
        }
        field(7; "Scheme Join Date"; Date)
        {
        }
        field(8; "Scheme Anniversary"; Date)
        {
        }
        field(9; "Cumm.Amount Spent"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("HR Medical Claims"."Amount Charged" where("Member No" = field("Employee No"), "Claim Type" = const(Inpatient)));
        }
        field(10; "Out-Patient Limit"; Decimal)
        {
        }
        field(11; "In-patient Limit"; Decimal)
        {
        }
        field(12; "Maximum Cover"; Decimal)
        {
        }
        field(13; "Cumm.Amount Spent Out"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("HR Medical Claims"."Amount Charged" where("Member No" = field("Employee No"), "Claim Type" = const(Outpatient)));
        }
        field(14; "Balance Out- Patient"; Decimal)
        {
        }
        field(15; "Balance In- Patient"; Decimal)
        {
        }
        field(16; "No Of Dependants"; Code[10])
        {
        }
        field(17; Optical; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Maternity CS"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(19; "Maternity Normal"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(20; "Employee Status"; Option)
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Employee.Status where("No." = field("Employee No")));
            OptionCaption = 'Active,Inactive,Terminated';
            OptionMembers = Active,Inactive,Terminated;
        }
        field(21; "Employee Type"; Option)
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Employee."Employee Type" where("No." = field("Employee No")));
            OptionCaption = 'Project,Normal';
            OptionMembers = Project,Normal;
        }
    }
    keys
    {
        key(Key1; "Scheme No", "Employee No")
        {
            Clustered = true;
        }
    }

    var
        Medscheme: Record "HR Medical Schemes";
        Emp: Record Employee;
}

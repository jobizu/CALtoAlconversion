table 65020 "Project Research Team"
{
    Caption = 'Project Research Team';
    LookupPageId = "Project Research Team List";
    DrillDownPageId = "Project Research Team List";

    fields
    {
        field(1; "Entry No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(2; "Job No"; Code[30])
        {
            TableRelation = Job;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF Project.GET("Job No") THEN BEGIN
                  "Project Name":=Project.Description;
                  END;
            end;
        }
        field(3; "Project Name"; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Researcher ID"; Code[30])
        {
            TableRelation = Resource where("Researcher?" = filter(true));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF Researcher.GET("Researcher ID") THEN BEGIN
                   Name:=Researcher.Name;
                  END;
            end;
        }
        field(5; Name; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Primary Role"; Code[50])
        {
            TableRelation = "Research Team Roles";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF RTMRoles.GET("Primary Role") THEN BEGIN
                  "Role Description":=RTMRoles.Description;
                  END;
            end;
        }
        field(7; "Role Description"; Code[200])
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
        field(10; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Default Payment Mentod"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Payroll,Vendor Invoice';
            OptionMembers = Payroll,"Vendor Invoice";
        }
    }
    keys
    {
        key(Key1; "Entry No", "Job No", "Researcher ID")
        {
            Clustered = true;
        }
    }

    var
        Project: Record Job;
        Researcher: Record Resource;
        RTMRoles: Record "Research Team Roles";
}

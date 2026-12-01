table 70179 "Bid Evaluation Committee"
{

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(3; "Appointed Bid Opening Com"; Code[30])
        {
            DataClassification = ToBeClassified;
            Caption = 'Appointed Bid Opening Committee';
            Description = 'Appointed Bid Opening Committee';
        }
        field(4; "Role Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Member,Chairperson,Secretary,Consultant';
            OptionMembers = Member,Chairperson,Secretary,Consultant;
        }
        field(5; "Member No."; Code[30])
        {
            TableRelation = Resource."No.";
            DataClassification = ToBeClassified;
            Description = 'Linked to Resource Table (This shall support definition of both staff and non-staff (e.g. Experts and Consultants) who form the committee';

            trigger OnValidate()
            begin
                Resources.GET;
                Resources.SETRANGE("No.","Member No.");
                IF Resources.FINDSET THEN BEGIN
                  "Member Name":=Resources.Name;
                  Emp.RESET;
                  Emp.SETRANGE("No.","Member No.");
                  IF Emp.FINDSET THEN BEGIN
                    "Staff  No.":=Emp."No.";
                    END;

                  END;
            end;
        }
        field(6; "Member Name"; Text[60])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(7; Designation; Text[60])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(8; "ID/Passport No"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Tax Registration (PIN) No."; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(10; Email; Text[80])
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Telephone No."; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Staff  No."; Code[20])
        {
            TableRelation = Employee;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Emp.RESET;
                  Emp.SETRANGE("No.","Staff  No.");
                  IF Emp.FINDSET THEN BEGIN
                    Emp.CALCFIELDS("Job Title");
                    Designation:=Emp."Job Title";
                    "ID/Passport No":=Emp."ID Number";
                    "Tax Registration (PIN) No.":=Emp."P.I.N";
                    END;
            end;
        }
        field(13; "IFS Code"; Code[20])
        {
            TableRelation = "Standard Purchase Code".Code;
            DataClassification = ToBeClassified;
        }
        field(14; "Notified on Email"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Date/Time Notified"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(16; Type; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Bid Opening,Evaluation';
            OptionMembers = "Bid Opening",Evaluation;
        }
    }
    keys
    {
        key(Key1; "Document No.", "Line No")
        {
            Clustered = true;
        }
    }

    var
        ProcurementSetup: Record "Procurement Setup";
        NoMgt: Codeunit "No. Series";
        Resources: Record Resource;
        Emp: Record Employee;
}

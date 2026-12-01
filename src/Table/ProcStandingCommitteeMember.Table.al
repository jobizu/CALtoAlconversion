table 70137 "Proc Standing Committee Member"
{

    fields
    {
        field(1; "Document No."; Code[20])
        {
            TableRelation = "Procurement Standing Committee";
            DataClassification = ToBeClassified;
        }
        field(2; "Committee Type"; Code[20])
        {
            TableRelation = "Procurement Committee Types"."Committee Type";
            DataClassification = ToBeClassified;
        }
        field(3; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(4; Role; Option)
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
                    Designation:=Emp."Job Title";
                    "ID/Passport No":=Emp."ID Number";
                    "Tax Registration (PIN) No.":=Emp."P.I.N";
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
    }
    keys
    {
        key(Key1; "Document No.", "Committee Type", "Line No")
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

table 59077 "Registry File  Entry"
{

    fields
    {
        field(1; "Entry No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(2; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            DataClassification = ToBeClassified;
            CaptionClass = '1,1,1';
        }
        field(3; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            DataClassification = ToBeClassified;
            CaptionClass = '1,1,2';
        }
        field(4; Custody; Code[30])
        {
            TableRelation = Employee."No." where(Status = const(Active), "Global Dimension 1 Code" = field("Global Dimension 1 Code"));
            DataClassification = ToBeClassified;
            Caption = 'Employee No';

            trigger OnValidate()
            begin
                Employees.RESET;
                Employees.SETRANGE("No.",Custody);
                IF Employees.FINDSET THEN
                  "Employee Name":=Employees."First Name"+' '+Employees."Last Name";
                "Assigned Employee":=Employees."User ID";
            end;
        }
        field(5; "Employee Name"; Text[250])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(6; Status; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Submitted,Assigned';
            OptionMembers = Open,Submitted,Assigned;
            Editable = false;
        }
        field(7; "Assigned Employee"; Code[50])
        {
            TableRelation = "User Setup"."User ID";
            DataClassification = ToBeClassified;
            Editable = false;

            trigger OnValidate()
            begin
                UserSetup.RESET;
                UserSetup.SETRANGE("User ID","Assigned Employee");
                IF UserSetup.FINDSET THEN BEGIN
                  Custody:=UserSetup."User Employee No.";
                  "Employee Name":=UserSetup."Employee Name";
                  END;
            end;
        }
        field(8; "File No"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(9; Posted; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Posted By"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Posted On"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Entry No", "File No")
        {
            Clustered = true;
        }
    }

    var
        Employees: Record Employee;
        UserSetup: Record "User Setup";
        RC: Record "Responsibility Center";
}

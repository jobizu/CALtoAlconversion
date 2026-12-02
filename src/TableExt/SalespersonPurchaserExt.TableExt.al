tableextension 50000 "Salesperson/Purchaser Ext" extends "Salesperson/Purchaser"
{
    fields
    {
        field(50000; "Shortcut Dimension 3 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3));
            Caption = 'Shortcut Dimension 3 Code';
            CaptionClass = '1,1,3';

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(1,"Global Dimension 1 Code");
            end;
        }
        field(50001; "Shortcut Dimension 4 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(4));
            Caption = 'Shortcut Dimension 4 Code';
            CaptionClass = '1,1,4';

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(2,"Global Dimension 2 Code");
            end;
        }
        field(50002; "Shortcut Dimension 5 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(5));
            Caption = 'Shortcut Dimension 5 Code';
            CaptionClass = '1,1,5';

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(2,"Global Dimension 2 Code");
            end;
        }
        field(70000; "Department Code"; Code[30])
        {
            TableRelation = "Responsibility Center".Code where("Operating Unit Type" = const(Department), "Direct Reports To" = field("Directorate Code"));
            DataClassification = ToBeClassified;
        }
        field(70001; "Directorate Code"; Code[50])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Directorate));
            DataClassification = ToBeClassified;
        }
        field(70002; Division; Code[50])
        {
            Enabled = false;
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const("Division/Section"), "Direct Reports To" = field("Department Code"));
            DataClassification = ToBeClassified;
        }
        field(70003; Region; Code[50])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Region));
            DataClassification = ToBeClassified;
        }
        field(70004; "Role Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Sales Person,Procurement Officer';
            OptionMembers = " ","Sales Person","Procurement Officer";
        }
        field(70005; "Employee Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Active,Inactive,Terminated';
            OptionMembers = Active,Inactive,Terminated;
        }
        field(70007; "Employee No"; Code[20])
        {
            TableRelation = Employee."No.";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                emP.RESET;
                emP.SETRANGE("No.","Employee No");
                IF emP.FINDSET THEN BEGIN
                  emP.CALCFIELDS("Job Title");
                  Name:=emP.FullName;
                  "Employee Status":=emP.Status;
                  "Job Title":=emP."Job Title";
                  "Directorate Code":=emP."Directorate Code";
                   "Department Code":=emP."Department Code";
                   Region:=emP.Region;
                   "Phone No.":=emP."Phone No.";
                    "E-Mail":=emP."E-Mail";
                   VALIDATE("Global Dimension 1 Code",emP."Global Dimension 1 Code");
                    VALIDATE("Global Dimension 2 Code",emP."Global Dimension 2 Code");
                  END;
            end;
        }
    }

    var
        emP: Record Employee;
}

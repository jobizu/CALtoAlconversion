table 56061 "ICT Issuance Voucher"
{

    fields
    {
        field(1; "No."; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Issued To User ID"; Code[30])
        {
            TableRelation = "User Setup"."User ID";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                UserSetup.RESET;
                UserSetup.SETRANGE("User ID","Issued To User ID");
                IF UserSetup.FINDSET THEN
                  "Issued To No.":=UserSetup."User Employee No.";
                  "Issued Date":=TODAY;
                  Employee.RESET;
                  Employee.SETRANGE("No.",UserSetup."User Employee No.");
                  IF Employee.FINDSET THEN BEGIN
                    Name:=Employee."First Name"+' '+Employee."Middle Name"+' '+Employee."Last Name";
                    "Shortcut Dimension 1 Code":=Employee."Global Dimension 1 Code";
                    Department:=Employee."Department Code";
                    Directorate:=Employee."Directorate Code";
                    "Division/Unit":=Employee.Division;

                    END;
            end;
        }
        field(3; "Issued To No."; Code[10])
        {
            TableRelation = Employee."No.";
            DataClassification = ToBeClassified;
        }
        field(4; Name; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Issued Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(6; Description; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Branches Code"; Code[10])
        {
            TableRelation = "Responsibility Center".Code where("Operating Unit Type" = const(Board));
            DataClassification = ToBeClassified;
        }
        field(8; Directorate; Code[10])
        {
            TableRelation = "Responsibility Center".Code where("Operating Unit Type" = const(Directorate), "Blocked?" = const(false));
            DataClassification = ToBeClassified;
        }
        field(9; Department; Code[10])
        {
            TableRelation = "Responsibility Center".Code where("Operating Unit Type" = const(Department), "Blocked?" = const(false), "Direct Reports To" = field(Directorate));
            DataClassification = ToBeClassified;
        }
        field(10; "Division/Unit"; Code[10])
        {
            TableRelation = "Responsibility Center".Code where("Operating Unit Type" = const("Division/Section"), "Blocked?" = const(false), "Direct Reports To" = field(Department));
            DataClassification = ToBeClassified;
        }
        field(11; Status; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Pending Approval,Released';
            OptionMembers = Open,"Pending Approval",Released;
        }
        field(12; "Location Code"; Code[10])
        {
            TableRelation = Location.Code;
            DataClassification = ToBeClassified;
        }
        field(13; "Issued By"; Code[30])
        {
            TableRelation = "User Setup"."User ID";
            DataClassification = ToBeClassified;
        }
        field(14; "No.Series"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Document Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Submitted,Issued,Returned';
            OptionMembers = Open,Submitted,Issued,Returned;
        }
        field(16; "Shortcut Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            DataClassification = ToBeClassified;
            Caption = 'Branch';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(3,"Shortcut Dimension 3 Code");
            end;
        }
        field(17; Type; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Issuance,Movement';
            OptionMembers = Issuance,Movement;
        }
        field(18; Posted; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(19; "Posting Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(20; "Leasing/Issuing"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Leasing,Issuing';
            OptionMembers = Leasing,Issuing;
        }
    }
    keys
    {
        key(Key1; "No.", Type)
        {
            Clustered = true;
        }
    }

    var
        ICT: Record "ICT Helpdesk Global Parameters";
        NoSeriesMgt: Codeunit "No. Series";
        UserSetup: Record "User Setup";
        Employee: Record Employee;

    trigger OnInsert()
    begin
        IF "No." = '' THEN BEGIN
         ICT.GET;
         ICT.TESTFIELD(ICT."ICT Issuance Voucher Nos.");
         if "No." = '' then begin
             "No.Series" := ICT."ICT Issuance Voucher Nos.";
             if NoSeriesMgt.AreRelated(ICT."ICT Issuance Voucher Nos.", xRec."No.Series") then
                 "No.Series" := xRec."No.Series";
             "No." := NoSeriesMgt.GetNextNo("No.Series", 0D);
         end else
             NoSeriesMgt.TestManual(ICT."ICT Issuance Voucher Nos.");
        END;
        Description:='INTERNAL ISSUANCE -'+"No.";
        IF Type =Type::Issuance THEN BEGIN

        "Issued To User ID":=USERID;
        VALIDATE("Issued To User ID");
        END;
        "Issued By":=USERID;
    end;
}

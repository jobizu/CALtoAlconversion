table 59075 "Record Creation"
{

    fields
    {
        field(1; "File No"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "File Type"; Code[50])
        {
            TableRelation = "File Types SetUp".Code;
            DataClassification = ToBeClassified;
            NotBlank = true;
        }
        field(3; "Registry Code"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Creation date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Created By"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "File Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(7; Description; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "No. Series"; Code[10])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
            Caption = 'No. Series';
            Editable = false;
        }
        field(9; "File Classification"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = '      ,General File, Top Secret File, Confidential File';
            OptionMembers = " ","General File"," Top Secret File"," Confidential File";
        }
        field(10; "File Location"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(14; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            DataClassification = ToBeClassified;
            CaptionClass = '1,1,1';
        }
        field(15; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            DataClassification = ToBeClassified;
            CaptionClass = '1,1,2';
        }
        field(16; Custody; Code[30])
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
        field(17; "Employee Name"; Text[250])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(18; Status; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Submitted,Assigned';
            OptionMembers = Open,Submitted,Assigned;
            Editable = false;
        }
        field(19; "Assigned Employee"; Code[50])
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
        field(20; Disposed; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(21; "Disposed By"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(22; "Disposed Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(23; "Disposed Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(24; "Last Folio No"; Integer)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "File No")
        {
            Clustered = true;
        }
    }

    var
        GenLedgerSetup: Record "General Ledger Setup";
        NoSeriesMgt: Codeunit "No. Series";
        Vendor: Record Vendor;
        Employees: Record Employee;
        UserSetup: Record "User Setup";

    trigger OnInsert()
    begin
        IF "File No" = '' THEN BEGIN
           GenLedgerSetup.GET;
          GenLedgerSetup.TESTFIELD(GenLedgerSetup."File Creation Nos");
          if "File No" = '' then begin
              "No. Series" := GenLedgerSetup."File Creation Nos";
              if NoSeriesMgt.AreRelated(GenLedgerSetup."File Creation Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "File No" := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(GenLedgerSetup."File Creation Nos");
          END;

    end;
}

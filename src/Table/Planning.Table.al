table 59052 Planning
{

    fields
    {
        field(1; No; Code[30])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF No <> xRec.No THEN BEGIN
                  PlanningSetup.GET;
                  NoSeriesMgt.TestManual(PlanningSetup."Planning Nos");
                  "No. Series" := '';
                END;
            end;
        }
        field(2; "Annual Workplan"; Code[200])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Procurement Plan"; Code[200])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Annual Budget"; Code[200])
        {
            DataClassification = ToBeClassified;
        }
        field(5; Department; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Accounting Period"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            DataClassification = ToBeClassified;
            Caption = 'Global Dimension 1 Code';
            CaptionClass = '1,1,1';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(1,"Global Dimension 1 Code");
            end;
        }
        field(8; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            DataClassification = ToBeClassified;
            Caption = 'Global Dimension 2 Code';
            CaptionClass = '1,1,2';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(2,"Global Dimension 2 Code");
            end;
        }
        field(9; "Responsible Employee"; Code[50])
        {
            TableRelation = Employee;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF Emp.GET("Responsible Employee") THEN BEGIN
                  "Employee Name":=Emp."First Name"+' '+Emp."Middle Name"+' '+Emp."Last Name";
                  END;
            end;
        }
        field(10; "Employee Name"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Strategic Objective"; Text[200])
        {
            TableRelation = Strategic;
            DataClassification = ToBeClassified;
        }
        field(12; Strategies; Text[200])
        {
            TableRelation = "Strategies Objective";
            DataClassification = ToBeClassified;
        }
        field(13; Activities; Text[200])
        {
            TableRelation = "Strategic Activities";
            DataClassification = ToBeClassified;
        }
        field(14; KPI; Text[200])
        {
            TableRelation = "Strategic KPI";
            DataClassification = ToBeClassified;
        }
        field(15; Directorate; Text[200])
        {
            TableRelation = Directorate;
            DataClassification = ToBeClassified;
        }
        field(16; "No. Series"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(17; "Directorate Head"; Text[100])
        {
            TableRelation = Employee;
            DataClassification = ToBeClassified;
        }
        field(18; Subactivities; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(19; Division; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(20; Section; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(21; Unit; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(22; Status; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Released,Pending Approval,Pending Prepayment';
            OptionMembers = "<Open",Released,"Pending Approval","Pending Prepayment>";
        }
    }
    keys
    {
        key(Key1; No)
        {
            Clustered = true;
        }
    }

    var
        DimMgt: Codeunit DimensionManagement;
        Emp: Record Employee;
        PlanningSetup: Record "Planning Setups";
        NoSeriesMgt: Codeunit "No. Series";

    procedure ValidateShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    begin
        DimMgt.ValidateDimValueCode(FieldNumber,ShortcutDimCode);
        DimMgt.SaveDefaultDim(DATABASE::"Responsibility Center",No,FieldNumber,ShortcutDimCode);
        MODIFY;
    end;

    trigger OnInsert()
    begin
        IF No = '' THEN BEGIN
              PlanningSetup.GET;
              PlanningSetup.TESTFIELD(PlanningSetup."Planning Nos");
              if No = '' then begin
                  "No. Series" := PlanningSetup."Planning Nos";
                  if NoSeriesMgt.AreRelated(PlanningSetup."Planning Nos", xRec."No. Series") then
                      "No. Series" := xRec."No. Series";
                  No := NoSeriesMgt.GetNextNo("No. Series", 0D);
              end else
                  NoSeriesMgt.TestManual(PlanningSetup."Planning Nos");
         END;
    end;
}

table 80010 "Corporate Strategic Plans"
{
    LookupPageId = "Corporate Strategic Plans";
    DrillDownPageId = "Corporate Strategic Plans";

    fields
    {
        field(1; Code; Code[50])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF Code <> xRec.Code THEN BEGIN
                   SPMSetup.GET;
                    NoSeriesMgt.TestManual(SPMSetup."Corp Strategic Plan Nos");
                   "No. Series" := '';
                END;
            end;
        }
        field(2; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Primary Theme"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Strategy Framework"; Code[100])
        {
            TableRelation = "Strategy Framework";
            DataClassification = ToBeClassified;
        }
        field(5; "Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Duration (Years)"; DateFormula)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Vision Statement"; Text[255])
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Mission Statement"; Text[255])
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Implementation Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Not Started,Ongoing,Closed';
            OptionMembers = "Not Started",Ongoing,Closed;
        }
        field(11; "Approval Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Pending Approval,Released';
            OptionMembers = Open,"Pending Approval",Released;
        }
        field(12; "No. Series"; Code[10])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
            Caption = 'No. Series';
            Editable = false;
        }
        field(13; "Created By"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(14; "Created Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Creation Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
        key(Key2; "Strategy Framework")
        {
        }
    }

    var
        SPMSetup: Record "SPM General Setup";
        NoSeriesMgt: Codeunit "No. Series";
        StrategyCoreV: Record "Strategy Core Value";
        CoreV: Record "Core Values";

    trigger OnInsert()
    begin
        IF Code = '' THEN BEGIN
          SPMSetup.GET;
          SPMSetup.TESTFIELD("Corp Strategic Plan Nos");
          if Code = '' then begin
              "No. Series" := SPMSetup."Corp Strategic Plan Nos";
              if NoSeriesMgt.AreRelated(SPMSetup."Corp Strategic Plan Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              Code := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(SPMSetup."Corp Strategic Plan Nos");
        END;

        CoreV.RESET;
        CoreV.SETFILTER(Code,'<>%1','');
        IF CoreV.FIND('-') THEN BEGIN
          REPEAT
            StrategyCoreV.INIT;
            StrategyCoreV."Strategic Plan ID":=Code;
            StrategyCoreV."Core Value":=CoreV.Description;
            StrategyCoreV.Description:=CoreV.Description;
            StrategyCoreV.INSERT(TRUE);
          UNTIL CoreV.NEXT=0;
        END;

        "Created By":=USERID;
        "Created Date":=TODAY;
        "Creation Time":=TIME;
    end;
}

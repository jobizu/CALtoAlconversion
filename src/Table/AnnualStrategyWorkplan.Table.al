table 80019 "Annual Strategy Workplan"
{

    fields
    {
        field(1; No; Code[30])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF No <> xRec.No THEN BEGIN
                   SPMSetup.GET;
                    NoSeriesMgt.TestManual(SPMSetup."Work Plan Nos");
                   "No. Series" := '';
                END;
            end;
        }
        field(2; Description; Code[255])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Strategy Plan ID"; Code[50])
        {
            TableRelation = "Corporate Strategic Plans".Code;
            DataClassification = ToBeClassified;
        }
        field(4; "Year Reporting Code"; Code[50])
        {
            TableRelation = "Annual Reporting Codes".Code;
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
        field(7; "No. Series"; Code[10])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
            Caption = 'No. Series';
            Editable = false;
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
        SPMSetup: Record "SPM General Setup";
        NoSeriesMgt: Codeunit "No. Series";

    trigger OnInsert()
    begin
        IF No = '' THEN BEGIN
          SPMSetup.GET;
          SPMSetup.TESTFIELD("Work Plan Nos");
          if No = '' then begin
              "No. Series" := SPMSetup."Work Plan Nos";
              if NoSeriesMgt.AreRelated(SPMSetup."Work Plan Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              No := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(SPMSetup."Work Plan Nos");
        END;
    end;
}

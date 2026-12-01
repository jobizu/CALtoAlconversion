table 65023 "Grant Admin Tasks"
{

    fields
    {
        field(1; "No."; Code[30])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF "Source Document Type"="Source Document Type"::"Grant Application" THEN BEGIN
                IF "No." <> xRec."No." THEN BEGIN
                  GrantsSetup.GET;
                  NoSeriesMgt.TestManual( GrantsSetup."Grant Admin Nos");
                  "No. Series" := '';
                END;
                END;

                IF "Source Document Type"="Source Document Type"::Project THEN BEGIN
                IF "No." <> xRec."No." THEN BEGIN
                  GrantsSetup.GET;
                  NoSeriesMgt.TestManual( GrantsSetup."Project Admin Nos");
                  "No. Series" := '';
                END;
                END;
            end;
        }
        field(2; "Source Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Grant Application,Project';
            OptionMembers = "Grant Application",Project;
        }
        field(3; "Sourec Document No."; Code[100])
        {
            TableRelation = if ("Source Document Type" = const("Grant Application")) "Grant Funding Application" else if ("Source Document Type" = const(Project)) Job;
            DataClassification = ToBeClassified;
        }
        field(4; "Grant Admin Team Code"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Team Name"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Researcher No"; Code[50])
        {
            TableRelation = Resource;
            DataClassification = ToBeClassified;
        }
        field(7; "Researcher Name"; Code[50])
        {
            Enabled = false;
            DataClassification = ToBeClassified;
        }
        field(8; "Research Center"; Code[50])
        {
            TableRelation = "Research Center";
            DataClassification = ToBeClassified;
        }
        field(9; "Contact No."; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Task Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Internal Task,Phone Call,Meeting,Other';
            OptionMembers = "Internal Task","Phone Call",Meeting,Other;
        }
        field(11; Date; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(12; Status; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,InProgress,Completed';
            OptionMembers = Open,InProgress,Completed;
        }
        field(13; Priority; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Low,Medium,High';
            OptionMembers = Low,Medium,High;
        }
        field(14; "Research Program"; Code[100])
        {
            TableRelation = "Research Program";
            DataClassification = ToBeClassified;
        }
        field(15; "Contact Name"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(16; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(17; Closed; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Date Closed"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(19; "No. Series"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(20; Comment; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(21; "Research Center Description"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(22; "Program Description"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(23; "Contact Company No"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(24; "Contact Company Name"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(25; Recurring; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(26; "Recurring Date Interval"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(27; "Calc. Due Date From"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(28; "Application Title"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(29; "Start Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(30; Duration; DateFormula)
        {
            DataClassification = ToBeClassified;
        }
        field(31; "Last Date Modified"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(32; "Last Time Modified"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(33; "All Day Event"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(34; Location; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(35; "Unit Cost (LCY)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(36; "Completed By"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(37; "Ending Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(38; "Reminder Due Date Formular"; DateFormula)
        {
            DataClassification = ToBeClassified;
        }
        field(39; "Reminder Due Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "No.", "Sourec Document No.", "Researcher No")
        {
            Clustered = true;
        }
    }

    var
        GrantsSetup: Record "Grants Setup";
        NoSeriesMgt: Codeunit "No. Series";

    trigger OnInsert()
    begin
        IF "Source Document Type"="Source Document Type"::"Grant Application" THEN BEGIN
        IF "No." = '' THEN BEGIN
          GrantsSetup.GET;
          GrantsSetup.TESTFIELD("Grant Admin Nos");
          if "No." = '' then begin
              "No. Series" := GrantsSetup."Grant Admin Nos";
              if NoSeriesMgt.AreRelated(GrantsSetup."Grant Admin Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(GrantsSetup."Grant Admin Nos");
        END;
        END;

        IF "Source Document Type"="Source Document Type"::Project THEN BEGIN
        IF "No." = '' THEN BEGIN
          GrantsSetup.GET;
          GrantsSetup.TESTFIELD("Project Admin Nos");
          if "No." = '' then begin
              "No. Series" := GrantsSetup."Project Admin Nos";
              if NoSeriesMgt.AreRelated(GrantsSetup."Project Admin Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(GrantsSetup."Project Admin Nos");
        END;
        END;
    end;
}

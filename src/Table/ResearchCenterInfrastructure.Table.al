table 65004 "Research Center Infrastructure"
{
    Caption = 'Research Center Infrastructure';
    LookupPageId = "Research Infrastructure List";
    DrillDownPageId = "Research Infrastructure List";

    fields
    {
        field(1; No; Code[30])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF No <> xRec.No THEN BEGIN
                   GrantsSetup.GET;
                  NoSeriesMgt.TestManual( GrantsSetup."Research Iinfrastructure Nos");
                  "No. Series" := '';
                END;
            end;
        }
        field(2; "Center Code"; Code[50])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Department), "Research Center?" = const(true));
            DataClassification = ToBeClassified;
        }
        field(3; "Infrastructure Category"; Code[50])
        {
            TableRelation = "Research Infrust Categories";
            DataClassification = ToBeClassified;
        }
        field(4; Description; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Ownership Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Owned,Leased,Donation,Collaboration';
            OptionMembers = Owned,Leased,Donation,Collaboration;
        }
        field(6; "Fixed Asset No"; Code[30])
        {
            TableRelation = "Fixed Asset" where("Research Center" = field("Center Code"));
            DataClassification = ToBeClassified;
        }
        field(7; "External Refference No"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(8; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "No. Series"; Code[20])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
            Caption = 'No. Series';
            Editable = false;
        }
    }
    keys
    {
        key(Key1; No, "Center Code")
        {
            Clustered = true;
        }
    }

    var
        GrantsSetup: Record "Grants Setup";
        NoSeriesMgt: Codeunit "No. Series";

    trigger OnInsert()
    begin
        IF No = '' THEN BEGIN
          GrantsSetup.GET;
          GrantsSetup.TESTFIELD("Research Iinfrastructure Nos");
          if No = '' then begin
              "No. Series" := GrantsSetup."Research Iinfrastructure Nos";
              if NoSeriesMgt.AreRelated(GrantsSetup."Research Iinfrastructure Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              No := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(GrantsSetup."Research Iinfrastructure Nos");
        END;
    end;
}

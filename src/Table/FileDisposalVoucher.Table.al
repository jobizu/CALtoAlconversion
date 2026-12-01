table 59078 "File Disposal Voucher"
{
    Caption = 'File Disposal ';

    fields
    {
        field(1; No; Code[30])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF No <> xRec.No THEN BEGIN
                     FileLocationsSetup.GET;
                    NoSeriesManagement.TestManual(FileLocationsSetup."File Disposal No. Series");
                   "No. Series" := '';
                END;
            end;
        }
        field(2; "Disposal Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Preserve,Destroy';
            OptionMembers = " ",Preserve,Destroy;
        }
        field(3; "Source Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Internal(Procuring Entity),Procurement Regulator,External 3rd Party';
            OptionMembers = " ","Internal(Procuring Entity)","Procurement Regulator","External 3rd Party";
        }
        field(4; Description; Text[80])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Document Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "External Document No"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Approval Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Pending Approval,Released';
            OptionMembers = Open,"Pending Approval",Released;
            Editable = false;
        }
        field(8; Posted; Boolean)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(9; "Created By"; Code[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(10; "Created Date"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(11; "Created Time"; Time)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(12; "No. Series"; Code[50])
        {
            TableRelation = "No. Series".Code;
            DataClassification = ToBeClassified;
        }
        field(13; "Document Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Submitted,Posted';
            OptionMembers = Open,Submitted,Posted;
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
        NoSeries: Record "No. Series";
        FileLocationsSetup: Record "File Locations Setup";
        NoSeriesManagement: Codeunit "No. Series";

    trigger OnInsert()
    begin
        IF No = '' THEN BEGIN
          FileLocationsSetup.GET;
          FileLocationsSetup.TESTFIELD("File Disposal No. Series");
          if No = '' then begin
              "No. Series" := FileLocationsSetup."File Disposal No. Series";
              if NoSeriesManagement.AreRelated(FileLocationsSetup."File Disposal No. Series", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              No := NoSeriesManagement.GetNextNo("No. Series", 0D);
          end else
              NoSeriesManagement.TestManual(FileLocationsSetup."File Disposal No. Series");
        END;

        "Document Date":=TODAY;
        "Created By":=USERID;
        "Created Date":=TODAY;
        "Created Time":=TIME;
    end;
}

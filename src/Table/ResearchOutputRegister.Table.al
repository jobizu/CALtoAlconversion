table 65009 "Research Output Register"
{

    fields
    {
        field(1; No; Code[20])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF No <> xRec.No THEN BEGIN
                   GrantsSetup.GET;
                  NoSeriesMgt.TestManual( GrantsSetup."Research Output Nos");
                  "No. Series" := '';
                END;

                "Created By":=USERID;
            end;
        }
        field(2; "Document Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Created By"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Research Project Id"; Code[20])
        {
            TableRelation = Job;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF Jobs.GET("Research Project Id") THEN BEGIN
                   "Principle Investigator":=Jobs."Person Responsible";
                   "Research Program Id":=Jobs."Research Program";
                  END;
            end;
        }
        field(5; "Research Program Id"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Research Output Category"; Code[50])
        {
            TableRelation = "Research Output Categories";
            DataClassification = ToBeClassified;
        }
        field(7; "Principle Investigator"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Research Output SubCategory"; Code[50])
        {
            TableRelation = "Research Output Categories" where(code = field("Research Output Category"));
            DataClassification = ToBeClassified;
        }
        field(9; "Research Output Title"; Code[250])
        {
            DataClassification = ToBeClassified;
        }
        field(10; Abstract; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(11; Comments; Blob)
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Publication Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,In Preparation,Submitted,Accepted/In-Press,E-Pub,Published,UnPublished,N/A';
            OptionMembers = " ","In Preparation",Submitted,"Accepted/In-Press","E-Pub",Published,UnPublished,"N/A";
        }
        field(13; "Visibilty Category"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Public-No Restricition,Backend-Scientists,Confidential-Authors,Editors Only';
            OptionMembers = " ","Public-No Restricition","Backend-Scientists","Confidential-Authors","Editors Only";
        }
        field(14; "Approval Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Pending Approval,Released,Rejected';
            OptionMembers = Open,"Pending Approval",Released,Rejected;
        }
        field(15; "No. Series"; Code[20])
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
        GrantsSetup: Record "Grants Setup";
        NoSeriesMgt: Codeunit "No. Series";
        Jobs: Record Job;
        ROCategory: Record "Research Output Categories";

    procedure SetWorkDescription(NewWorkDescription: Text)
    var
        TempBlob: Record "Missing Table 99008535" temporary;
    begin
        CLEAR(Comments);
        IF NewWorkDescription = '' THEN
          EXIT;
        TempBlob.Blob := Comments;
        TempBlob.WriteAsText(NewWorkDescription,TEXTENCODING::Windows);
        Comments := TempBlob.Blob;
        MODIFY;
    end;

    procedure GetWorkDescription(): Text
    var
        TempBlob: Record "Missing Table 99008535" temporary;
        CR: Text[1];
    begin
        CALCFIELDS(Comments);
        IF NOT Comments.HASVALUE THEN
          EXIT('');
        CR[1] := 10;
        TempBlob.Blob := Comments;
        EXIT(TempBlob.ReadAsText(CR,TEXTENCODING::Windows));
    end;

    trigger OnInsert()
    begin
        IF No = '' THEN BEGIN
          GrantsSetup.GET;
          GrantsSetup.TESTFIELD("Research Output Nos");
          if No = '' then begin
              "No. Series" := GrantsSetup."Research Output Nos";
              if NoSeriesMgt.AreRelated(GrantsSetup."Research Output Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              No := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(GrantsSetup."Research Output Nos");
        END;

        "Document Date":=TODAY;
        "Created By":=USERID;
    end;
}

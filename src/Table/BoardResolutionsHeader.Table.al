table 55013 "Board Resolutions Header"
{

    fields
    {
        field(1; "Resolution No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Meeting Group"; Code[50])
        {
            TableRelation = "Board Committees1";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Committees1.GET("Meeting Group");
                "Meeting Group Name":=Committees1.Description;
            end;
        }
        field(3; "Meeting Group Name"; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(4; Description; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Created By"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(6; Date; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(7; Time; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "No.Series"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Meeting Ref No."; Code[20])
        {
            TableRelation = "Board Meetings1";
            DataClassification = ToBeClassified;
        }
        field(10; "Type of Meeting"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Full Board,Special Full Board';
            OptionMembers = " ","Full Board","Special Full Board";
        }
    }
    keys
    {
        key(Key1; "Resolution No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(Title; "Meeting Ref No.")
        {
        }
    }

    var
        Committees1: Record "Board Committees1";
        PurchSetup: Record "Purchases & Payables Setup";
        NoSeriesMgt: Codeunit "No. Series";
        CashMgt: Record "Cash Management Setup";

    trigger OnInsert()
    begin
        IF "Resolution No." = '' THEN BEGIN
          CashMgt.GET;
          CashMgt.TESTFIELD(CashMgt."Resolutions Nos");
          if "Resolution No." = '' then begin
              "No.Series" := CashMgt."Resolutions Nos";
              if NoSeriesMgt.AreRelated(CashMgt."Resolutions Nos", xRec."No.Series") then
                  "No.Series" := xRec."No.Series";
              "Resolution No." := NoSeriesMgt.GetNextNo("No.Series", 0D);
          end else
              NoSeriesMgt.TestManual(CashMgt."Resolutions Nos");
        END;

        "Created By":=USERID;
        Date:=TODAY;
        Time:=Time;
    end;
}

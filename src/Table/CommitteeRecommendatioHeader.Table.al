table 55017 "Committee Recommendatio Header"
{

    fields
    {
        field(1; "Recommendation No"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Meeting Group"; Code[50])
        {
            TableRelation = "Board Committees";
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
        field(6; "Date of the Meeting"; Date)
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
            TableRelation = "Board Meetings";
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Recommendation No")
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
        Committees1: Record "Board Committees";
        PurchSetup: Record "Purchases & Payables Setup";
        NoSeriesMgt: Codeunit "No. Series";
        CashMgt: Record "Cash Management Setup";

    trigger OnInsert()
    begin
        IF "Recommendation No" = '' THEN BEGIN
          CashMgt.GET;
          CashMgt.TESTFIELD(CashMgt."Recommendation No.");
          if "Recommendation No" = '' then begin
              "No.Series" := CashMgt."Recommendation No.";
              if NoSeriesMgt.AreRelated(CashMgt."Recommendation No.", xRec."No.Series") then
                  "No.Series" := xRec."No.Series";
              "Recommendation No" := NoSeriesMgt.GetNextNo("No.Series", 0D);
          end else
              NoSeriesMgt.TestManual(CashMgt."Recommendation No.");
        END;

        "Created By":=USERID;
        "Date of the Meeting":=TODAY;
        Time:=Time;
    end;
}

table 56037 "Case Schedule"
{

    fields
    {
        field(1; "Case ID"; Code[20])
        {

            trigger OnValidate()
            begin
                IF "Case ID"<> xRec."Case ID" THEN BEGIN
                NoSetup.GET;
                NoSeriesMgt.TestManual(NoSetup."Case Nos");
                "No. Series" := '';
                END;
            end;
        }
        field(2; "Court Date"; Date)
        {
        }
        field(3; "Type of Proceedings"; Code[10])
        {
            TableRelation = "Case Document Types".Code;

            trigger OnValidate()
            begin
                IF proceed.GET("Type of Proceedings") THEN
                "Proceedings Description":=proceed.Description;
            end;
        }
        field(4; "Proceedings Description"; Text[60])
        {
        }
        field(5; "Date Created"; Date)
        {
            Editable = false;
        }
        field(6; "Time Created"; Date)
        {
            Editable = false;
        }
        field(7; "Created By"; Code[20])
        {
            Editable = false;
        }
        field(8; "No. Series"; Code[20])
        {
        }
    }
    keys
    {
        key(Key1; "Case ID")
        {
            Clustered = true;
        }
    }

    var
        NoSetup: Record "Copyright Setup";
        NoSeriesMgt: Codeunit "No. Series";
        proceed: Record "Case Document Types";

    trigger OnInsert()
    begin
        IF "Case ID"= '' THEN BEGIN
          NoSetup.GET;
          NoSetup.TESTFIELD(NoSetup."Case Nos");
          if "Case ID" = '' then begin
              "No. Series" := NoSetup."Case Nos";
              if NoSeriesMgt.AreRelated(NoSetup."Case Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "Case ID" := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(NoSetup."Case Nos");
        END;

        "Date Created":=TODAY;
        "Created By":=USERID;
        "Time Created":="Time Created";
    end;
}

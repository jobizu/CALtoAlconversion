table 56039 "Case File Movement Register"
{

    fields
    {
        field(1; Code; Code[20])
        {

            trigger OnValidate()
            begin
                IF Code<> xRec.Code THEN BEGIN
                NoSetup.GET;
                NoSeriesMgt.TestManual(NoSetup."Case File Movement Nos");
                "No. Series" := '';
                END;
            end;
        }
        field(2; "Movement Reason Code"; Code[20])
        {
            TableRelation = "Movement Reasons set-ups".Code;

            trigger OnValidate()
            begin
                IF Movmnt.GET("Movement Reason Code") THEN
                "Movement Reason":=Movmnt.Description;
            end;
        }
        field(3; "Movement Reason"; Code[20])
        {
            Editable = false;
        }
        field(4; "Case ID"; Code[20])
        {
            TableRelation = "Case File"."Case ID";
        }
        field(5; "Source Type"; Option)
        {
            OptionCaption = 'registry,legal,enforcement';
            OptionMembers = registry,legal,enforcement;
        }
        field(6; "Source No"; Code[20])
        {
            TableRelation = Employee;
        }
        field(7; "Destination Type"; Option)
        {
            OptionCaption = 'registry,legal,enforcement';
            OptionMembers = registry,legal,enforcement;
        }
        field(8; "Destination No"; Code[20])
        {
            TableRelation = Employee;
        }
        field(9; "Transaction Date"; Date)
        {
        }
        field(10; "Date Created"; Date)
        {
            Editable = false;
        }
        field(11; "Time Created"; Date)
        {
            Editable = false;
        }
        field(12; "Created By"; Code[30])
        {
            Editable = false;
        }
        field(13; "No. Series"; Code[20])
        {
        }
        field(14; "Requested By"; Code[60])
        {
        }
        field(15; "Issued by"; Code[60])
        {
        }
        field(16; "Current Location"; Code[20])
        {
        }
    }
    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
    }

    var
        NoSetup: Record "Copyright Setup";
        NoSeriesMgt: Codeunit "No. Series";
        Movmnt: Record "Movement Reasons set-ups";

    trigger OnInsert()
    begin
        IF Code= '' THEN BEGIN
          NoSetup.GET;
          NoSetup.TESTFIELD(NoSetup."Case File Movement Nos");
          if Code = '' then begin
              "No. Series" := NoSetup."Case File Movement Nos";
              if NoSeriesMgt.AreRelated(NoSetup."Case File Movement Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              Code := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(NoSetup."Case File Movement Nos");
        END;

        "Date Created":=TODAY;
        "Created By":=USERID;
        "Time Created":="Time Created";
    end;
}

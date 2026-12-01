table 50015 "Service Items"
{
    LookupPageId = "Service Item Lists";
    DrillDownPageId = "Service Item Lists";

    fields
    {
        field(1; "Service Code"; Code[20])
        {
            Editable = true;

            trigger OnValidate()
            begin

                IF "Service Code" <> xRec."Service Code"THEN BEGIN
                Glsetup.GET;
                 NoSeriesMgt.TestManual(Glsetup."Service Nos.");
                 "No. Series" := '';
                END;
            end;
        }
        field(2; "Service Name"; Text[100])
        {
        }
        field(3; "G/L Account"; Code[10])
        {
            TableRelation = "G/L Account";

            trigger OnValidate()
            begin
                IF GlAcount.GET("G/L Account") THEN BEGIN
                "G/L Account Name":=GlAcount.Name;
                END;
            end;
        }
        field(4; "G/L Account Name"; Text[100])
        {
        }
        field(107; "No. Series"; Code[10])
        {
            TableRelation = "No. Series";
            Caption = 'No. Series';
            Editable = false;
        }
        field(108; Capex; Boolean)
        {
        }
    }
    keys
    {
        key(Key1; "Service Code", "Service Name")
        {
            Clustered = true;
        }
    }

    var
        GlAcount: Record "G/L Account";
        NoSeriesMgt: Codeunit "No. Series";
        Glsetup: Record "General Ledger Setup";

    trigger OnInsert()
    begin
        IF "Service Code" = '' THEN
        BEGIN
          Glsetup.GET;
          Glsetup.TESTFIELD(Glsetup."Service Nos.");
          if "Service Code" = '' then begin
              "No. Series" := Glsetup."Service Nos.";
              if NoSeriesMgt.AreRelated(Glsetup."Service Nos.", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "Service Code" := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(Glsetup."Service Nos.");
        END;
    end;
}

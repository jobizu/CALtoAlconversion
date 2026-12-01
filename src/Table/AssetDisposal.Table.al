table 70042 "Asset Disposal"
{

    fields
    {
        field(1; "Disposal No"; Code[10])
        {
        }
        field(2; Description; Text[100])
        {
        }
        field(3; "Asset Code"; Code[10])
        {
            TableRelation = if ("Item/Fixed Asset" = const("Fixed Asset")) "Fixed Asset" else if ("Item/Fixed Asset" = const("Store Item")) Item;

            trigger OnValidate()
            begin
                FARec.RESET;
                IF FARec.GET("Asset Code") THEN
                 BEGIN
                  "Asset Name" := FARec.Description;
                  //"Valuation Amount":= FARec."Valuation Amount";
                 END;
            end;
        }
        field(4; "Language Code (Default)"; Code[10])
        {
        }
        field(5; Attachement; Option)
        {
            OptionMembers = No,Yes;
        }
        field(6; "No. Series"; Code[10])
        {
            TableRelation = "No. Series";
        }
        field(7; "Committee Code"; Code[10])
        {
            TableRelation = "Tender Commitee Appointment1";
        }
        field(8; Status; Option)
        {
            OptionCaption = 'Open,Released,Pending Approval,Pending Prepayment,Rejected,Payment Processing';
            OptionMembers = Open,Released,"Pending Approval","Pending Prepayment",Rejected,"Payment Processing";
            Editable = false;
        }
        field(9; "Asset Name"; Text[100])
        {
        }
        field(10; "Valuation Amount"; Decimal)
        {
        }
        field(11; "Committee Recommendations"; Text[250])
        {
        }
        field(12; "Item/Fixed Asset"; Option)
        {
            OptionCaption = ' ,Store Item,Fixed Asset';
            OptionMembers = " ","Store Item","Fixed Asset";
        }
    }
    keys
    {
        key(Key1; "Disposal No")
        {
            Clustered = true;
        }
    }

    var
        FARec: Record "Fixed Asset";
        PurchSetup: Record "Purchases & Payables Setup";
        NoSeriesMgt: Codeunit "No. Series";

    trigger OnInsert()
    begin
        IF "Disposal No" = '' THEN BEGIN
          PurchSetup.GET;
          PurchSetup.TESTFIELD("Asset Disposal Nos");
          if "Disposal No" = '' then begin
              "No. Series" := PurchSetup."Asset Disposal Nos";
              if NoSeriesMgt.AreRelated(PurchSetup."Asset Disposal Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "Disposal No" := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(PurchSetup."Asset Disposal Nos");
        END;
    end;
}

table 69247 "Medical Claim Header1"
{
    // BC29: Page 'Missing Page 51511484' is missing
    // LookupPageId = "Missing Page 51511484";
    // BC29: Page 'Missing Page 51511484' is missing
    // DrillDownPageId = "Missing Page 51511484";

    fields
    {
        field(1; "Claim No"; Code[20])
        {
        }
        field(2; "Claim Date"; Date)
        {
        }
        field(3; "Service Provider"; Code[20])
        {
            TableRelation = Vendor;

            trigger OnValidate()
            begin
                IF VendorRec.GET("Service Provider") THEN
                "Service Provider Name":=VendorRec.Name;
            end;
        }
        field(4; "Service Provider Name"; Text[100])
        {
        }
        field(5; "No. Series"; Code[10])
        {
        }
        field(6; Claimant; Option)
        {
            OptionMembers = " ","Service Provider",Employee;
        }
        field(7; Amount; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Claim Line".Amount where("Claim No" = field("Claim No")));
            Editable = false;
        }
        field(8; Settled; Boolean)
        {
        }
        field(9; "Cheque No"; Code[20])
        {
        }
        field(10; Status; Option)
        {
            OptionMembers = Open,Released,"Pending Approval","Pending Prepayment",Rejected;
        }
        field(11; "Transferred to Journal"; Boolean)
        {
        }
        field(12; "No. of Approvals"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Approval Entry" where("Table ID" = const(51511183), "Document No." = field("Claim No")));
        }
        field(13; "Fiscal Year"; Code[50])
        {
            TableRelation = "G/L Budget Name".Name;
        }
    }
    keys
    {
        key(Key1; "Claim No")
        {
            Clustered = true;
        }
    }

    var
        VendorRec: Record Vendor;
        HumanResSetup: Record "Human Resources Setup";
        NoSeriesMgt: Codeunit "No. Series";
        GLSetup: Record "General Ledger Setup";

    trigger OnInsert()
    begin
        IF "Claim No" = '' THEN BEGIN
          HumanResSetup.GET;
          HumanResSetup.TESTFIELD(HumanResSetup."Medical Claim Nos");
          if "Claim No" = '' then begin
              "No. Series" := HumanResSetup."Medical Claim Nos";
              if NoSeriesMgt.AreRelated(HumanResSetup."Medical Claim Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "Claim No" := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(HumanResSetup."Medical Claim Nos");
        END;

        "Claim Date":=TODAY;
        //ERROR("Claim No");

        GLSetup.RESET;
        GLSetup.GET;
        "Fiscal Year":=GLSetup."Current Budget";
    end;
}

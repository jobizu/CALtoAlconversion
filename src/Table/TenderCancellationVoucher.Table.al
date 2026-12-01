table 70212 "Tender Cancellation Voucher"
{

    fields
    {
        field(1; "Document No"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Document Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Invitation Notice No"; Code[30])
        {
            TableRelation = "Standard Purchase Code".Code;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IFS.RESET;
                IFS.SETRANGE(Code,"Invitation Notice No");
                IF IFS.FINDSET THEN BEGIN
                  "Tender No.":=IFS."External Document No";
                  "Tender No.":=IFS.Description;
                  END;
            end;
        }
        field(4; "Tender No."; Code[80])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(5; "Tender Name"; Text[100])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(6; "Cancel Reason Code"; Code[50])
        {
            TableRelation = "Tender Cancel Reason Code".Code;
            DataClassification = ToBeClassified;
        }
        field(7; Description; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Approval Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Pending Approval,Released';
            OptionMembers = Open,"Pending Approval",Released;
        }
        field(9; Posted; Boolean)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(10; "Created by"; Code[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(11; "Created Date/Time"; DateTime)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(12; "No. Series"; Code[10])
        {
            Enabled = false;
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
            Caption = 'No. Series';
            Editable = false;
        }
    }
    keys
    {
        key(Key1; "Document No")
        {
            Clustered = true;
        }
    }

    var
        IFS: Record "Standard Purchase Code";
        PurchSetup: Record "Procurement Setup";
        NoSeriesMgt: Codeunit "No. Series";

    trigger OnInsert()
    begin
        IF "Document No" = '' THEN BEGIN
          PurchSetup.GET;
          PurchSetup.TESTFIELD("Tender Cancellation Nos");
          if "Document No" = '' then begin
              "No. Series" := PurchSetup."Tender Cancellation Nos";
              if NoSeriesMgt.AreRelated(PurchSetup."Tender Cancellation Nos", xRec."Document No") then
                  "No. Series" := xRec."Document No";
              "Document No" := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(PurchSetup."Tender Cancellation Nos");

        END;


        "Created by":=USERID;
        "Created Date/Time":=CURRENTDATETIME;
    end;
}

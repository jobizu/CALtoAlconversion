table 59070 "File Movement Header"
{

    fields
    {
        field(1; "No."; Code[20])
        {
            Editable = false;

            trigger OnValidate()
            begin
                /*IF No<>'' THEN
                  BEGIN
                    SalessSetup.TESTFIELD("No.");
                    NoMgt.TestManual(SalessSetup."Disposal No.");
                     "No Series":=''
                    END;*/
            end;
        }
        field(2; "File Number"; Code[40])
        {
        }
        field(3; "File Name"; Text[100])
        {
        }
        field(4; "Account No."; Code[40])
        {
            TableRelation = Vendor."No.";

            trigger OnValidate()
            begin
                Vendor.RESET;
                Vendor.SETRANGE(Vendor."No.","Account No.");
                IF Vendor.FIND('-') THEN
                  "Account Name":=Vendor.Name;
            end;
        }
        field(5; "Account Name"; Text[50])
        {
            Editable = false;
        }
        field(6; "Date Requested"; Date)
        {
            Editable = false;
        }
        field(7; "Requested By"; Code[50])
        {
            Editable = false;
        }
        field(8; "Date Retrieved"; Date)
        {
        }
        field(9; "Responsiblity Center"; Code[50])
        {
            TableRelation = "Responsibility Center".Code;
        }
        field(10; "Expected Return Date"; Date)
        {
            Editable = false;
        }
        field(11; "Duration Requested"; DateFormula)
        {

            trigger OnValidate()
            begin
                "Expected Return Date":=CALCDATE("Duration Requested",TODAY);
            end;
        }
        field(12; "Date Returned"; Date)
        {
        }
        field(13; "File Location"; Code[40])
        {
            TableRelation = "File Locations Setup".Location;
        }
        field(14; "Current File Location"; Code[40])
        {
            TableRelation = "File Locations Setup".Location;
            Editable = false;
        }
        field(15; "Retrieved By"; Code[40])
        {
        }
        field(16; "Returned By"; Code[40])
        {
        }
        field(17; "Global Dimension 1 Code"; Code[40])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = filter(1));
        }
        field(18; "Global Dimension 2 Code"; Code[40])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = filter(2));
        }
        field(19; Status; Option)
        {
            InitValue = Open;
            OptionCaption = ',Open,Pending Approval,Approved,Issued,Returned,Transferred';
            OptionMembers = " ",Open,"Pending Approval",Approved,Issued,Returned,Transferred;
        }
        field(20; "User ID"; Code[40])
        {
            Editable = false;
        }
        field(21; "Issuing File Location"; Code[40])
        {
            InitValue = 'REGISTRY';
            TableRelation = "File Locations Setup".Location;
            Editable = true;
        }
        field(22; "No. Series"; Code[20])
        {
        }
        field(23; "File Movement Status"; Option)
        {
            InitValue = Open;
            OptionCaption = 'Open,Issued,Returned,Transferred';
            OptionMembers = Open,Issued,Returned,Transferred;
            Editable = false;
        }
        field(24; "Recieved By"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    var
        GenLedgerSetup: Record "General Ledger Setup";
        NoSeriesMgt: Codeunit "No. Series";
        Vendor: Record Vendor;
        FileSetup: Record "File Locations Setup";
        FileMovementLine: Record "File Movement Line";

    trigger OnInsert()
    begin
        IF "No." = '' THEN BEGIN
           GenLedgerSetup.GET;
            GenLedgerSetup.TESTFIELD(GenLedgerSetup."File Movement Nos");
          if "No." = '' then begin
              "No. Series" := GenLedgerSetup."File Movement Nos";
              if NoSeriesMgt.AreRelated(GenLedgerSetup."File Movement Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(GenLedgerSetup."File Movement Nos");
        END;

        //Set To Defaut On Insert A New Rec-Kimoo
        "Date Requested":=TODAY;
        "User ID":=USERID;
        "Requested By":=USERID;
        "Issuing File Location":='REGISTRY';


        FileMovementLine.RESET;
        FileMovementLine.SETRANGE("File Type", "File Number");
        IF FileMovementLine.FIND('-') THEN BEGIN
          "File Number":=FileMovementLine."File Type";
          "File Name":=FileMovementLine."File Name";

        END;
    end;

    trigger OnModify()
    begin
        //ERROR('You do not have permissions to modify this record, Please contact the system administrator');
    end;

    trigger OnDelete()
    begin
        ERROR('You do not have permissions to delete this record, Please contact the system administrator');
    end;

    trigger OnRename()
    begin
        //ERROR('You do not have permissions to rename this record, Please contact the system administrator');
    end;
}

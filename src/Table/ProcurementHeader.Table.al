table 70012 "Procurement Header"
{

    fields
    {
        field(1; No; Code[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(2; "Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(3; "End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(4; Description; Text[60])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Created By"; Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(6; "Date Created"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(7; "Time Created"; Time)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(8; "Department Filter"; Code[20])
        {
            FieldClass = FlowFilter;
        }
        field(9; Status; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'New,Pending Approval,Approved,Rejected';
            OptionMembers = New,"Pending Approval",Approved,Rejected;
        }
        field(10; "Budget Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Approved,Revised,Sublimentary';
            OptionMembers = Approved,Revised,Sublimentary;
        }
        field(11; Select; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Budget Plan Posted"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(13; "No. Series"; Code[20])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
            Caption = 'No. Series';
            Editable = false;
        }
        field(14; "Echequer Job ID"; Code[20])
        {
            TableRelation = Job."No.";
            DataClassification = ToBeClassified;
        }
        field(15; "Financial Year Code"; Code[20])
        {
            TableRelation = "Financial Year Code";
            DataClassification = ToBeClassified;
        }
        field(16; "Archive Document"; Boolean)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF CONFIRM('Are you sure you want to archive this Procurement plan No '+ No +' ?')=TRUE THEN BEGIN
                  MESSAGE('Document archived successfully');
                  END;

            end;
        }
        field(17; "Archived By"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Archived Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(19; "Archived Time"; Time)
        {
            DataClassification = ToBeClassified;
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
        PurchSetup: Record "Purchases & Payables Setup";
        NoSeriesMgt: Codeunit "No. Series";

    trigger OnInsert()
    begin

        IF No = '' THEN BEGIN

          PurchSetup.GET;
          PurchSetup.TESTFIELD("Procument Plan Nos");
          if No = '' then begin
              "No. Series" := PurchSetup."Procument Plan Nos";
              if NoSeriesMgt.AreRelated(PurchSetup."Procument Plan Nos", xRec.No) then
                  "No. Series" := xRec.No;
              No := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(PurchSetup."Procument Plan Nos");
        END;
        "Created By":=USERID;
        "Time Created":=TIME;
        "Date Created":=TODAY;
    end;
}

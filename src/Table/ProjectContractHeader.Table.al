table 65029 "Project Contract Header"
{
    LookupPageId = "Projects List";
    DrillDownPageId = "Projects List";

    fields
    {
        field(1; "Project Contract No"; Code[30])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin


                IF "Project Contract No" <> xRec."Project Contract No" THEN BEGIN
                   GrantsSetup.GET;
                  NoSeriesMgt.TestManual( GrantsSetup."Project Contract Nos");
                  "No. Series" := '';
                END;
            end;
        }
        field(2; "Grant Application ID"; Code[50])
        {
            TableRelation = "Grant Funding Application" where("Application Status" = const(Won));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                GFA.RESET;
                GFA.SETRANGE("Application No","Grant Application ID");
                IF GFA.FIND('-') THEN BEGIN
                   GFA.CALCFIELDS("Principal Investigator");
                   "Primary Contract Customer No":=GFA."Grantor No.";
                   Name:=GFA."Grantor Name";
                   Address:=GFA.Address;
                   "Address 2":=GFA.Address2;
                   "Post Code":=GFA."Post Code";
                   City:=GFA.City;
                   "Phone No.":=GFA."Phone No";
                   //Email:=GFA.
                   "Responsibility Center":=GFA."Research Center";
                   "Principal Investigator":=GFA."Principal Investigator";
                   "Currency Code":=GFA."Currency Code";
                   //"Grant Administrator":=GFA

                   //"Country/Region Code":=

                  END;
            end;
        }
        field(3; "External Contract No"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(4; Description; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Primary Contract Customer No"; Code[50])
        {
            TableRelation = Customer."No." where("Funding Class" = const(Grant));
            DataClassification = ToBeClassified;
        }
        field(6; "Contact No."; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(7; Name; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(8; Address; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Address 2"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Post Code"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(11; City; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Country/Region Code"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(13; Contact; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(14; "Phone No."; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(15; Email; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Responsibility Center"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(17; "Principal Investigator"; Code[50])
        {
            TableRelation = Resource where("Researcher?" = const(true));
            DataClassification = ToBeClassified;
        }
        field(18; "Grant Administrator"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(19; "Award Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Prime Recipient,Sub-Recipient';
            OptionMembers = "Prime Recipient","Sub-Recipient";
        }
        field(20; "Primary Funding Sponsor ID"; Code[50])
        {
            TableRelation = Customer where("Funding Class" = const(Grant));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF Cust.GET("Primary Funding Sponsor ID") THEN BEGIN
                  "Primary Sponsor Name":=Cust.Name;
                  END;
            end;
        }
        field(21; "Primary Sponsor Name"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(22; "Contract Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(23; "Contract End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(24; "Contract Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Signed,Cancelled';
            OptionMembers = Signed,Cancelled;
        }
        field(25; "Approval Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Pending Approval,Released,Rejected';
            OptionMembers = Open,"Pending Approval",Released,Rejected;
        }
        field(26; "Created By"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(27; "Created On"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(28; "No. Series"; Code[20])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
            Caption = 'No. Series';
            Editable = false;
        }
        field(29; "Currency Code"; Code[50])
        {
            TableRelation = Currency;
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Project Contract No")
        {
            Clustered = true;
        }
    }

    var
        NoSeriesMgt: Codeunit "No. Series";
        GrantsSetup: Record "Grants Setup";
        GFA: Record "Grant Funding Application";
        Cust: Record Customer;

    trigger OnInsert()
    begin
        IF "Project Contract No" = '' THEN BEGIN
          GrantsSetup.GET;
          GrantsSetup.TESTFIELD("Project Contract Nos");
          if "Project Contract No" = '' then begin
              "No. Series" := GrantsSetup."Project Contract Nos";
              if NoSeriesMgt.AreRelated(GrantsSetup."Project Contract Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "Project Contract No" := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(GrantsSetup."Project Contract Nos");
        END;

        "Created On":=TODAY;
        "Created By":=USERID;
    end;
}

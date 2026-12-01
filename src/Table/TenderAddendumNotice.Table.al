table 70203 "Tender Addendum Notice"
{

    fields
    {
        field(1; "Addendum Notice No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Document Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Invitation Notice No."; Code[30])
        {
            TableRelation = "Standard Purchase Code".Code;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IFS.RESET;
                IFS.SETRANGE(Code,"Invitation Notice No.");
                IF IFS.FINDSET THEN BEGIN
                  Description:="Invitation Notice No."+'_'+'Tender Addendum Notice';
                  "Tender No":=IFS."External Document No";
                  "Document Date":=TODAY;
                  "Tender Description":=IFS."Tender Name";
                  "Responsibility Center":=IFS."Responsibility Center";
                  "Original Submission Start Date":=IFS."Submission Start Date";
                  "Original Submission Start Time":=IFS."Submission Start Time";
                  "Original Submission End Date":=IFS."Submission End Date";
                  "Original Submission End Time":=IFS."Submission End Time";
                  "Original Bid Opening Date":=IFS."Bid Opening Date";
                  "Original Bid Opening Time":=IFS."Bid Opening Time";
                  "Original Prebid Meeting Date":=IFS."Mandatory Pre-bid Visit Date";

                  /*Description:="IFS Code"+'_'+'Prepid Meeting';
                  "Tender Description":=IFS."Tender Name";
                  "Pre-bid Purchaser Code":=IFS."Purchaser Code";
                  "Primary Region":=IFS."Requesting Region";
                  "Pre-bid Visit Date":=IFS."Mandatory Pre-bid Visit Date";
                  "Prebid Meeting Venue":=IFS."Prebid Meeting Address";*/
                  END;
            end;
        }
        field(4; Description; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Addendum Instructions"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Primary Addendum Type ID"; Code[30])
        {
            TableRelation = "Tender Addendum Type".Code;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Taddendum.RESET;
                Taddendum.SETRANGE(Code,"Primary Addendum Type ID");
                IF Taddendum.FINDSET THEN BEGIN
                  "Addendum Type Description":=Taddendum.Description;
                  END;
            end;
        }
        field(7; "Addendum Type Description"; Text[100])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(8; "Tender No"; Code[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(9; "Tender Description"; Text[250])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(10; "Responsibility Center"; Code[30])
        {
            TableRelation = "Responsibility Center".Code;
            DataClassification = ToBeClassified;
        }
        field(11; "New Submission Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Original Submission Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(13; "New Submission Start Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(14; "Original Submission Start Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(15; "New Submission End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Original Submission End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(17; "New Submission End Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Original Submission End Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(19; "Original Bid Opening Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(20; "New Bid Opening Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(21; "Original Bid Opening Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(22; "New Bid Opening Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(23; "Original Prebid Meeting Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(24; "New Prebid Meeting Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(25; "Document Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Draft,Published,Evaluation,Closed,Cancelled';
            OptionMembers = Draft,Published,Evaluation,Closed,Cancelled;
        }
        field(26; Status; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Status';
            OptionCaption = 'Open,Pending Approval,Released';
            OptionMembers = Open,"Pending Approval",Released;
            Editable = true;
        }
        field(27; Posted; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(28; "Created by"; Code[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(29; "Created Date/Time"; DateTime)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(30; "No. Series"; Code[10])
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
        key(Key1; "Addendum Notice No.")
        {
            Clustered = true;
        }
    }

    var
        PurchSetup: Record "Procurement Setup";
        NoSeriesMgt: Codeunit "No. Series";
        IFS: Record "Standard Purchase Code";
        Taddendum: Record "Tender Addendum Type";

    trigger OnInsert()
    begin
        IF "Addendum Notice No." = '' THEN BEGIN
          PurchSetup.GET;
          PurchSetup.TESTFIELD("Tender Addendum Notice");
          if "Addendum Notice No." = '' then begin
              "No. Series" := PurchSetup."Tender Addendum Notice";
              if NoSeriesMgt.AreRelated(PurchSetup."Tender Addendum Notice", xRec."Addendum Notice No.") then
                  "No. Series" := xRec."Addendum Notice No.";
              "Addendum Notice No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(PurchSetup."Tender Addendum Notice");

        END;


        "Created by":=USERID;
        "Created Date/Time":=CURRENTDATETIME;
    end;
}

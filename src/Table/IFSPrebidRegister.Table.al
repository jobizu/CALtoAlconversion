table 70154 "IFS Prebid Register"
{

    fields
    {
        field(1; Code; Code[30])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF Code<>'' THEN
                  BEGIN

                    ProcurementSetup.TESTFIELD("IFS Prebid Register");
                    NoMgt.TestManual(ProcurementSetup."IFS Prebid Register");
                     "No. Series":=''
                END;
            end;
        }
        field(2; "IFS Code"; Code[30])
        {
            TableRelation = "Standard Purchase Code";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IFS.RESET;
                IFS.SETRANGE(Code,"IFS Code");
                IF IFS.FINDSET THEN BEGIN
                  Description:="IFS Code"+'_'+'Prepid Meeting';
                  "Tender Description":=IFS."Tender Name";
                  "Pre-bid Purchaser Code":=IFS."Purchaser Code";
                  "Primary Region":=IFS."Requesting Region";
                  "Pre-bid Visit Date":=IFS."Mandatory Pre-bid Visit Date";
                  "Prebid Meeting Venue":=IFS."Prebid Meeting Address";
                  END;
            end;
        }
        field(3; Description; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Tender Description"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Pre-bid Visit Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Pre-bid Visit Start Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Pre-bid Visit End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Pre-bid Visit End Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Pre-bid Purchaser Code"; Code[30])
        {
            TableRelation = "Salesperson/Purchaser";
            DataClassification = ToBeClassified;
        }
        field(10; "No. of Bidders"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "No. of Prebid Attendees"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(12; "No. Series"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Created By"; Code[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(14; "Created Date"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(15; "Created Time"; Time)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(16; "Primary Region"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(17; "Tender External Document No"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Responsibility Center"; Code[30])
        {
            TableRelation = "Responsibility Center".Code;
            DataClassification = ToBeClassified;
        }
        field(19; "Document Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Active,Cancelled';
            OptionMembers = Active,Cancelled;
        }
        field(20; "Prebid Meeting Venue"; Code[50])
        {
            DataClassification = ToBeClassified;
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
        ProcurementSetup: Record "Procurement Setup";
        NoMgt: Codeunit "No. Series";
        IFS: Record "Standard Purchase Code";

    trigger OnInsert()
    begin
        IF Code='' THEN BEGIN
        ProcurementSetup.GET;
        ProcurementSetup.TESTFIELD("IFS Prebid Register");
        if Code = '' then begin
            "No. Series" := ProcurementSetup."IFS Prebid Register";
            if NoMgt.AreRelated(ProcurementSetup."IFS Prebid Register", xRec."No. Series") then
                "No. Series" := xRec."No. Series";
            Code := NoMgt.GetNextNo("No. Series", 0D);
        end else
            NoMgt.TestManual(ProcurementSetup."IFS Prebid Register");
        END;

        "Created By":=USERID;
        "Created Date":=TODAY;
        "Created Time":=TIME;
    end;
}

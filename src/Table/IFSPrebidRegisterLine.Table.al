table 70155 "IFS Prebid Register Line"
{

    fields
    {
        field(1; "Prebid Register ID"; Code[30])
        {
            TableRelation = "IFS Prebid Register".Code;
            DataClassification = ToBeClassified;
        }
        field(2; "IFS Code"; Code[30])
        {
            TableRelation = "Standard Purchase Code";
            DataClassification = ToBeClassified;
        }
        field(3; "Bidder No"; Code[20])
        {
            TableRelation = "Standard Vendor Purchase Code"."Vendor No.";
            DataClassification = ToBeClassified;
            Description = 'Linked to Bidder/Vendor No. that had shown an Intention to Respond (T175) for a given IFS';

            trigger OnValidate()
            begin
                Vend.RESET;
                Vend.SETRANGE("Vendor No.","Bidder No");
                IF Vend.FINDSET THEN BEGIN
                  "Name of Participating Bidder":=Vend."Vendor Name";
                   "Primary Email":=Vend."Primary Email";
                  END;
            end;
        }
        field(4; "Name of Participating Bidder"; Text[250])
        {
            DataClassification = ToBeClassified;
            Description = 'Bidder Name as recorded in the Intention to Bid';
        }
        field(5; "Primary Email"; Text[80])
        {
            DataClassification = ToBeClassified;
            Description = 'Linked to Vendor.Primary Email (It shall be used for vendor communications during the bidding process)';
        }
        field(6; "No. of Representatives"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("IFS Prebid Bidder Attendance" where("Bidder No" = field("Bidder No"), "Prebid Register ID" = field("Prebid Register ID"), "IFS Code" = field("IFS Code")));
            Description = 'Count Calcfield linked to the IFS Prebid Bidder Attendance Table (Filter based on Prebid Register ID and Bidder No.)';
            Editable = false;
        }
        field(7; Notified; Boolean)
        {
            DataClassification = ToBeClassified;
            Description = 'Field that indicates whether an email has been sent to the bidder to confirm partcipation in the prebid visit. It shall include a summary of the prebid meeting (Date held, time, venue etc), Bidder''s representative and summary of key clarifications made to the bidders)';
        }
        field(8; "Date/Time Notified"; Date)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Prebid Register ID", "IFS Code", "Bidder No")
        {
            Clustered = true;
        }
    }

    var
        Vend: Record "Standard Vendor Purchase Code";
        ProcurementSetup: Record "Procurement Setup";
        NoMgt: Codeunit "No. Series";
}

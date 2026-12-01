table 70176 "Bid Opening Bidder Attendance"
{

    fields
    {
        field(1; Code; Code[30])
        {
            TableRelation = "Bid Opening Register".Code;
            DataClassification = ToBeClassified;
        }
        field(2; "IFS Code"; Code[30])
        {
            TableRelation = "Standard Purchase Code";
            DataClassification = ToBeClassified;
        }
        field(3; "Vendor No."; Code[20])
        {
            TableRelation = Vendor."No.";
            DataClassification = ToBeClassified;
            Description = 'Linked to Bidder/Vendor No. that had shown an Intention to Respond (T175) for a given IFS';
        }
        field(4; "Bidder Representative Name"; Text[250])
        {
            DataClassification = ToBeClassified;
            Description = 'Bidder Name as recorded in the Intention to Bid';
        }
        field(5; "Representative Email"; Text[80])
        {
            DataClassification = ToBeClassified;
            Description = 'Linked to Vendor.Primary Email (It shall be used for vendor communications during the bidding process)';
        }
        field(6; "Representative Tel No"; Text[50])
        {
            DataClassification = ToBeClassified;
            Description = 'Count Calcfield linked to the IFS Prebid Bidder Attendance Table (Filter based on Prebid Register ID and Bidder No.)';
        }
        field(8; "Date/Time Notified"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Entry No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(10; Designation; Text[80])
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Notified By Email"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; Code, "Vendor No.", "Entry No", "IFS Code")
        {
            Clustered = true;
        }
    }

    var
        Vend: Record "Standard Vendor Purchase Code";
        ProcurementSetup: Record "Procurement Setup";
        NoMgt: Codeunit "No. Series";
        Vendor: Record Vendor;
}

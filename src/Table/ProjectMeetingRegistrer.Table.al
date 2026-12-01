table 56059 "Project Meeting Registrer"
{

    fields
    {
        field(1; "Meeting ID"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Meeting Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Pre-Kickoff,Analysis';
            OptionMembers = " ","Pre-Kickoff",Analysis;
        }
        field(3; "Project ID"; Code[10])
        {
            TableRelation = "ICT Project"."No.";
            DataClassification = ToBeClassified;
        }
        field(4; Description; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Project Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Contractor ID"; Code[10])
        {
            TableRelation = Vendor."No.";
            DataClassification = ToBeClassified;
        }
        field(7; Region; Code[10])
        {
            TableRelation = "Responsibility Center".Code where("Operating Unit Type" = const(Region));
            DataClassification = ToBeClassified;
        }
        field(8; "All Day Event"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Start Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(11; Duration; Duration)
        {
            DataClassification = ToBeClassified;
        }
        field(12; "End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(13; "End Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(14; "Venue/Location"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Project Manager"; Code[30])
        {
            TableRelation = "User Setup"."User ID";
            DataClassification = ToBeClassified;
        }
        field(16; "Created By"; Code[30])
        {
            TableRelation = "User Setup"."User ID";
            DataClassification = ToBeClassified;
        }
        field(17; "Created Date/Time"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(18; "No.Series"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(19; "Steering Committee No"; Code[10])
        {
            TableRelation = if ("Steering Committee Meeting" = const(true)) "IFS Tender Committee"."Document No." where("Reference Number" = const('1'));
            DataClassification = ToBeClassified;
        }
        field(20; "Steering Committee Meeting"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Meeting ID")
        {
            Clustered = true;
        }
    }

    var
        NoSeriesMgt: Codeunit "No. Series";
        ICT: Record "ICT Helpdesk Global Parameters";

    trigger OnInsert()
    begin
        IF "Meeting ID" = '' THEN BEGIN
         ICT.GET;
         ICT.TESTFIELD(ICT."Project Meeting Register Nos");
         if "Meeting ID" = '' then begin
             "No.Series" := ICT."Project Meeting Register Nos";
             if NoSeriesMgt.AreRelated(ICT."Project Meeting Register Nos", xRec."No.Series") then
                 "No.Series" := xRec."No.Series";
             "Meeting ID" := NoSeriesMgt.GetNextNo("No.Series", 0D);
         end else
             NoSeriesMgt.TestManual(ICT."Project Meeting Register Nos");
        END;
    end;
}

table 70026 "Tender Commitee Appointment1"
{
    LookupPageId = "Commitee Creation";
    DrillDownPageId = "Commitee Creation";

    fields
    {
        field(1; "Tender/Quotation No"; Code[50])
        {
            TableRelation = "Procurement Request";

            trigger OnValidate()
            begin
                IF TenderRec.GET("Tender/Quotation No") THEN
                 BEGIN
                 Title:=TenderRec.Title;
                 END;
            end;
        }
        field(2; "Committee ID"; Code[20])
        {
            TableRelation = "Procurement Committee";

            trigger OnValidate()
            begin
                IF ProcurementComittee.GET("Committee ID") THEN
                BEGIN
                   "Committee Name":=ProcurementComittee.Description;

                END;
            end;
        }
        field(3; "Committee Name"; Text[30])
        {
            Editable = false;
        }
        field(4; "Creation Date"; Date)
        {
        }
        field(5; "User ID"; Code[70])
        {
        }
        field(6; Title; Text[250])
        {
        }
        field(7; "Appointment No"; Code[20])
        {
        }
        field(8; "No. Series"; Code[10])
        {
        }
        field(9; Status; Option)
        {
            OptionMembers = Open,Released,"Pending Approval","Pending Prepayment";
        }
        field(10; "No of Members"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Commitee Members" where("Appointment No" = field("Appointment No")));
            Editable = false;
        }
        field(11; Location; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50000; "Deadline For Report Submission"; Date)
        {
        }
        field(50001; Description; Text[250])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Appointment No")
        {
            Clustered = true;
        }
    }

    var
        ProcurementComittee: Record "Procurement Committee";
        TenderRec: Record "Procurement Request";
        PurchSetup: Record "Purchases & Payables Setup";
        NoSeriesMgt: Codeunit "No. Series";

    trigger OnInsert()
    begin
         PurchSetup.GET;
         PurchSetup.TESTFIELD(PurchSetup."Appointment Nos.");
         if "Appointment No" = '' then begin
             "No. Series" := PurchSetup."Appointment Nos.";
             if NoSeriesMgt.AreRelated(PurchSetup."Appointment Nos.", xRec."No. Series") then
                 "No. Series" := xRec."No. Series";
             "Appointment No" := NoSeriesMgt.GetNextNo("No. Series", 0D);
         end else
             NoSeriesMgt.TestManual(PurchSetup."Appointment Nos.");


        "Creation Date":=TODAY;
        "User ID":=USERID;
    end;
}

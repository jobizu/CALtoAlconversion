table 72174 "Inspection & Payment Header"
{

    fields
    {
        field(1; "Document No"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Measurement Sheeet,Works Inspection,Payment Certificate';
            OptionMembers = " ","Measurement Sheeet","Works Inspection","Payment Certificate";
        }
        field(3; "Document Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Purchase Contract ID"; Code[20])
        {
            TableRelation = "Purchase Header"."No." where("Document Type" = filter("Blanket Order"), Status = const(Released));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                PurchaseHeader.RESET;
                PurchaseHeader.SETRANGE(PurchaseHeader."No.","Purchase Contract ID");
                IF PurchaseHeader.FINDSET THEN
                  BEGIN
                    "Contract Sum":=PurchaseHeader."Read-out Bid Price (A)";
                    "Contractor No.":=PurchaseHeader."Buy-from Vendor No.";
                    VALIDATE("Contractor No.");
                    "Project ID":=PurchaseHeader.Job;
                    VALIDATE("Project ID");

                  END;
            end;
        }
        field(5; "Project ID"; Code[20])
        {
            TableRelation = Job."No.";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Job.RESET;
                Job.SETRANGE(Job."No.","Project ID");
                IF Job.FINDSET THEN BEGIN
                  "Project Name":=Job.Description;
                  "Project Start Date":=Job."Starting Date";
                  "Project End Date":=Job."Ending Date";
                  END;

                Description:=FORMAT("Document Type")+' '+'for' +"Purchase Contract ID"+' '+'Project ID'+' '+"Project ID";
            end;
        }
        field(6; Description; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Contractor No."; Code[20])
        {
            TableRelation = Vendor."No.";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Vendor.RESET;
                Vendor.SETRANGE("No.","Contractor No.");
                IF Vendor.FINDSET THEN BEGIN
                  "Contractor Name":=Vendor.Name;
                  END;
            end;
        }
        field(8; "Contractor Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Contract Sum"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'Award Tender Sum Inc Taxes (LCY)';
        }
        field(10; "Project Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Project Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Project End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(13; Status; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Open,Pending Approval,Released,Rejected';
            OptionMembers = " ",Open,"Pending Approval",Released,Rejected;
        }
        field(14; Posted; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Created By"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Created DateTime"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(17; "No Series"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Line No"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(19; "Measurement Sheet No"; Code[20])
        {
            TableRelation = "Inspection & Payment Header"."Document No" where("Document Type" = filter("Measurement Sheeet"));
            DataClassification = ToBeClassified;
        }
        field(20; "Inspection Sheet No"; Code[20])
        {
            TableRelation = "Inspection & Payment Header"."Document No" where("Document Type" = filter("Works Inspection"));
            DataClassification = ToBeClassified;
        }
        field(21; "Inspection Committee No."; Code[20])
        {
            TableRelation = "IFS Tender Committee";
            DataClassification = ToBeClassified;
        }
        field(22; "Rejection Comments"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Document No", "Document Type")
        {
            Clustered = true;
        }
    }

    var
        // BC29: Table 'Missing Table 72102' is missing
        // RoadManagementSetup: Record "Missing Table 72102";
        NoSeriesManagement: Codeunit "No. Series";
        PurchaseHeader: Record "Purchase Header";
        Job: Record Job;
        Vendor: Record Vendor;
        JobPlanningLine: Record "Job Planning Line";
        // BC29: Table 'Missing Table 72175' is missing
        // InspectionPaymentLine: Record "Missing Table 72175";

    procedure FnPopulateLines()
    begin
    end;

    trigger OnInsert()
    begin
        "Created By":=USERID;
        "Created DateTime":=CREATEDATETIME(TODAY,TIME);
        "Document Date":=TODAY;
        Status:=Status::Open;

        // BC29: Table 72102 (Road Management Setup) is missing
        // RoadManagementSetup.GET;
        IF "Document No"=''THEN BEGIN
          IF "Document Type"="Document Type"::"Measurement Sheeet" THEN BEGIN
            // BC29: Table 72102 (Road Management Setup) is missing
            // RoadManagementSetup.TESTFIELD("Measurement Sheet Nos");
            // if "Document No" = '' then begin
                // Rec."No Series" := RoadManagementSetup."Measurement Sheet Nos";
                // if NoSeriesManagement.AreRelated(RoadManagementSetup."Measurement Sheet Nos", xRec."No Series") then
                    // Rec."No Series" := xRec."No Series";
                // "Document No" := NoSeriesManagement.GetNextNo(Rec."No Series", TODAY);
            // end else
                // NoSeriesManagement.TestManual(RoadManagementSetup."Measurement Sheet Nos");
            END;
            END;

        IF "Document No"=''THEN BEGIN
        IF "Document Type"="Document Type"::"Works Inspection" THEN BEGIN
            // BC29: Table 72102 (Road Management Setup) is missing
            // RoadManagementSetup.TESTFIELD("Inspection Nos");
            // if "Document No" = '' then begin
                // Rec."No Series" := RoadManagementSetup."Inspection Nos";
                // if NoSeriesManagement.AreRelated(RoadManagementSetup."Inspection Nos", xRec."No Series") then
                    // Rec."No Series" := xRec."No Series";
                // "Document No" := NoSeriesManagement.GetNextNo(Rec."No Series", TODAY);
            // end else
                // NoSeriesManagement.TestManual(RoadManagementSetup."Inspection Nos");
            END;
            END;

        IF "Document No"=''THEN BEGIN
        IF "Document Type"="Document Type"::"Payment Certificate" THEN BEGIN
            // BC29: Table 72102 (Road Management Setup) is missing
            // RoadManagementSetup.TESTFIELD("Payment Certificate Nos");
            // if "Document No" = '' then begin
                // Rec."No Series" := RoadManagementSetup."Payment Certificate Nos";
                // if NoSeriesManagement.AreRelated(RoadManagementSetup."Payment Certificate Nos", xRec."No Series") then
                    // Rec."No Series" := xRec."No Series";
                // "Document No" := NoSeriesManagement.GetNextNo(Rec."No Series", TODAY);
            // end else
                // NoSeriesManagement.TestManual(RoadManagementSetup."Payment Certificate Nos");
            END;
          END;
    end;
}

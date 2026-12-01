table 70195 "Prequalification Score Header"
{

    fields
    {
        field(1; Code; Code[30])
        {
            DataClassification = ToBeClassified;
            Editable = false;

            trigger OnValidate()
            begin
                IF Code<>'' THEN
                  BEGIN

                    ProcurementSetup.GET;
                    ProcurementSetup.TESTFIELD("Prequalification Score Header");
                    NoMgt.TestManual(ProcurementSetup."Prequalification Score Header");
                     "No. Series":=''
                 END;
            end;
        }
        field(2; "Document Date"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = true;
        }
        field(3; "Prequalification Evaluation Te"; Code[20])
        {
            TableRelation = "Supplier Rating Template".Code where("Template Type" = const("Prequalification Scoring"));
            DataClassification = ToBeClassified;
            Caption = 'Prequalification Evaluation Template ID';
            Description = 'Prequalification Evaluation Template ID';
        }
        field(4; "Evaluation Lead"; Code[20])
        {
            TableRelation = Resource."No.";
            DataClassification = ToBeClassified;
            Description = 'Linked to Resource Table (To handle both staff and non-staff evaluation committee members)';

            trigger OnValidate()
            var
                Resources: Record Resource;
            begin
                Resources.GET;
                Resources.SETRANGE("No.","Evaluation Lead");
                IF Resources.FINDSET THEN BEGIN
                  "Evaluation Lead Name":=Resources.Name;

                  END;
            end;
        }
        field(5; "Evaluation Lead Name"; Text[80])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(6; "Prequalification Response No."; Code[30])
        {
            TableRelation = "RFI Response"."Document No." where("Document Type" = const("IFP Response"), "Document Status" = const(Evaluation));
            DataClassification = ToBeClassified;
            Description = 'Prequalification Response No.';

            trigger OnValidate()
            begin
                RFIResponse.RESET;
                RFIResponse.SETRANGE("Document No.","Prequalification Response No.");
                IF RFIResponse.FINDSET THEN BEGIN
                  "Vendor No.":=RFIResponse."Vendor No.";
                  "Vendor Name":=RFIResponse."Vendor Name";
                  "IFP No.":=RFIResponse."RFI Document No.";
                  Description:=RFIResponse."Document No."+' Prequalification evaluation';
                  "Primary Responsibility Center":=RFIResponse.County;
                  END;
            end;
        }
        field(7; "Vendor No."; Code[30])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(8; "Vendor Name"; Text[60])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(9; "IFP No."; Code[30])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(10; "Procurement Category"; Code[30])
        {
            TableRelation = "IFP Response Line"."Procurement Category" where("Document Type" = const("IFP Response"), "Document No." = field("Prequalification Response No."));
            DataClassification = ToBeClassified;
        }
        field(11; "Category Name"; Text[60])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("IFP Response Line"."Category Description" where("Procurement Category" = field("Procurement Category")));
            Editable = false;
        }
        field(12; Description; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Primary Responsibility Center"; Code[30])
        {
            TableRelation = "Responsibility Center".Code;
            DataClassification = ToBeClassified;
        }
        field(14; "System Evaluation Score %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;
            Description = 'The total percentage score that is assigned to this evaluation by the system (It is based on sum calcfield for the Score % field for each of the eva)';
        }
        field(15; "Final Evaluation Score %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;
            Description = 'The final percentage score that is assigned to this evaluation by the committee. This field shall by default be set to default value equal to the System Evaluation Score %. This score is posted to the IFP Response Line when the Close IFP function is executed.';
        }
        field(16; "Final Evaluation Decision"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Pass,Fail';
            OptionMembers = " ",Pass,Fail;
            Description = 'Final evaluation verdict by the Procurement function';
        }
        field(17; "Evaluation Committee Remarks"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(18; "No. Series"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(19; "Created By"; Code[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(20; "Created Date"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(21; "Created Time"; Time)
        {
            DataClassification = ToBeClassified;
            Editable = false;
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
        PostCode: Record "Post Code";
        Vend: Record Vendor;
        RFIResponse: Record "RFI Response";

    trigger OnInsert()
    begin
        IF Code='' THEN BEGIN

        ProcurementSetup.GET;
        ProcurementSetup.TESTFIELD("Prequalification Score Header");
        if Code = '' then begin
            "No. Series" := ProcurementSetup."Prequalification Score Header";
            if NoMgt.AreRelated(ProcurementSetup."Prequalification Score Header", xRec."No. Series") then
                "No. Series" := xRec."No. Series";
            Code := NoMgt.GetNextNo("No. Series", 0D);
        end else
            NoMgt.TestManual(ProcurementSetup."Prequalification Score Header");

        END;
        "Document Date":=TODAY;
        "Created By":=USERID;
        "Created Date":=TODAY;
        "Created Time":=TIME;
    end;
}

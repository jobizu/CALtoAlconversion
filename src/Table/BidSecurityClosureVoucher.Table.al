table 70222 "Bid Security Closure Voucher"
{

    fields
    {
        field(1; "Document No"; Code[20])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin


                IF "Document No"<>'' THEN
                  BEGIN
                    IF "Document Type"="Document Type"::"Claim/Forfeiture" THEN BEGIN
                    ProcurementSetup.TESTFIELD("Bid Security Claim Nos");
                    NoMgt.TestManual(ProcurementSetup."Bid Security Claim Nos");
                    END;
                    IF "Document Type"="Document Type"::"Released/Returned" THEN BEGIN
                    ProcurementSetup.TESTFIELD("Bid Security Returned Nos");
                    NoMgt.TestManual(ProcurementSetup."Bid Security Returned Nos");
                    END;
                END;
            end;
        }
        field(2; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Claim/Forfeiture,Released/Returned';
            OptionMembers = "Claim/Forfeiture","Released/Returned";
        }
        field(3; "Document Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(4; "IFS Code"; Code[20])
        {
            TableRelation = "Standard Purchase Code".Code;
            DataClassification = ToBeClassified;
        }
        field(5; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Tender Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Closed Securities Total Value"; Decimal)
        {
            FieldClass = FlowField;
            Caption = 'Closed Securities Total Value (LCY)';
            Description = 'Closed Securities Total Value (LCY)';
        }
        field(8; Status; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Pending Approval,Released';
            OptionMembers = Open,"Pending Approval",Released;
        }
        field(9; "No. Series"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Created By"; Code[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(11; "Created Date"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(12; "Created Time"; Time)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(13; Posted; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(14; "Posted By"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Posted Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Document No")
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
        IF "Document No"='' THEN BEGIN
        ProcurementSetup.GET;
        IF "Document Type"="Document Type"::"Claim/Forfeiture" THEN BEGIN
        ProcurementSetup.TESTFIELD("Bid Security Claim Nos");
        if "Document No" = '' then begin
            "No. Series" := ProcurementSetup."Bid Security Claim Nos";
            if NoMgt.AreRelated(ProcurementSetup."Bid Security Claim Nos", xRec."No. Series") then
                "No. Series" := xRec."No. Series";
            "Document No" := NoMgt.GetNextNo("No. Series", 0D);
        end else
            NoMgt.TestManual(ProcurementSetup."Bid Security Claim Nos");
        END;
        IF "Document Type"="Document Type"::"Released/Returned" THEN BEGIN
        ProcurementSetup.TESTFIELD("Bid Security Returned Nos");
        if "Document No" = '' then begin
            "No. Series" := ProcurementSetup."Bid Security Returned Nos";
            if NoMgt.AreRelated(ProcurementSetup."Bid Security Returned Nos", xRec."No. Series") then
                "No. Series" := xRec."No. Series";
            "Document No" := NoMgt.GetNextNo("No. Series", 0D);
        end else
            NoMgt.TestManual(ProcurementSetup."Bid Security Returned Nos");
        END;

        END;

        "Created By":=USERID;
        "Created Date":=TODAY;
        "Created Time":=TIME;
    end;
}

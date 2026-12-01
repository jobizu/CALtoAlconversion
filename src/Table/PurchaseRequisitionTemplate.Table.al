table 70139 "Purchase Requisition Template"
{

    fields
    {
        field(1; Code; Code[50])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF Code<>'' THEN
                  BEGIN

                    ProcurementSetup.TESTFIELD("Bid Req Template No. Series");
                    NoMgt.TestManual(ProcurementSetup."Bid Req Template No. Series");
                     "No. Series":=''
                END;
            end;
        }
        field(2; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Procurement Type"; Code[30])
        {
            TableRelation = "Procurement Types".Code;
            DataClassification = ToBeClassified;
        }
        field(4; "Template Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Standard,BoQ';
            OptionMembers = Standard,BoQ;
        }
        field(6; "Effective Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Currency Code"; Code[20])
        {
            TableRelation = Currency.Code;
            DataClassification = ToBeClassified;
        }
        field(8; "Primary Region"; Code[30])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Region));
            DataClassification = ToBeClassified;
        }
        field(9; "Primary Directorate"; Code[30])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Directorate));
            DataClassification = ToBeClassified;
        }
        field(10; "Primary Department"; Code[30])
        {
            TableRelation = "Responsibility Center".Code where("Operating Unit Type" = const(Department), "Direct Reports To" = field("Primary Directorate"));
            DataClassification = ToBeClassified;
        }
        field(11; Blocked; Boolean)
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
    }
    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; Code, Description)
        {
        }
        fieldgroup(Brick; Code, Description)
        {
        }
    }

    var
        ProcurementSetup: Record "Procurement Setup";
        NoMgt: Codeunit "No. Series";

    trigger OnInsert()
    begin
        IF Code='' THEN BEGIN
        ProcurementSetup.GET;
        ProcurementSetup.TESTFIELD("Bid Req Template No. Series");
        if Code = '' then begin
            "No. Series" := ProcurementSetup."Bid Req Template No. Series";
            if NoMgt.AreRelated(ProcurementSetup."Bid Req Template No. Series", xRec."No. Series") then
                "No. Series" := xRec."No. Series";
            Code := NoMgt.GetNextNo("No. Series", 0D);
        end else
            NoMgt.TestManual(ProcurementSetup."Bid Req Template No. Series");
        END;

        "Created By":=USERID;
        "Created Date":=TODAY;
        "Created Time":=TIME;
    end;
}

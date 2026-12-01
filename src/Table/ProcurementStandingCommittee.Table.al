table 70136 "Procurement Standing Committee"
{

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = ToBeClassified;
            Description = 'Linked to E-Procurement No. Series (Procurement Standing Committee No. Series field)';

            trigger OnValidate()
            begin
                IF "Document No."<>'' THEN
                  BEGIN

                    ProcurementSetup.TESTFIELD("Standing Proc Committee  No.");
                    NoMgt.TestManual(ProcurementSetup."Standing Proc Committee  No.");
                     "No. Series":=''
                END;
            end;
        }
        field(2; "Committee Type"; Code[20])
        {
            TableRelation = "Procurement Committee Types"."Committee Type";
            DataClassification = ToBeClassified;
        }
        field(3; Description; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Appointment Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Appointing Authority"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Tenure Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Tenure End Date"; Date)
        {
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
        key(Key1; "Document No.", "Committee Type")
        {
            Clustered = true;
        }
    }

    var
        ProcurementSetup: Record "Procurement Setup";
        NoMgt: Codeunit "No. Series";

    trigger OnInsert()
    begin
        IF "Document No."='' THEN BEGIN
        ProcurementSetup.GET;
        ProcurementSetup.TESTFIELD("Standing Proc Committee  No.");
        if "Document No." = '' then begin
            "No. Series" := ProcurementSetup."Standing Proc Committee  No.";
            if NoMgt.AreRelated(ProcurementSetup."Standing Proc Committee  No.", xRec."No. Series") then
                "No. Series" := xRec."No. Series";
            "Document No." := NoMgt.GetNextNo("No. Series", 0D);
        end else
            NoMgt.TestManual(ProcurementSetup."Standing Proc Committee  No.");
        END;

        "Created By":=USERID;
        "Created Date":=TODAY;
        "Created Time":=TIME;
    end;
}

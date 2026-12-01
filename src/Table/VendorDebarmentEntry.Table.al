table 70118 "Vendor Debarment Entry"
{

    fields
    {
        field(1; "Entry no"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(2; "Source Voucher No."; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Debarment,Reinstatement';
            OptionMembers = Debarment,Reinstatement;
        }
        field(4; "Firm Name"; Text[80])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Reason Code"; Code[30])
        {
            TableRelation = "Debarment Reason Code".Code;
            DataClassification = ToBeClassified;
        }
        field(6; Description; Text[80])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Ineligibility Start Date"; Date)
        {
            DataClassification = ToBeClassified;
            Description = 'Date available on Debarment Voucher';
            Editable = false;
        }
        field(8; "Ineligibility End Date"; Date)
        {
            DataClassification = ToBeClassified;
            Description = 'Date available on Debarment Voucher';
            Editable = false;
        }
        field(9; "Reinstatement Date"; Date)
        {
            DataClassification = ToBeClassified;
            Description = 'Date available on Reinstatement Voucher';
            Editable = false;
        }
        field(10; "Vendor No."; Code[10])
        {
            TableRelation = Vendor;
            DataClassification = ToBeClassified;
            Description = 'Link to Vendor records, if the Vendor exists on our database';

            trigger OnValidate()
            begin
                Vend.RESET;
                Vend.SETRANGE("No.","Vendor No.");
                IF Vend.FINDSET THEN BEGIN
                "Firm Name":=Vend.Name;
                "Tax Registration (PIN) No.":=Vend."VAT Registration No.";
                "Incorporation/Reg No.":=Vend."Incorporation Certificate No.";
                Address:=Vend.Address;
                "Address 2":=Vend."Address 2";
                "Country/Region Code":=Vend."Country/Region Code";
                END;
            end;
        }
        field(11; "Tax Registration (PIN) No."; Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(12; "Incorporation/Reg No."; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(13; Address; Text[300])
        {
            Caption = 'Address';
        }
        field(14; "Address 2"; Text[300])
        {
            Caption = 'Address 2';
        }
        field(15; "Country/Region Code"; Code[10])
        {
            TableRelation = "Country/Region";
            Caption = 'Country/Region Code';
        }
        field(16; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Entry no", "Source Voucher No.", "Document Type")
        {
            Clustered = true;
        }
    }

    var
        ProcurementSetup: Record "Procurement Setup";
        NoMgt: Codeunit "No. Series";
        Vend: Record Vendor;
}

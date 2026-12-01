table 70117 "Vendor Debarment Voucher Line"
{

    fields
    {
        field(1; "Document No"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Debarment,Reinstatement';
            OptionMembers = Debarment,Reinstatement;
        }
        field(3; "Line No."; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(4; "Firm Name"; Text[80])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Debarment Reason Code"; Code[30])
        {
            TableRelation = "Debarment Reason Code".Code;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                DebarmentReason.RESET;
                DebarmentReason.SETRANGE(Code,"Debarment Reason Code");
                IF DebarmentReason.FINDSET THEN BEGIN
                  Description:=DebarmentReason.Description;
                  END;
            end;
        }
        field(6; Description; Text[80])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(7; "Ineligibility Start Date"; Date)
        {
            DataClassification = ToBeClassified;
            Description = 'Date available on Debarment Voucher';
        }
        field(8; "Ineligibility End Date"; Date)
        {
            DataClassification = ToBeClassified;
            Description = 'Date available on Debarment Voucher';
        }
        field(9; "Reinstatement Date"; Date)
        {
            DataClassification = ToBeClassified;
            Description = 'Date available on Reinstatement Voucher';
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
        field(16; Posted; Boolean)
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Vendor Debarment Voucher".Posted where("Document No" = field("Document No")));
        }
        field(17; "Apply To Entry No."; Integer)
        {
            TableRelation = "Vendor Debarment Entry"."Entry no";
            DataClassification = ToBeClassified;
            Description = 'This field shall only be available on the Reinstatement voucher and it shall link to debarment entries of the vendor being reinstated  . The user has to s';

            trigger OnValidate()
            begin
                VendDebarmentEntry.RESET;
                VendDebarmentEntry.SETRANGE("Entry no","Apply To Entry No.");
                IF VendDebarmentEntry.FINDSET THEN BEGIN
                  "Vendor No.":=VendDebarmentEntry."Vendor No.";
                  "Tax Registration (PIN) No.":=VendDebarmentEntry."Tax Registration (PIN) No.";
                  "Incorporation/Reg No.":=VendDebarmentEntry."Incorporation/Reg No.";
                  Address:=VendDebarmentEntry.Address;
                  "Address 2":=VendDebarmentEntry."Address 2";
                  "Country/Region Code":=VendDebarmentEntry."Country/Region Code";
                  END;
            end;
        }
    }
    keys
    {
        key(Key1; "Document No", "Document Type", "Line No.")
        {
            Clustered = true;
        }
    }

    var
        ProcurementSetup: Record "Procurement Setup";
        NoMgt: Codeunit "No. Series";
        Vend: Record Vendor;
        DebarmentReason: Record "Debarment Reason Code";
        VendDebarmentEntry: Record "Vendor Debarment Entry";
}

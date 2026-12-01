table 70001 "Prequalified Suppliers1"
{
    LookupPageId = "Pre Qualified Suppliers";
    DrillDownPageId = "Pre Qualified Suppliers";

    fields
    {
        field(1; "Ref No."; Code[50])
        {
            TableRelation = "Procurement Request";
        }
        field(2; Name; Text[250])
        {
            NotBlank = true;
        }
        field(3; "Physical Address"; Text[250])
        {
        }
        field(4; "Postal Address"; Text[250])
        {
        }
        field(5; City; Code[20])
        {
        }
        field(6; "E-mail"; Text[50])
        {
        }
        field(7; "Telephone No"; Code[100])
        {
        }
        field(8; "Mobile No"; Code[100])
        {
        }
        field(9; "Contact Person"; Text[30])
        {
        }
        field(10; "KBA Bank Code"; Code[5])
        {
            TableRelation = "Employee Bank AccountX".Code;
        }
        field(11; "KBA Branch Code"; Code[3])
        {
            TableRelation = "Employee Bank AccountX"."Bank Branch No." where(Code = field("KBA Bank Code"));
        }
        field(12; "Bank account No"; Code[20])
        {
        }
        field(13; Category; Code[10])
        {
            TableRelation = "Supplier Category";

            trigger OnValidate()
            begin
                IF objSupplierCategory.GET(Category) THEN BEGIN
                  "Category Name":=objSupplierCategory.Description;
                END;
            end;
        }
        field(14; "Fiscal Year"; Code[10])
        {
            TableRelation = "Financial Year Code".Code;
        }
        field(15; Selected; Boolean)
        {
        }
        field(16; "Pre Qualified"; Boolean)
        {
        }
        field(17; "Fax No"; Text[30])
        {
        }
        field(18; "Category Name"; Text[250])
        {
        }
        field(19; "VAT Registration No"; Code[20])
        {
        }
        field(20; "Company PIN No"; Code[20])
        {

            trigger OnValidate()
            begin
                VerifyVendor("Company PIN No","Fiscal Year");
            end;
        }
        field(21; "Vendor No"; Code[10])
        {
            TableRelation = Vendor;

            trigger OnValidate()
            begin
                Vendor.RESET;
                Vendor.SETRANGE(Vendor."No.","Vendor No");
                IF Vendor.FIND('-') THEN BEGIN
                "Physical Address":=Vendor.Address+' '+Vendor."Address 2";
                "Postal Address":=Vendor.Address;
                 City:=Vendor.City;
                "E-mail":=Vendor."E-Mail";
                "Vendor Type":=Vendor."Vendor Type";
                "Telephone No":=Vendor."Telex No.";
                "Mobile No":=Vendor."Phone No.";
                "Contact Person":=Vendor.Contact ;
                "Bank account No":=Vendor."Our Account No.";
                "KBA Branch Code":=Vendor."KBA Branch Code";
                Name:=Vendor.Name;
                END;
            end;
        }
        field(22; "Vendor Type"; Option)
        {
            OptionMembers = " ",Medical,Law;
        }
        field(23; Blacklisted; Boolean)
        {
        }
        field(24; "Default Payment Mode"; Code[10])
        {
            TableRelation = "Pay Mode1".Code;
        }
        field(25; "Maximum Order Quantity"; Decimal)
        {
        }
        field(26; "Minimum Order Quantity"; Decimal)
        {
        }
        field(27; "Maximum Order Amount"; Decimal)
        {
        }
        field(28; "Minimum Order Amount"; Decimal)
        {
        }
        field(29; Status; Option)
        {
            OptionCaption = 'Active,Inactive';
            OptionMembers = Active,Inactive;
        }
        field(30; "Contact No"; Code[50])
        {
            TableRelation = Contact;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                Contact: Record Contact;
            begin
                IF Contact.GET("Contact No") THEN BEGIN
                  Name:= Contact.Name;
                  "E-mail":= Contact."E-Mail";
                  "Telephone No":= Contact."Phone No.";
                  END;
            end;
        }
        field(31; "Line No"; Integer)
        {
            AutoIncrement = true;
        }
        field(50017; "Supplier Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Youth,Women,PWD''s,Normal';
            OptionMembers = " ",Youth,Women,"PWD's",Normal;
        }
        field(50018; "Director 1 Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50019; "Director 2 Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50020; "Director 3 Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Contact No", Name, Category, "Fiscal Year", "Vendor No")
        {
            Clustered = true;
        }
    }

    var
        Text000: Label 'The PIN No %1 already exists for supplier %2';
        Vendor: Record Vendor;
        objSupplierCategory: Record "Supplier Category";

    procedure CreateVend(var Prequalifiedlist: Record "Prequalified Suppliers1")
    var
        Vend: Record Vendor;
        CategoryRec: Record "Supplier Category";
    begin

        TESTFIELD("Company PIN No");
        Vendor.RESET;
        Vendor.SETRANGE("PIN Number",Prequalifiedlist."Company PIN No");
        IF Vendor.FINDSET THEN
          ERROR('The supplier %1 has already been created',Vendor."No.");

        Vend.INIT;
        Vend."No.":='';
        Vend.Name:=Prequalifiedlist.Name;
        Vend.Address:=Prequalifiedlist."Physical Address";
        Vend."Address 2":=Prequalifiedlist."Postal Address";
        Vend."E-Mail":=Prequalifiedlist."E-mail";
        Vend."Phone No.":=Prequalifiedlist."Telephone No";
        Vend."Telex No.":=Prequalifiedlist."Mobile No";
        Vend.Contact:=Prequalifiedlist."Contact Person";
        Vend."KBA Code":=Prequalifiedlist."KBA Bank Code";
        Vend."KBA Branch Code":=Prequalifiedlist."KBA Branch Code";
        Vend."Our Account No.":=Prequalifiedlist."Bank account No";
        Vend."Vendor Type":=Prequalifiedlist."Vendor Type";
        Vend."VAT Registration No.":=Prequalifiedlist."VAT Registration No";
        Vend."Maximum Order Amount":=Prequalifiedlist."Maximum Order Amount";
        Vend."Minimum Order Amount":=Prequalifiedlist."Minimum Order Amount";
        Vend."Maximum Order Quantity":=Prequalifiedlist."Maximum Order Quantity";
        Vend."Minimum Order Quantity":=Prequalifiedlist."Minimum Order Quantity";
        Vend."PIN Number":=Prequalifiedlist."Company PIN No";


        IF CategoryRec.GET(Prequalifiedlist.Category) THEN
        BEGIN
        Vend."Gen. Bus. Posting Group":=CategoryRec."Gen. Bus. Posting Group";
        Vend."VAT Bus. Posting Group":=CategoryRec."VAT Bus. Posting Group";
        Vend."Vendor Posting Group":=CategoryRec."Vendor Posting Group";
        END;
        Vend.INSERT(TRUE);

        Prequalifiedlist."Vendor No":=Vend."No.";
        Prequalifiedlist.MODIFY;
        MESSAGE('Supplier %1 has been created succesfully',Vend."No.")
    end;

    procedure VerifyVendor(PIN: Code[20]; FiscalYear: Code[20])
    var
        Supplier: Record "Prequalified Suppliers1";
    begin

        Supplier.RESET;
        Supplier.SETRANGE("Fiscal Year",FiscalYear);
        Supplier.SETRANGE("Company PIN No",PIN);
         IF Supplier.FIND('-') THEN
          ERROR(Text000,PIN,Supplier.Name);
    end;

    procedure LoadPreQualifiedVend(var Prequalifiedlist: Record "Prequalified Suppliers1")
    var
        Vend: Record Vendor;
        CategoryRec: Record "Supplier Category";
    begin
        WITH Vend DO BEGIN
        //TESTFIELD("Company PIN No");
        Prequalifiedlist.RESET;
        Prequalifiedlist.SETRANGE("Vendor No",Vend."No.");
        Prequalifiedlist.SETRANGE(Category,Vend."Supplier Category");
        IF Prequalifiedlist.FINDSET =FALSE THEN BEGIN
        /*Vendor.RESET;
        Vendor.SETRANGE("PIN Number",Prequalifiedlist."Company PIN No");
        IF Vendor.FINDSET THEN
          ERROR('The supplier %1 has already been created',Vendor."No.");*/

        Prequalifiedlist.INIT;
        Prequalifiedlist."Fiscal Year":='';
        Prequalifiedlist."Vendor No":=Vend."No.";
        Prequalifiedlist.Name:=Vend.Name;
        Prequalifiedlist."Physical Address":=Vend.Address+' '+Vend."Address 2";
        Prequalifiedlist."Postal Address":=Vend.Address+' '+Vend."Address 2";
        Prequalifiedlist."E-mail":=Vend."E-Mail";
        Prequalifiedlist."Telephone No":=Vend."Phone No.";
        Prequalifiedlist."Mobile No":=Vend."Telex No.";
        Prequalifiedlist."Contact Person":=Vend.Contact;
        Prequalifiedlist."KBA Bank Code":=Vend."KBA Code";
        Prequalifiedlist."KBA Branch Code":=Vend."KBA Branch Code";
        Prequalifiedlist."Bank account No":=Vend."Our Account No.";
        Prequalifiedlist."Vendor Type":=Vend."Vendor Type";
        Prequalifiedlist."VAT Registration No":=Vend."VAT Registration No.";
        Prequalifiedlist."Maximum Order Amount":=Vend."Maximum Order Amount";
        Prequalifiedlist."Minimum Order Amount":=Vend."Minimum Order Amount";
        Prequalifiedlist."Maximum Order Quantity":=Vend."Maximum Order Quantity";
        Prequalifiedlist."Minimum Order Quantity":=Vend."Minimum Order Quantity";
        Prequalifiedlist."Company PIN No":=Vend."PIN Number";
        Prequalifiedlist.Category:=Vend."Supplier Category";
        Prequalifiedlist."Pre Qualified":=TRUE;

        /*IF CategoryRec.GET(Prequalifiedlist.Category) THEN
        BEGIN
        Vend."Gen. Bus. Posting Group":=CategoryRec."Gen. Bus. Posting Group";
        Vend."VAT Bus. Posting Group":=CategoryRec."VAT Bus. Posting Group";
        Vend."Vendor Posting Group":=CategoryRec."Vendor Posting Group";
        END;*/
        Prequalifiedlist.INSERT(TRUE);

        END;
        END;
        /*
        Prequalifiedlist."Vendor No":=Vend."No.";
        Prequalifiedlist.MODIFY;
        MESSAGE('Supplier %1 has been created succesfully',Vend."No.")*/
    end;
}

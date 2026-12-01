table 70165 "Bid Vendor Bank Account"
{
    DataCaptionFields = "Vendor No.", Code, Name;
    Caption = 'Vendor Bank Account';

    fields
    {
        field(1; "Vendor No."; Code[20])
        {
            TableRelation = Vendor;
            Caption = 'Vendor No.';
            NotBlank = true;
        }
        field(2; Code; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(3; Name; Text[100])
        {
            Caption = 'Name';
        }
        field(5; "Name 2"; Text[50])
        {
            Caption = 'Name 2';
        }
        field(6; Address; Text[100])
        {
            Caption = 'Address';
        }
        field(7; "Address 2"; Text[50])
        {
            Caption = 'Address 2';
        }
        field(8; City; Text[30])
        {
            TableRelation = if ("Country/Region Code" = const('')) "Post Code".City else if ("Country/Region Code" = filter(<> '')) "Post Code".City where("Country/Region Code" = field("Country/Region Code"));
            ValidateTableRelation = false;
            TestTableRelation = false;
            Caption = 'City';

            trigger OnValidate()
            begin
                PostCode.ValidateCity(City,"Post Code",County,"Country/Region Code",(CurrFieldNo <> 0) AND GUIALLOWED);
            end;

            trigger OnLookup()
            begin
                PostCode.LookupPostCode(City,"Post Code",County,"Country/Region Code");
            end;
        }
        field(9; "Post Code"; Code[20])
        {
            TableRelation = if ("Country/Region Code" = const('')) "Post Code" else if ("Country/Region Code" = filter(<> '')) "Post Code" where("Country/Region Code" = field("Country/Region Code"));
            ValidateTableRelation = false;
            TestTableRelation = false;
            Caption = 'Post Code';

            trigger OnValidate()
            begin
                PostCode.ValidatePostCode(City,"Post Code",County,"Country/Region Code",(CurrFieldNo <> 0) AND GUIALLOWED);
            end;

            trigger OnLookup()
            begin
                PostCode.LookupPostCode(City,"Post Code",County,"Country/Region Code");
            end;
        }
        field(10; Contact; Text[100])
        {
            Caption = 'Contact';
        }
        field(11; "Phone No."; Text[30])
        {
            ExtendedDatatype = PhoneNo;
            Caption = 'Phone No.';
        }
        field(12; "Telex No."; Text[20])
        {
            Caption = 'Telex No.';
        }
        field(13; "Bank Branch No."; Text[20])
        {
            Caption = 'Bank Branch No.';
        }
        field(14; "Bank Account No."; Text[30])
        {
            Caption = 'Bank Account No.';
        }
        field(15; "Transit No."; Text[20])
        {
            Caption = 'Transit No.';
        }
        field(16; "Currency Code"; Code[10])
        {
            TableRelation = Currency;
            Caption = 'Currency Code';
        }
        field(17; "Country/Region Code"; Code[10])
        {
            TableRelation = "Country/Region";
            Caption = 'Country/Region Code';

            trigger OnValidate()
            begin
                PostCode.CheckClearPostCodeCityCounty(City,"Post Code",County,"Country/Region Code",xRec."Country/Region Code");
            end;
        }
        field(18; County; Text[30])
        {
            Caption = 'County';
            CaptionClass = '5,1,' + "Country/Region Code";
        }
        field(19; "Fax No."; Text[30])
        {
            Caption = 'Fax No.';
        }
        field(20; "Telex Answer Back"; Text[20])
        {
            Caption = 'Telex Answer Back';
        }
        field(21; "Language Code"; Code[10])
        {
            TableRelation = Language;
            Caption = 'Language Code';
        }
        field(22; "E-Mail"; Text[80])
        {
            ExtendedDatatype = EMail;
            Caption = 'Email';

            trigger OnValidate()
            var
                MailManagement: Codeunit "Mail Management";
            begin
                MailManagement.ValidateEmailAddressField("E-Mail");
            end;
        }
        field(23; "Home Page"; Text[80])
        {
            ExtendedDatatype = URL;
            Caption = 'Home Page';
        }
        field(24; IBAN; Code[50])
        {
            Caption = 'IBAN';

            trigger OnValidate()
            var
                CompanyInfo: Record "Company Information";
            begin
                CompanyInfo.CheckIBAN(IBAN);
            end;
        }
        field(25; "SWIFT Code"; Code[20])
        {
            TableRelation = "SWIFT Code";
            ValidateTableRelation = false;
            Caption = 'SWIFT Code';
        }
        field(26; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Document Type';
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order,Store Requisition,Purchase Requisition,,,,,,IEC Materials';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","Store Requisition","Purchase Requisition"," ","  ","   ","    ","     ","IEC Materials";
        }
        field(27; "No."; Code[20])
        {
            TableRelation = "Purchase Header"."No.";
            DataClassification = ToBeClassified;
            Caption = 'No.';
        }
        field(1211; "Bank Clearing Code"; Text[50])
        {
            Caption = 'Bank Clearing Code';
        }
        field(1212; "Bank Clearing Standard"; Text[50])
        {
            TableRelation = "Bank Clearing Standard";
            Caption = 'Bank Clearing Standard';
        }
        field(70000; "Available Credit Line Valu"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Available Credit Line Value (LCY)';
            Description = 'Customized field used to track the available credit line value for each bank (e.g. OD value). It is vital during bid assessment for Work IFSs where financiing is a factor to consider when evaluating the vendor''s financial capacity';
        }
    }
    keys
    {
        key(Key1; "Document Type", "No.", Code)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(Brick; Code, Name, "Phone No.", Contact)
        {
        }
    }

    var
        PostCode: Record "Post Code";
        BankAccIdentifierIsEmptyErr: Label 'You must specify either a Bank Account No. or an IBAN.';
        BankAccDeleteErr: Label 'You cannot delete this bank account because it is associated with one or more open ledger entries.';

    procedure GetBankAccountNoWithCheck() AccountNo: Text
    begin
        AccountNo := GetBankAccountNo;
        IF AccountNo = '' THEN
          ERROR(BankAccIdentifierIsEmptyErr);
    end;

    procedure GetBankAccountNo(): Text
    begin
        IF IBAN <> '' THEN
          EXIT(DELCHR(IBAN,'=<>'));

        IF "Bank Account No." <> '' THEN
          EXIT("Bank Account No.");
    end;

    trigger OnDelete()
    var
        VendorLedgerEntry: Record "Vendor Ledger Entry";
        Vendor: Record Vendor;
    begin
        VendorLedgerEntry.SETRANGE("Vendor No.","Vendor No.");
        VendorLedgerEntry.SETRANGE("Recipient Bank Account",Code);
        VendorLedgerEntry.SETRANGE(Open,TRUE);
        IF NOT VendorLedgerEntry.ISEMPTY THEN
          ERROR(BankAccDeleteErr);
        IF Vendor.GET("Vendor No.") AND (Vendor."Preferred Bank Account Code" = Code) THEN BEGIN
          Vendor."Preferred Bank Account Code" := '';
          Vendor.MODIFY;
        END;
    end;
}

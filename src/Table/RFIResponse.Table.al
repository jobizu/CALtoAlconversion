table 70191 "RFI Response"
{

    fields
    {
        field(1; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'IFP Response,EOI Response';
            OptionMembers = "IFP Response","EOI Response";
        }
        field(2; "Document No."; Code[20])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF "Document No."<>'' THEN
                  BEGIN
                    ProcurementSetup.GET;
                    IF "Document Type"="Document Type"::"IFP Response" THEN BEGIN
                    ProcurementSetup.TESTFIELD("IFP Response Nos");
                    NoMgt.TestManual(ProcurementSetup."IFP Response Nos");
                     "No. Series":=''
                     END ELSE BEGIN
                       ProcurementSetup.TESTFIELD("EOI Response Nos");
                    NoMgt.TestManual(ProcurementSetup."EOI Response Nos");
                     "No. Series":=''
                       END;
                END;
            end;
        }
        field(3; "Document Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Vendor No."; Code[20])
        {
            TableRelation = Vendor;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Vend.RESET;
                Vend.SETRANGE("No.","Vendor No.");
                IF Vend.FINDSET THEN BEGIN
                  "Vendor Name":=Vend.Name;
                  "Vendor Address":=Vend.Address;
                  "Vendor Address 2":=Vend."Address 2";
                  "Post Code":=Vend."Post Code";
                  City:=Vend.City;
                  "Country/Region Code":=Vend."Country/Region Code";
                  County:=Vend.County;
                  "Phone No.":=Vend."Phone No.";
                  "E-Mail":=Vend."E-Mail";

                END;
            end;
        }
        field(5; "Vendor Name"; Text[80])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "RFI Document No."; Code[30])
        {
            TableRelation = "Request For Information".Code;
            DataClassification = ToBeClassified;
        }
        field(7; "Vendor Representative Name"; Text[80])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Vendor Repr Designation"; Text[80])
        {
            DataClassification = ToBeClassified;
            Caption = 'Vendor Representative Designation';
        }
        field(9; "Vendor Address"; Text[300])
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Vendor Address 2"; Text[300])
        {
            DataClassification = ToBeClassified;
        }
        field(11; City; Text[300])
        {
            TableRelation = if ("Country/Region Code" = const('')) "Post Code".City else if ("Country/Region Code" = filter(<> '')) "Post Code".City where("Country/Region Code" = field("Country/Region Code"));
            ValidateTableRelation = false;
            TestTableRelation = false;
            DataClassification = ToBeClassified;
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
        field(12; "Phone No."; Text[300])
        {
            ExtendedDatatype = PhoneNo;
            DataClassification = ToBeClassified;
            Caption = 'Phone No.';

            trigger OnValidate()
            var
                Char: DotNet "System.Char";
                i: Integer;
            begin
                FOR i := 1 TO STRLEN("Phone No.") DO
                  IF Char.IsLetter("Phone No."[i]) THEN
                    ERROR(PhoneNoCannotContainLettersErr);
            end;
        }
        field(13; "Country/Region Code"; Code[10])
        {
            TableRelation = "Country/Region";
            DataClassification = ToBeClassified;
            Caption = 'Country/Region Code';

            trigger OnValidate()
            begin
                PostCode.CheckClearPostCodeCityCounty(City,"Post Code",County,"Country/Region Code",xRec."Country/Region Code");
            end;
        }
        field(14; "Post Code"; Code[20])
        {
            TableRelation = if ("Country/Region Code" = const('')) "Post Code" else if ("Country/Region Code" = filter(<> '')) "Post Code" where("Country/Region Code" = field("Country/Region Code"));
            ValidateTableRelation = false;
            TestTableRelation = false;
            DataClassification = ToBeClassified;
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
        field(15; County; Text[30])
        {
            DataClassification = ToBeClassified;
            Caption = 'County';
            CaptionClass = '5,1,' + "Country/Region Code";
        }
        field(16; "E-Mail"; Text[80])
        {
            ExtendedDatatype = EMail;
            DataClassification = ToBeClassified;
            Caption = 'Email';

            trigger OnValidate()
            var
                MailManagement: Codeunit "Mail Management";
            begin
                MailManagement.ValidateEmailAddressField("E-Mail");
            end;
        }
        field(17; "Special Group Vendor"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Special Group Category"; Code[30])
        {
            TableRelation = "Special Vendor Category".Code;
            DataClassification = ToBeClassified;
        }
        field(19; "Final Evaluation Score"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Pass,Fail';
            OptionMembers = " ",Pass,Fail;
        }
        field(20; "Document Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Draft,Submitted,Evaluation,Closed,Cancelled,Opened';
            OptionMembers = Draft,Submitted,Evaluation,Closed,Cancelled,Opened;
        }
        field(21; "Date Submitted"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(22; "No. Series"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(23; "Created By"; Code[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(24; "Created Date"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(25; "Created Time"; Time)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
    }
    keys
    {
        key(Key1; "Document Type", "Document No.")
        {
            Clustered = true;
        }
    }

    var
        ProcurementSetup: Record "Procurement Setup";
        NoMgt: Codeunit "No. Series";
        PostCode: Record "Post Code";
        PhoneNoCannotContainLettersErr: Label 'You cannot enter letters in this field.';
        Vend: Record Vendor;

    trigger OnInsert()
    begin
        IF "Document No."='' THEN BEGIN
        ProcurementSetup.GET;
        IF "Document Type"="Document Type"::"IFP Response" THEN BEGIN
        ProcurementSetup.TESTFIELD("IFP Response Nos");
        if "Document No." = '' then begin
            "No. Series" := ProcurementSetup."IFP Response Nos";
            if NoMgt.AreRelated(ProcurementSetup."IFP Response Nos", xRec."No. Series") then
                "No. Series" := xRec."No. Series";
            "Document No." := NoMgt.GetNextNo("No. Series", 0D);
        end else
            NoMgt.TestManual(ProcurementSetup."IFP Response Nos");
        END ELSE BEGIN
        ProcurementSetup.TESTFIELD("EOI Response Nos");
        if "Document No." = '' then begin
            "No. Series" := ProcurementSetup."EOI Response Nos";
            if NoMgt.AreRelated(ProcurementSetup."EOI Response Nos", xRec."No. Series") then
                "No. Series" := xRec."No. Series";
            "Document No." := NoMgt.GetNextNo("No. Series", 0D);
        end else
            NoMgt.TestManual(ProcurementSetup."EOI Response Nos");
          END;
        END;

        "Created By":=USERID;
        "Created Date":=TODAY;
        "Created Time":=TIME;
    end;
}

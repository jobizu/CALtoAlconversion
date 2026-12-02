table 70106 "Vendor Registration"
{
    Permissions = tabledata "Vendor Ledger Entry" = r, tabledata "Service Item" = r;
    DataCaptionFields = "No.", Name;
    Caption = 'Vendor';
    LookupPageId = "Vendor Lookup";
    DrillDownPageId = "Vendor List";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';

            trigger OnValidate()
            begin
                IF "No." <> xRec."No." THEN BEGIN
                  PurchSetup.GET;
                  NoSeriesMgt.TestManual(PurchSetup."Vendor Nos.");
                  "No. Series" := '';
                END;
                IF "Invoice Disc. Code" = '' THEN
                  "Invoice Disc. Code" := "No.";
            end;
        }
        field(2; Name; Text[300])
        {
            Caption = 'Name';

            trigger OnValidate()
            begin
                IF ("Search Name" = UPPERCASE(xRec.Name)) OR ("Search Name" = '') THEN
                  "Search Name" := Name;
            end;
        }
        field(3; "Search Name"; Code[300])
        {
            Caption = 'Search Name';
        }
        field(4; "Name 2"; Text[300])
        {
            Caption = 'Name 2';
        }
        field(5; Address; Text[300])
        {
            Caption = 'Address';
        }
        field(6; "Address 2"; Text[300])
        {
            Caption = 'Address 2';
        }
        field(7; City; Text[300])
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
        field(8; Contact; Text[300])
        {
            Caption = 'Contact';

            trigger OnValidate()
            begin
                IF RMSetup.GET THEN
                  IF RMSetup."Bus. Rel. Code for Vendors" <> '' THEN BEGIN
                    IF (xRec.Contact = '') AND (xRec."Primary Contact No." = '') AND (Contact <> '') THEN BEGIN
                      MODIFY;
                      // BC29: Standard function only accepts the Vendor table
                      // UpdateContFromVend.OnModify(Rec);
                      // BC29: Standard function only accepts the Vendor table
                      // UpdateContFromVend.InsertNewContactPerson(Rec,FALSE);
                      MODIFY(TRUE);
                    END;
                    EXIT;
                  END;
            end;

            trigger OnLookup()
            var
                ContactBusinessRelation: Record "Contact Business Relation";
                Cont: Record Contact;
                TempVend: Record Vendor temporary;
            begin
                IF ContactBusinessRelation.FindByRelation(ContactBusinessRelation."Link to Table"::Vendor,"No.") THEN
                  Cont.SETRANGE("Company No.",ContactBusinessRelation."Contact No.")
                ELSE
                  Cont.SETRANGE("Company No.",'');

                IF "Primary Contact No." <> '' THEN
                  IF Cont.GET("Primary Contact No.") THEN ;
                IF PAGE.RUNMODAL(0,Cont) = ACTION::LookupOK THEN BEGIN
                  TempVend.COPY(Rec);
                  FIND;
                  TRANSFERFIELDS(TempVend,FALSE);
                  VALIDATE("Primary Contact No.",Cont."No.");
                END;
            end;
        }
        field(9; "Phone No."; Text[300])
        {
            ExtendedDatatype = PhoneNo;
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
        field(10; "Telex No."; Text[20])
        {
            Caption = 'Telex No.';
        }
        field(14; "Our Account No."; Text[20])
        {
            Caption = 'Our Account No.';
        }
        field(15; "Territory Code"; Code[10])
        {
            TableRelation = Territory;
            Caption = 'Territory Code';
        }
        field(16; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            Caption = 'Global Dimension 1 Code';
            CaptionClass = '1,1,1';

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(1,"Global Dimension 1 Code");
            end;
        }
        field(17; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            Caption = 'Global Dimension 2 Code';
            CaptionClass = '1,1,2';

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(2,"Global Dimension 2 Code");
            end;
        }
        field(19; "Budgeted Amount"; Decimal)
        {
            Caption = 'Budgeted Amount';
            AutoFormatType = 1;
            AutoFormatExpression = "Currency Code";
        }
        field(21; "Vendor Posting Group"; Code[20])
        {
            TableRelation = "Vendor Posting Group";
            Caption = 'Vendor Posting Group';
        }
        field(22; "Currency Code"; Code[10])
        {
            TableRelation = Currency;
            Caption = 'Currency Code';

            trigger OnValidate()
            begin
                UpdateCurrencyId;
            end;
        }
        field(24; "Language Code"; Code[10])
        {
            TableRelation = Language;
            Caption = 'Language Code';
        }
        field(26; "Statistics Group"; Integer)
        {
            Caption = 'Statistics Group';
        }
        field(27; "Payment Terms Code"; Code[10])
        {
            TableRelation = "Payment Terms";
            Caption = 'Payment Terms Code';

            trigger OnValidate()
            begin
                UpdatePaymentTermsId;
            end;
        }
        field(28; "Fin. Charge Terms Code"; Code[10])
        {
            TableRelation = "Finance Charge Terms";
            Caption = 'Fin. Charge Terms Code';
        }
        field(29; "Purchaser Code"; Code[20])
        {
            TableRelation = "Salesperson/Purchaser";
            Caption = 'Purchaser Code';

            trigger OnValidate()
            begin
                ValidatePurchaserCode;
            end;
        }
        field(30; "Shipment Method Code"; Code[10])
        {
            TableRelation = "Shipment Method";
            Caption = 'Shipment Method Code';
        }
        field(31; "Shipping Agent Code"; Code[10])
        {
            TableRelation = "Shipping Agent";
            Caption = 'Shipping Agent Code';
        }
        field(33; "Invoice Disc. Code"; Code[20])
        {
            TableRelation = Vendor;
            ValidateTableRelation = false;
            TestTableRelation = false;
            Caption = 'Invoice Disc. Code';
        }
        field(35; "Country/Region Code"; Code[10])
        {
            TableRelation = "Country/Region";
            Caption = 'Country/Region Code';

            trigger OnValidate()
            begin
                PostCode.CheckClearPostCodeCityCounty(City,"Post Code",County,"Country/Region Code",xRec."Country/Region Code");

                IF "Country/Region Code" <> xRec."Country/Region Code" THEN
                  VATRegistrationValidation;
            end;
        }
        field(38; Comment; Boolean)
        {
            FieldClass = FlowField;
            CalcFormula = exist("Comment Line" where("Table Name" = const(Vendor), "No." = field("No.")));
            Caption = 'Comment';
            Editable = false;
        }
        field(39; Blocked; Option)
        {
            Caption = 'Blocked';
            OptionCaption = ' ,Payment,All';
            OptionMembers = " ",Payment,All;

            trigger OnValidate()
            begin
                IF (Blocked <> Blocked::All) AND "Privacy Blocked" THEN
                  IF GUIALLOWED THEN
                    IF CONFIRM(ConfirmBlockedPrivacyBlockedQst) THEN
                      "Privacy Blocked" := FALSE
                    ELSE
                      ERROR('')
                  ELSE
                    ERROR(CanNotChangeBlockedDueToPrivacyBlockedErr);
            end;
        }
        field(45; "Pay-to Vendor No."; Code[50])
        {
            TableRelation = Vendor;
            Caption = 'Pay-to Vendor No.';
        }
        field(46; Priority; Integer)
        {
            Caption = 'Priority';
        }
        field(47; "Payment Method Code"; Code[50])
        {
            TableRelation = "Payment Method";
            Caption = 'Payment Method Code';

            trigger OnValidate()
            begin
                UpdatePaymentMethodId;
            end;
        }
        field(53; "Last Modified Date Time"; DateTime)
        {
            Caption = 'Last Modified Date Time';
            Editable = false;
        }
        field(54; "Last Date Modified"; Date)
        {
            Caption = 'Last Date Modified';
            Editable = false;
        }
        field(55; "Date Filter"; Date)
        {
            FieldClass = FlowFilter;
            Caption = 'Date Filter';
        }
        field(56; "Global Dimension 1 Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            Caption = 'Global Dimension 1 Filter';
            CaptionClass = '1,3,1';
        }
        field(57; "Global Dimension 2 Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            Caption = 'Global Dimension 2 Filter';
            CaptionClass = '1,3,2';
        }
        field(58; Balance; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = -sum("Detailed Vendor Ledg. Entry".Amount where("Vendor No." = field("No."), "Initial Entry Global Dim. 1" = field("Global Dimension 1 Filter"), "Initial Entry Global Dim. 2" = field("Global Dimension 2 Filter"), "Currency Code" = field("Currency Filter")));
            Caption = 'Balance';
            Editable = false;
            AutoFormatType = 1;
            AutoFormatExpression = "Currency Code";
        }
        field(59; "Balance (LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = -sum("Detailed Vendor Ledg. Entry"."Amount (LCY)" where("Vendor No." = field("No."), "Initial Entry Global Dim. 1" = field("Global Dimension 1 Filter"), "Initial Entry Global Dim. 2" = field("Global Dimension 2 Filter"), "Currency Code" = field("Currency Filter")));
            Caption = 'Balance (LCY)';
            Editable = false;
            AutoFormatType = 1;
        }
        field(60; "Net Change"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = -sum("Detailed Vendor Ledg. Entry".Amount where("Vendor No." = field("No."), "Initial Entry Global Dim. 1" = field("Global Dimension 1 Filter"), "Initial Entry Global Dim. 2" = field("Global Dimension 2 Filter"), "Posting Date" = field("Date Filter"), "Currency Code" = field("Currency Filter")));
            Caption = 'Net Change';
            Editable = false;
            AutoFormatType = 1;
            AutoFormatExpression = "Currency Code";
        }
        field(61; "Net Change (LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = -sum("Detailed Vendor Ledg. Entry"."Amount (LCY)" where("Vendor No." = field("No."), "Initial Entry Global Dim. 1" = field("Global Dimension 1 Filter"), "Initial Entry Global Dim. 2" = field("Global Dimension 2 Filter"), "Posting Date" = field("Date Filter"), "Currency Code" = field("Currency Filter")));
            Caption = 'Net Change (LCY)';
            Editable = false;
            AutoFormatType = 1;
        }
        field(62; "Purchases (LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = -sum("Vendor Ledger Entry"."Purchase (LCY)" where("Vendor No." = field("No."), "Global Dimension 1 Code" = field("Global Dimension 1 Filter"), "Global Dimension 2 Code" = field("Global Dimension 2 Filter"), "Posting Date" = field("Date Filter"), "Currency Code" = field("Currency Filter")));
            Caption = 'Purchases (LCY)';
            Editable = false;
            AutoFormatType = 1;
        }
        field(64; "Inv. Discounts (LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = -sum("Vendor Ledger Entry"."Inv. Discount (LCY)" where("Vendor No." = field("No."), "Global Dimension 1 Code" = field("Global Dimension 1 Filter"), "Global Dimension 2 Code" = field("Global Dimension 2 Filter"), "Posting Date" = field("Date Filter"), "Currency Code" = field("Currency Filter")));
            Caption = 'Inv. Discounts (LCY)';
            Editable = false;
            AutoFormatType = 1;
        }
        field(65; "Pmt. Discounts (LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Detailed Vendor Ledg. Entry"."Amount (LCY)" where("Vendor No." = field("No."), "Entry Type" = filter("Payment Discount" .. "Payment Discount (VAT Adjustment)"), "Initial Entry Global Dim. 1" = field("Global Dimension 1 Filter"), "Initial Entry Global Dim. 2" = field("Global Dimension 2 Filter"), "Posting Date" = field("Date Filter"), "Currency Code" = field("Currency Filter")));
            Caption = 'Pmt. Discounts (LCY)';
            Editable = false;
            AutoFormatType = 1;
        }
        field(66; "Balance Due"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = -sum("Detailed Vendor Ledg. Entry".Amount where("Vendor No." = field("No."), "Initial Entry Due Date" = field(upperlimit("Date Filter")), "Initial Entry Global Dim. 1" = field("Global Dimension 1 Filter"), "Initial Entry Global Dim. 2" = field("Global Dimension 2 Filter"), "Currency Code" = field("Currency Filter")));
            Caption = 'Balance Due';
            Editable = false;
            AutoFormatType = 1;
            AutoFormatExpression = "Currency Code";
        }
        field(67; "Balance Due (LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = -sum("Detailed Vendor Ledg. Entry"."Amount (LCY)" where("Vendor No." = field("No."), "Initial Entry Due Date" = field(upperlimit("Date Filter")), "Initial Entry Global Dim. 1" = field("Global Dimension 1 Filter"), "Initial Entry Global Dim. 2" = field("Global Dimension 2 Filter"), "Currency Code" = field("Currency Filter")));
            Caption = 'Balance Due (LCY)';
            Editable = false;
            AutoFormatType = 1;
        }
        field(69; Payments; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Detailed Vendor Ledg. Entry".Amount where("Initial Document Type" = const(Payment), "Entry Type" = const("Initial Entry"), "Vendor No." = field("No."), "Initial Entry Global Dim. 1" = field("Global Dimension 1 Filter"), "Initial Entry Global Dim. 2" = field("Global Dimension 2 Filter"), "Posting Date" = field("Date Filter"), "Currency Code" = field("Currency Filter")));
            Caption = 'Payments';
            Editable = false;
            AutoFormatType = 1;
            AutoFormatExpression = "Currency Code";
        }
        field(70; "Invoice Amounts"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = -sum("Detailed Vendor Ledg. Entry".Amount where("Initial Document Type" = const(Invoice), "Entry Type" = const("Initial Entry"), "Vendor No." = field("No."), "Initial Entry Global Dim. 1" = field("Global Dimension 1 Filter"), "Initial Entry Global Dim. 2" = field("Global Dimension 2 Filter"), "Posting Date" = field("Date Filter"), "Currency Code" = field("Currency Filter")));
            Caption = 'Invoice Amounts';
            Editable = false;
            AutoFormatType = 1;
            AutoFormatExpression = "Currency Code";
        }
        field(71; "Cr. Memo Amounts"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Detailed Vendor Ledg. Entry".Amount where("Initial Document Type" = const("Credit Memo"), "Entry Type" = const("Initial Entry"), "Vendor No." = field("No."), "Initial Entry Global Dim. 1" = field("Global Dimension 1 Filter"), "Initial Entry Global Dim. 2" = field("Global Dimension 2 Filter"), "Posting Date" = field("Date Filter"), "Currency Code" = field("Currency Filter")));
            Caption = 'Cr. Memo Amounts';
            Editable = false;
            AutoFormatType = 1;
            AutoFormatExpression = "Currency Code";
        }
        field(72; "Finance Charge Memo Amounts"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = -sum("Detailed Vendor Ledg. Entry".Amount where("Initial Document Type" = const("Finance Charge Memo"), "Entry Type" = const("Initial Entry"), "Vendor No." = field("No."), "Initial Entry Global Dim. 1" = field("Global Dimension 1 Filter"), "Initial Entry Global Dim. 2" = field("Global Dimension 2 Filter"), "Posting Date" = field("Date Filter"), "Currency Code" = field("Currency Filter")));
            Caption = 'Finance Charge Memo Amounts';
            Editable = false;
            AutoFormatType = 1;
            AutoFormatExpression = "Currency Code";
        }
        field(74; "Payments (LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Detailed Vendor Ledg. Entry"."Amount (LCY)" where("Initial Document Type" = const(Payment), "Entry Type" = const("Initial Entry"), "Vendor No." = field("No."), "Initial Entry Global Dim. 1" = field("Global Dimension 1 Filter"), "Initial Entry Global Dim. 2" = field("Global Dimension 2 Filter"), "Posting Date" = field("Date Filter"), "Currency Code" = field("Currency Filter")));
            Caption = 'Payments (LCY)';
            Editable = false;
            AutoFormatType = 1;
        }
        field(75; "Inv. Amounts (LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = -sum("Detailed Vendor Ledg. Entry"."Amount (LCY)" where("Initial Document Type" = const(Invoice), "Entry Type" = const("Initial Entry"), "Vendor No." = field("No."), "Initial Entry Global Dim. 1" = field("Global Dimension 1 Filter"), "Initial Entry Global Dim. 2" = field("Global Dimension 2 Filter"), "Posting Date" = field("Date Filter"), "Currency Code" = field("Currency Filter")));
            Caption = 'Inv. Amounts (LCY)';
            Editable = false;
            AutoFormatType = 1;
        }
        field(76; "Cr. Memo Amounts (LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Detailed Vendor Ledg. Entry"."Amount (LCY)" where("Initial Document Type" = const("Credit Memo"), "Entry Type" = const("Initial Entry"), "Vendor No." = field("No."), "Initial Entry Global Dim. 1" = field("Global Dimension 1 Filter"), "Initial Entry Global Dim. 2" = field("Global Dimension 2 Filter"), "Posting Date" = field("Date Filter"), "Currency Code" = field("Currency Filter")));
            Caption = 'Cr. Memo Amounts (LCY)';
            Editable = false;
            AutoFormatType = 1;
        }
        field(77; "Fin. Charge Memo Amounts (LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = -sum("Detailed Vendor Ledg. Entry"."Amount (LCY)" where("Initial Document Type" = const("Finance Charge Memo"), "Entry Type" = const("Initial Entry"), "Vendor No." = field("No."), "Initial Entry Global Dim. 1" = field("Global Dimension 1 Filter"), "Initial Entry Global Dim. 2" = field("Global Dimension 2 Filter"), "Posting Date" = field("Date Filter"), "Currency Code" = field("Currency Filter")));
            Caption = 'Fin. Charge Memo Amounts (LCY)';
            Editable = false;
            AutoFormatType = 1;
        }
        field(78; "Outstanding Orders"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Purchase Line"."Outstanding Amount" where("Document Type" = const("Order"), "Pay-to Vendor No." = field("No."), "Shortcut Dimension 1 Code" = field("Global Dimension 1 Filter"), "Shortcut Dimension 2 Code" = field("Global Dimension 2 Filter"), "Currency Code" = field("Currency Filter")));
            AccessByPermission = tabledata "Purch. Rcpt. Header" = R;
            Caption = 'Outstanding Orders';
            Editable = false;
            AutoFormatType = 1;
            AutoFormatExpression = "Currency Code";
        }
        field(79; "Amt. Rcd. Not Invoiced"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Purchase Line"."Amt. Rcd. Not Invoiced" where("Document Type" = const("Order"), "Pay-to Vendor No." = field("No."), "Shortcut Dimension 1 Code" = field("Global Dimension 1 Filter"), "Shortcut Dimension 2 Code" = field("Global Dimension 2 Filter"), "Currency Code" = field("Currency Filter")));
            AccessByPermission = tabledata "Purch. Rcpt. Header" = R;
            Caption = 'Amt. Rcd. Not Invoiced';
            Editable = false;
            AutoFormatType = 1;
            AutoFormatExpression = "Currency Code";
        }
        field(80; "Application Method"; Option)
        {
            Caption = 'Application Method';
            OptionCaption = 'Manual,Apply to Oldest';
            OptionMembers = Manual,"Apply to Oldest";
        }
        field(82; "Prices Including VAT"; Boolean)
        {
            Caption = 'Prices Including VAT';

            trigger OnValidate()
            var
                PurchPrice: Record "Purchase Price";
                Item: Record Item;
                VATPostingSetup: Record "VAT Posting Setup";
                Currency: Record Currency;
                ConfirmManagement: Codeunit "Confirm Management";
            begin
                PurchPrice.SETCURRENTKEY("Vendor No.");
                PurchPrice.SETRANGE("Vendor No.","No.");
                IF PurchPrice.FIND('-') THEN BEGIN
                  IF VATPostingSetup.GET('','') THEN;
                  IF ConfirmManagement.GetResponseOrDefault(
                       STRSUBSTNO(
                         Text002,
                         FIELDCAPTION("Prices Including VAT"),"Prices Including VAT",PurchPrice.TABLECAPTION),TRUE)
                  THEN
                    REPEAT
                      IF PurchPrice."Item No." <> Item."No." THEN
                        Item.GET(PurchPrice."Item No.");
                      IF ("VAT Bus. Posting Group" <> VATPostingSetup."VAT Bus. Posting Group") OR
                         (Item."VAT Prod. Posting Group" <> VATPostingSetup."VAT Prod. Posting Group")
                      THEN
                        VATPostingSetup.GET("VAT Bus. Posting Group",Item."VAT Prod. Posting Group");
                      IF PurchPrice."Currency Code" = '' THEN
                        Currency.InitRoundingPrecision
                      ELSE
                        IF PurchPrice."Currency Code" <> Currency.Code THEN
                          Currency.GET(PurchPrice."Currency Code");
                      IF VATPostingSetup."VAT %" <> 0 THEN BEGIN
                        IF "Prices Including VAT" THEN
                          PurchPrice."Direct Unit Cost" :=
                            ROUND(
                              PurchPrice."Direct Unit Cost" * (1 + VATPostingSetup."VAT %" / 100),
                              Currency."Unit-Amount Rounding Precision")
                        ELSE
                          PurchPrice."Direct Unit Cost" :=
                            ROUND(
                              PurchPrice."Direct Unit Cost" / (1 + VATPostingSetup."VAT %" / 100),
                              Currency."Unit-Amount Rounding Precision");
                        PurchPrice.MODIFY;
                      END;
                    UNTIL PurchPrice.NEXT = 0;
                END;
            end;
        }
        field(84; "Fax No."; Text[30])
        {
            Caption = 'Fax No.';
        }
        field(85; "Telex Answer Back"; Text[20])
        {
            Caption = 'Telex Answer Back';
        }
        field(86; "VAT Registration No."; Text[20])
        {
            Caption = 'VAT Registration No.';

            trigger OnValidate()
            begin
                "VAT Registration No." := UPPERCASE("VAT Registration No.");
                IF "VAT Registration No." <> xRec."VAT Registration No." THEN
                  VATRegistrationValidation;
            end;
        }
        field(88; "Gen. Bus. Posting Group"; Code[20])
        {
            TableRelation = "Gen. Business Posting Group";
            Caption = 'Gen. Bus. Posting Group';

            trigger OnValidate()
            begin
                IF xRec."Gen. Bus. Posting Group" <> "Gen. Bus. Posting Group" THEN
                  IF GenBusPostingGrp.ValidateVatBusPostingGroup(GenBusPostingGrp,"Gen. Bus. Posting Group") THEN
                    VALIDATE("VAT Bus. Posting Group",GenBusPostingGrp."Def. VAT Bus. Posting Group");
            end;
        }
        field(89; Picture; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by Image field';
            Caption = 'Picture';
            Subtype = Bitmap;
        }
        field(90; GLN; Code[13])
        {
            Caption = 'GLN';
            Numeric = true;

            trigger OnValidate()
            var
                GLNCalculator: Codeunit "GLN Calculator";
            begin
                IF GLN <> '' THEN
                  GLNCalculator.AssertValidCheckDigit13(GLN);
            end;
        }
        field(91; "Post Code"; Code[20])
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
        field(92; County; Text[30])
        {
            Caption = 'County';
            CaptionClass = '5,1,' + "Country/Region Code";
        }
        field(97; "Debit Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Detailed Vendor Ledg. Entry"."Debit Amount" where("Vendor No." = field("No."), "Entry Type" = filter(<> Application), "Initial Entry Global Dim. 1" = field("Global Dimension 1 Filter"), "Initial Entry Global Dim. 2" = field("Global Dimension 2 Filter"), "Posting Date" = field("Date Filter"), "Currency Code" = field("Currency Filter")));
            Caption = 'Debit Amount';
            BlankZero = true;
            Editable = false;
            AutoFormatType = 1;
            AutoFormatExpression = "Currency Code";
        }
        field(98; "Credit Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Detailed Vendor Ledg. Entry"."Credit Amount" where("Vendor No." = field("No."), "Entry Type" = filter(<> Application), "Initial Entry Global Dim. 1" = field("Global Dimension 1 Filter"), "Initial Entry Global Dim. 2" = field("Global Dimension 2 Filter"), "Posting Date" = field("Date Filter"), "Currency Code" = field("Currency Filter")));
            Caption = 'Credit Amount';
            BlankZero = true;
            Editable = false;
            AutoFormatType = 1;
            AutoFormatExpression = "Currency Code";
        }
        field(99; "Debit Amount (LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Detailed Vendor Ledg. Entry"."Debit Amount (LCY)" where("Vendor No." = field("No."), "Entry Type" = filter(<> Application), "Initial Entry Global Dim. 1" = field("Global Dimension 1 Filter"), "Initial Entry Global Dim. 2" = field("Global Dimension 2 Filter"), "Posting Date" = field("Date Filter"), "Currency Code" = field("Currency Filter")));
            Caption = 'Debit Amount (LCY)';
            BlankZero = true;
            Editable = false;
            AutoFormatType = 1;
        }
        field(100; "Credit Amount (LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Detailed Vendor Ledg. Entry"."Credit Amount (LCY)" where("Vendor No." = field("No."), "Entry Type" = filter(<> Application), "Initial Entry Global Dim. 1" = field("Global Dimension 1 Filter"), "Initial Entry Global Dim. 2" = field("Global Dimension 2 Filter"), "Posting Date" = field("Date Filter"), "Currency Code" = field("Currency Filter")));
            Caption = 'Credit Amount (LCY)';
            BlankZero = true;
            Editable = false;
            AutoFormatType = 1;
        }
        field(102; "E-Mail"; Text[80])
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
        field(103; "Home Page"; Text[80])
        {
            ExtendedDatatype = URL;
            Caption = 'Home Page';
        }
        field(104; "Reminder Amounts"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = -sum("Detailed Vendor Ledg. Entry".Amount where("Initial Document Type" = const(Reminder), "Entry Type" = const("Initial Entry"), "Vendor No." = field("No."), "Initial Entry Global Dim. 1" = field("Global Dimension 1 Filter"), "Initial Entry Global Dim. 2" = field("Global Dimension 2 Filter"), "Posting Date" = field("Date Filter"), "Currency Code" = field("Currency Filter")));
            Caption = 'Reminder Amounts';
            Editable = false;
            AutoFormatType = 1;
            AutoFormatExpression = "Currency Code";
        }
        field(105; "Reminder Amounts (LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = -sum("Detailed Vendor Ledg. Entry"."Amount (LCY)" where("Initial Document Type" = const(Reminder), "Entry Type" = const("Initial Entry"), "Vendor No." = field("No."), "Initial Entry Global Dim. 1" = field("Global Dimension 1 Filter"), "Initial Entry Global Dim. 2" = field("Global Dimension 2 Filter"), "Posting Date" = field("Date Filter"), "Currency Code" = field("Currency Filter")));
            Caption = 'Reminder Amounts (LCY)';
            Editable = false;
            AutoFormatType = 1;
        }
        field(107; "No. Series"; Code[20])
        {
            TableRelation = "No. Series";
            Caption = 'No. Series';
            Editable = false;
        }
        field(108; "Tax Area Code"; Code[20])
        {
            TableRelation = "Tax Area";
            Caption = 'Tax Area Code';
        }
        field(109; "Tax Liable"; Boolean)
        {
            Caption = 'Tax Liable';
        }
        field(110; "VAT Bus. Posting Group"; Code[20])
        {
            TableRelation = "VAT Business Posting Group";
            Caption = 'VAT Bus. Posting Group';
        }
        field(111; "Currency Filter"; Code[10])
        {
            FieldClass = FlowFilter;
            TableRelation = Currency;
            Caption = 'Currency Filter';
        }
        field(113; "Outstanding Orders (LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Purchase Line"."Outstanding Amount (LCY)" where("Document Type" = const("Order"), "Pay-to Vendor No." = field("No."), "Shortcut Dimension 1 Code" = field("Global Dimension 1 Filter"), "Shortcut Dimension 2 Code" = field("Global Dimension 2 Filter"), "Currency Code" = field("Currency Filter")));
            AccessByPermission = tabledata "Purch. Rcpt. Header" = R;
            Caption = 'Outstanding Orders (LCY)';
            Editable = false;
            AutoFormatType = 1;
        }
        field(114; "Amt. Rcd. Not Invoiced (LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Purchase Line"."Amt. Rcd. Not Invoiced (LCY)" where("Document Type" = const("Order"), "Pay-to Vendor No." = field("No."), "Shortcut Dimension 1 Code" = field("Global Dimension 1 Filter"), "Shortcut Dimension 2 Code" = field("Global Dimension 2 Filter"), "Currency Code" = field("Currency Filter")));
            AccessByPermission = tabledata "Purch. Rcpt. Header" = R;
            Caption = 'Amt. Rcd. Not Invoiced (LCY)';
            Editable = false;
            AutoFormatType = 1;
        }
        field(116; "Block Payment Tolerance"; Boolean)
        {
            Caption = 'Block Payment Tolerance';
        }
        field(117; "Pmt. Disc. Tolerance (LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Detailed Vendor Ledg. Entry"."Amount (LCY)" where("Vendor No." = field("No."), "Entry Type" = filter("Payment Discount Tolerance" | "Payment Discount Tolerance (VAT Adjustment)" | "Payment Discount Tolerance (VAT Excl.)"), "Initial Entry Global Dim. 1" = field("Global Dimension 1 Filter"), "Initial Entry Global Dim. 2" = field("Global Dimension 2 Filter"), "Posting Date" = field("Date Filter"), "Currency Code" = field("Currency Filter")));
            Caption = 'Pmt. Disc. Tolerance (LCY)';
            Editable = false;
            AutoFormatType = 1;
        }
        field(118; "Pmt. Tolerance (LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Detailed Vendor Ledg. Entry"."Amount (LCY)" where("Vendor No." = field("No."), "Entry Type" = filter("Payment Tolerance" | "Payment Tolerance (VAT Adjustment)" | "Payment Tolerance (VAT Excl.)"), "Initial Entry Global Dim. 1" = field("Global Dimension 1 Filter"), "Initial Entry Global Dim. 2" = field("Global Dimension 2 Filter"), "Posting Date" = field("Date Filter"), "Currency Code" = field("Currency Filter")));
            Caption = 'Pmt. Tolerance (LCY)';
            Editable = false;
            AutoFormatType = 1;
        }
        field(119; "IC Partner Code"; Code[20])
        {
            TableRelation = "IC Partner";
            Caption = 'IC Partner Code';

            trigger OnValidate()
            var
                VendLedgEntry: Record "Vendor Ledger Entry";
                AccountingPeriod: Record "Accounting Period";
                ICPartner: Record "IC Partner";
                ConfirmManagement: Codeunit "Confirm Management";
            begin
                IF xRec."IC Partner Code" <> "IC Partner Code" THEN BEGIN
                  IF NOT VendLedgEntry.SETCURRENTKEY("Vendor No.",Open) THEN
                    VendLedgEntry.SETCURRENTKEY("Vendor No.");
                  VendLedgEntry.SETRANGE("Vendor No.","No.");
                  VendLedgEntry.SETRANGE(Open,TRUE);
                  IF VendLedgEntry.FINDLAST THEN
                    ERROR(Text010,FIELDCAPTION("IC Partner Code"),TABLECAPTION);

                  VendLedgEntry.RESET;
                  VendLedgEntry.SETCURRENTKEY("Vendor No.","Posting Date");
                  VendLedgEntry.SETRANGE("Vendor No.","No.");
                  AccountingPeriod.SETRANGE(Closed,FALSE);
                  IF AccountingPeriod.FINDFIRST THEN BEGIN
                    VendLedgEntry.SETFILTER("Posting Date",'>=%1',AccountingPeriod."Starting Date");
                    IF VendLedgEntry.FINDFIRST THEN
                      IF NOT ConfirmManagement.GetResponseOrDefault(STRSUBSTNO(Text009,TABLECAPTION),TRUE) THEN
                        "IC Partner Code" := xRec."IC Partner Code";
                  END;
                END;

                IF "IC Partner Code" <> '' THEN BEGIN
                  ICPartner.GET("IC Partner Code");
                  IF (ICPartner."Vendor No." <> '') AND (ICPartner."Vendor No." <> "No.") THEN
                    ERROR(Text008,FIELDCAPTION("IC Partner Code"),"IC Partner Code",TABLECAPTION,ICPartner."Vendor No.");
                  ICPartner."Vendor No." := "No.";
                  ICPartner.MODIFY;
                END;

                IF (xRec."IC Partner Code" <> "IC Partner Code") AND ICPartner.GET(xRec."IC Partner Code") THEN BEGIN
                  ICPartner."Vendor No." := '';
                  ICPartner.MODIFY;
                END;
            end;
        }
        field(120; Refunds; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = -sum("Detailed Vendor Ledg. Entry".Amount where("Initial Document Type" = const(Refund), "Entry Type" = const("Initial Entry"), "Vendor No." = field("No."), "Initial Entry Global Dim. 1" = field("Global Dimension 1 Filter"), "Initial Entry Global Dim. 2" = field("Global Dimension 2 Filter"), "Posting Date" = field("Date Filter"), "Currency Code" = field("Currency Filter")));
            Caption = 'Refunds';
        }
        field(121; "Refunds (LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = -sum("Detailed Vendor Ledg. Entry"."Amount (LCY)" where("Initial Document Type" = const(Refund), "Entry Type" = const("Initial Entry"), "Vendor No." = field("No."), "Initial Entry Global Dim. 1" = field("Global Dimension 1 Filter"), "Initial Entry Global Dim. 2" = field("Global Dimension 2 Filter"), "Posting Date" = field("Date Filter"), "Currency Code" = field("Currency Filter")));
            Caption = 'Refunds (LCY)';
        }
        field(122; "Other Amounts"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = -sum("Detailed Vendor Ledg. Entry".Amount where("Initial Document Type" = const(" "), "Entry Type" = const("Initial Entry"), "Vendor No." = field("No."), "Initial Entry Global Dim. 1" = field("Global Dimension 1 Filter"), "Initial Entry Global Dim. 2" = field("Global Dimension 2 Filter"), "Posting Date" = field("Date Filter"), "Currency Code" = field("Currency Filter")));
            Caption = 'Other Amounts';
        }
        field(123; "Other Amounts (LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = -sum("Detailed Vendor Ledg. Entry"."Amount (LCY)" where("Initial Document Type" = const(" "), "Entry Type" = const("Initial Entry"), "Vendor No." = field("No."), "Initial Entry Global Dim. 1" = field("Global Dimension 1 Filter"), "Initial Entry Global Dim. 2" = field("Global Dimension 2 Filter"), "Posting Date" = field("Date Filter"), "Currency Code" = field("Currency Filter")));
            Caption = 'Other Amounts (LCY)';
        }
        field(124; "Prepayment %"; Decimal)
        {
            Caption = 'Prepayment %';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            MaxValue = 100;
        }
        field(125; "Outstanding Invoices"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Purchase Line"."Outstanding Amount" where("Document Type" = const(Invoice), "Pay-to Vendor No." = field("No."), "Shortcut Dimension 1 Code" = field("Global Dimension 1 Filter"), "Shortcut Dimension 2 Code" = field("Global Dimension 2 Filter"), "Currency Code" = field("Currency Filter")));
            AccessByPermission = tabledata "Purch. Rcpt. Header" = R;
            Caption = 'Outstanding Invoices';
            Editable = false;
            AutoFormatType = 1;
            AutoFormatExpression = "Currency Code";
        }
        field(126; "Outstanding Invoices (LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Purchase Line"."Outstanding Amount (LCY)" where("Document Type" = const(Invoice), "Pay-to Vendor No." = field("No."), "Shortcut Dimension 1 Code" = field("Global Dimension 1 Filter"), "Shortcut Dimension 2 Code" = field("Global Dimension 2 Filter"), "Currency Code" = field("Currency Filter")));
            AccessByPermission = tabledata "Purch. Rcpt. Header" = R;
            Caption = 'Outstanding Invoices (LCY)';
            Editable = false;
            AutoFormatType = 1;
        }
        field(130; "Pay-to No. Of Archived Doc."; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purchase Header Archive" where("Document Type" = const("Order"), "Pay-to Vendor No." = field("No.")));
            Caption = 'Pay-to No. Of Archived Doc.';
        }
        field(131; "Buy-from No. Of Archived Doc."; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purchase Header Archive" where("Document Type" = const("Order"), "Buy-from Vendor No." = field("No.")));
            Caption = 'Buy-from No. Of Archived Doc.';
        }
        field(132; "Partner Type"; Option)
        {
            Caption = 'Partner Type';
            OptionCaption = ' ,Company,Person';
            OptionMembers = " ",Company,Person;
        }
        field(140; Image; Media)
        {
            ExtendedDatatype = Person;
            Caption = 'Image';
        }
        field(150; "Privacy Blocked"; Boolean)
        {
            Caption = 'Privacy Blocked';

            trigger OnValidate()
            begin
                IF "Privacy Blocked" THEN
                  Blocked := Blocked::All
                ELSE
                  Blocked := Blocked::" ";
            end;
        }
        field(160; "Disable Search by Name"; Boolean)
        {
            DataClassification = SystemMetadata;
            Caption = 'Disable Search by Name';
        }
        field(170; "Creditor No."; Code[20])
        {
            Caption = 'Creditor No.';
        }
        field(288; "Preferred Bank Account Code"; Code[20])
        {
            TableRelation = "Vendor Bank Account".Code where("Vendor No." = field("No."));
            Caption = 'Preferred Bank Account Code';
        }
        field(840; "Cash Flow Payment Terms Code"; Code[10])
        {
            TableRelation = "Payment Terms";
            Caption = 'Cash Flow Payment Terms Code';
        }
        field(5049; "Primary Contact No."; Code[20])
        {
            TableRelation = Contact;
            Caption = 'Primary Contact No.';

            trigger OnValidate()
            var
                Cont: Record Contact;
                ContBusRel: Record "Contact Business Relation";
            begin
                Contact := '';
                IF "Primary Contact No." <> '' THEN BEGIN
                  Cont.GET("Primary Contact No.");

                  ContBusRel.FindOrRestoreContactBusinessRelation(Cont,Rec,ContBusRel."Link to Table"::Vendor);

                  IF Cont."Company No." <> ContBusRel."Contact No." THEN
                    ERROR(Text004,Cont."No.",Cont.Name,"No.",Name);

                  IF Cont.Type = Cont.Type::Person THEN
                    Contact := Cont.Name;

                  IF Cont."Phone No." <> '' THEN
                    "Phone No." := Cont."Phone No.";
                  IF Cont."E-Mail" <> '' THEN
                    "E-Mail" := Cont."E-Mail";
                END;
            end;

            trigger OnLookup()
            var
                Cont: Record Contact;
                ContBusRel: Record "Contact Business Relation";
                TempVend: Record Vendor temporary;
            begin
                ContBusRel.SETCURRENTKEY("Link to Table","No.");
                ContBusRel.SETRANGE("Link to Table",ContBusRel."Link to Table"::Vendor);
                ContBusRel.SETRANGE("No.","No.");
                IF ContBusRel.FINDFIRST THEN
                  Cont.SETRANGE("Company No.",ContBusRel."Contact No.")
                ELSE
                  Cont.SETRANGE("No.",'');

                IF "Primary Contact No." <> '' THEN
                  IF Cont.GET("Primary Contact No.") THEN ;
                IF PAGE.RUNMODAL(0,Cont) = ACTION::LookupOK THEN BEGIN
                  TempVend.COPY(Rec);
                  FIND;
                  TRANSFERFIELDS(TempVend,FALSE);
                  VALIDATE("Primary Contact No.",Cont."No.");
                END;
            end;
        }
        field(5700; "Responsibility Center"; Code[10])
        {
            TableRelation = "Responsibility Center";
            Caption = 'Responsibility Center';
        }
        field(5701; "Location Code"; Code[10])
        {
            TableRelation = Location where("Use As In-Transit" = const(false));
            Caption = 'Location Code';
        }
        field(5790; "Lead Time Calculation"; DateFormula)
        {
            AccessByPermission = tabledata "Purch. Rcpt. Header" = R;
            Caption = 'Lead Time Calculation';

            trigger OnValidate()
            begin
                LeadTimeMgt.CheckLeadTimeIsNotNegative("Lead Time Calculation");
            end;
        }
        field(7177; "No. of Pstd. Receipts"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purch. Rcpt. Header" where("Buy-from Vendor No." = field("No.")));
            Caption = 'No. of Pstd. Receipts';
            Editable = false;
        }
        field(7178; "No. of Pstd. Invoices"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purch. Inv. Header" where("Buy-from Vendor No." = field("No.")));
            Caption = 'No. of Pstd. Invoices';
            Editable = false;
        }
        field(7179; "No. of Pstd. Return Shipments"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Return Shipment Header" where("Buy-from Vendor No." = field("No.")));
            Caption = 'No. of Pstd. Return Shipments';
            Editable = false;
        }
        field(7180; "No. of Pstd. Credit Memos"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purch. Cr. Memo Hdr." where("Buy-from Vendor No." = field("No.")));
            Caption = 'No. of Pstd. Credit Memos';
            Editable = false;
        }
        field(7181; "Pay-to No. of Orders"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purchase Header" where("Document Type" = const("Order"), "Pay-to Vendor No." = field("No.")));
            AccessByPermission = tabledata "Purch. Rcpt. Header" = R;
            Caption = 'Pay-to No. of Orders';
            Editable = false;
        }
        field(7182; "Pay-to No. of Invoices"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purchase Header" where("Document Type" = const(Invoice), "Pay-to Vendor No." = field("No.")));
            Caption = 'Pay-to No. of Invoices';
            Editable = false;
        }
        field(7183; "Pay-to No. of Return Orders"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purchase Header" where("Document Type" = const("Return Order"), "Pay-to Vendor No." = field("No.")));
            AccessByPermission = tabledata "Return Shipment Header" = R;
            Caption = 'Pay-to No. of Return Orders';
            Editable = false;
        }
        field(7184; "Pay-to No. of Credit Memos"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purchase Header" where("Document Type" = const("Credit Memo"), "Pay-to Vendor No." = field("No.")));
            Caption = 'Pay-to No. of Credit Memos';
            Editable = false;
        }
        field(7185; "Pay-to No. of Pstd. Receipts"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purch. Rcpt. Header" where("Pay-to Vendor No." = field("No.")));
            Caption = 'Pay-to No. of Pstd. Receipts';
            Editable = false;
        }
        field(7186; "Pay-to No. of Pstd. Invoices"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purch. Inv. Header" where("Pay-to Vendor No." = field("No.")));
            Caption = 'Pay-to No. of Pstd. Invoices';
            Editable = false;
        }
        field(7187; "Pay-to No. of Pstd. Return S."; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Return Shipment Header" where("Pay-to Vendor No." = field("No.")));
            Caption = 'Pay-to No. of Pstd. Return S.';
            Editable = false;
        }
        field(7188; "Pay-to No. of Pstd. Cr. Memos"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purch. Cr. Memo Hdr." where("Pay-to Vendor No." = field("No.")));
            Caption = 'Pay-to No. of Pstd. Cr. Memos';
            Editable = false;
        }
        field(7189; "No. of Quotes"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purchase Header" where("Document Type" = const(Quote), "Buy-from Vendor No." = field("No.")));
            Caption = 'No. of Quotes';
            Editable = false;
        }
        field(7190; "No. of Blanket Orders"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purchase Header" where("Document Type" = const("Blanket Order"), "Buy-from Vendor No." = field("No.")));
            AccessByPermission = tabledata "Purch. Rcpt. Header" = R;
            Caption = 'No. of Blanket Orders';
            Editable = false;
        }
        field(7191; "No. of Orders"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purchase Header" where("Document Type" = const("Order"), "Buy-from Vendor No." = field("No.")));
            AccessByPermission = tabledata "Purch. Rcpt. Header" = R;
            Caption = 'No. of Orders';
        }
        field(7192; "No. of Invoices"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purchase Header" where("Document Type" = const(Invoice), "Buy-from Vendor No." = field("No.")));
            Caption = 'No. of Invoices';
            Editable = false;
        }
        field(7193; "No. of Return Orders"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purchase Header" where("Document Type" = const("Return Order"), "Buy-from Vendor No." = field("No.")));
            AccessByPermission = tabledata "Return Shipment Header" = R;
            Caption = 'No. of Return Orders';
            Editable = false;
        }
        field(7194; "No. of Credit Memos"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purchase Header" where("Document Type" = const("Credit Memo"), "Buy-from Vendor No." = field("No.")));
            Caption = 'No. of Credit Memos';
            Editable = false;
        }
        field(7195; "No. of Order Addresses"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Order Address" where("Vendor No." = field("No.")));
            Caption = 'No. of Order Addresses';
            Editable = false;
        }
        field(7196; "Pay-to No. of Quotes"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purchase Header" where("Document Type" = const(Quote), "Pay-to Vendor No." = field("No.")));
            Caption = 'Pay-to No. of Quotes';
            Editable = false;
        }
        field(7197; "Pay-to No. of Blanket Orders"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purchase Header" where("Document Type" = const("Blanket Order"), "Pay-to Vendor No." = field("No.")));
            AccessByPermission = tabledata "Purch. Rcpt. Header" = R;
            Caption = 'Pay-to No. of Blanket Orders';
        }
        field(7198; "No. of Incoming Documents"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Incoming Document" where("Vendor No." = field("No.")));
            Caption = 'No. of Incoming Documents';
            Editable = false;
        }
        field(7600; "Base Calendar Code"; Code[10])
        {
            TableRelation = "Base Calendar";
            Caption = 'Base Calendar Code';
        }
        field(7601; "Document Sending Profile"; Code[20])
        {
            TableRelation = "Document Sending Profile".Code;
            Caption = 'Document Sending Profile';
        }
        field(7602; "Validate EU Vat Reg. No."; Boolean)
        {
            Caption = 'Validate EU Vat Reg. No.';
        }
        field(8000; Id; Guid)
        {
            Caption = 'Id';
        }
        field(8001; "Currency Id"; Guid)
        {
            TableRelation = Currency.SystemId;
            Caption = 'Currency Id';

            trigger OnValidate()
            begin
                UpdateCurrencyCode;
            end;
        }
        field(8002; "Payment Terms Id"; Guid)
        {
            TableRelation = "Payment Terms".SystemId;
            Caption = 'Payment Terms Id';

            trigger OnValidate()
            begin
                UpdatePaymentTermsCode;
            end;
        }
        field(8003; "Payment Method Id"; Guid)
        {
            TableRelation = "Payment Method".SystemId;
            Caption = 'Payment Method Id';

            trigger OnValidate()
            begin
                UpdatePaymentMethodCode;
            end;
        }
        field(50000; "Vendor Type"; Option)
        {
            OptionCaption = 'Trade,Director';
            OptionMembers = Trade,Director;
        }
        field(50001; "Total Allowances"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Director Ledger Entry".Amount where(Type = const(Payment), "Director No" = field("No."), "Payroll Period" = field("Pay Period Filter"), "Non-Cash Benefit" = const(false), "Pay Mode" = field("Pay Mode Filter")));
            Editable = false;
        }
        field(50002; "Total Deductions"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Director Ledger Entry".Amount where(Type = filter(Deduction), "Director No" = field("No."), "Payroll Period" = field("Pay Period Filter")));
            Editable = false;
        }
        field(50003; "PIN Number"; Code[20])
        {
        }
        field(50004; "Cumm. PAYE"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Director Ledger Entry".Amount where("Director No" = field("No."), "Payroll Period" = field("Pay Period Filter"), Paye = const(true)));
            Editable = false;
        }
        field(50005; "Taxable Income"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Director Ledger Entry".Amount where("Director No" = field("No."), "Payroll Period" = field("Pay Period Filter"), Taxable = const(true)));
            Editable = false;
        }
        field(50006; "Payroll Pay Mode"; Code[20])
        {
            TableRelation = "Payroll Pay Mode";
        }
        field(50007; "Pay Mode Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Payroll Pay Mode";
        }
        field(50008; "Pays tax"; Boolean)
        {
        }
        field(50009; "Non Cash Benefit"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Director Ledger Entry".Amount where(Type = const(Payment), "Director No" = field("No."), "Payroll Period" = field("Pay Period Filter"), "Non-Cash Benefit" = const(true)));
        }
        field(50010; "Pay Period Filter"; Date)
        {
            FieldClass = FlowFilter;
            TableRelation = "Payroll PeriodX"."Starting Date";
        }
        field(50020; "Shortcut Dimension 3 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3));
            Caption = 'Shorstcut Dimension 3 Code';
            CaptionClass = '1,1,3';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(3,"Shortcut Dimension 3 Code");
            end;
        }
        field(50021; "Shortcut Dimension 4 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(4));
            Caption = 'Shortcut Dimension 4 Code';
            CaptionClass = '1,1,4';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(4,"Shortcut Dimension 4 Code");
            end;
        }
        field(50022; "Shortcut Dimension 5 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(5));
            Caption = 'Shortcut Dimension 5 Code';
            CaptionClass = '1,1,5';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(5,"Shortcut Dimension 5 Code");
            end;
        }
        field(50050; Vendorname; Code[50])
        {
        }
        field(50145; "Vendor Credit Limit(LCY)"; Decimal)
        {
        }
        field(50146; "Requisition Default Vendor"; Boolean)
        {
        }
        field(50147; "Vendor Retention Account"; Code[20])
        {
            TableRelation = Vendor."No." where(Retention = const(true));
        }
        field(50148; Retention; Boolean)
        {
        }
        field(50149; Tel; Code[20])
        {
        }
        field(50150; Email; Text[200])
        {
        }
        field(50151; "Bank Account Number"; Code[200])
        {
        }
        field(50152; "Bank Branch"; Code[200])
        {
            TableRelation = "Employee Bank AccountX"."Bank Branch No." where(Code = field("Vendor's Bank"));
        }
        field(50153; "Vendor's Bank"; Code[200])
        {
            TableRelation = "Employee Bank AccountX";
        }
        field(50154; "Bank Name"; Text[200])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Employee Bank AccountX"."Bank Name" where(Code = field("Vendor's Bank"), "Bank Branch No." = field("Bank Branch")));
            Editable = false;
        }
        field(50155; "Bank Branch Name"; Text[200])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Employee Bank AccountX"."Branch Name" where("Bank Branch No." = field("Bank Branch"), Code = field("Vendor's Bank")));
            Editable = false;
        }
        field(50156; Status; Option)
        {
            OptionCaption = ' ,Active,Inactive,Exited';
            OptionMembers = " ",Active,Inactive,Exited;
        }
        field(50157; "Appointment Date"; Date)
        {
        }
        field(50158; "Termination Date"; Date)
        {
        }
        field(50159; "Yagpo Cert. No."; Code[50])
        {
        }
        field(50160; Category; Code[200])
        {
        }
        field(50161; "Incorporation Certificate No."; Code[200])
        {
        }
        field(50162; Disability; Boolean)
        {
        }
        field(50163; "Tax Compliance"; Code[250])
        {
        }
        field(50164; "Certificate of Registration"; Code[200])
        {
        }
        field(50165; "Type of Work Done"; Text[250])
        {
        }
        field(50166; "Supplier Category"; Text[200])
        {
            TableRelation = "Supplier Category";
            DataClassification = ToBeClassified;
        }
        field(50167; "Special Category"; Text[200])
        {
            TableRelation = "Vendor Target Groups";
            DataClassification = ToBeClassified;
        }
        field(54004; Broker; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(54006; "Vendor Type1"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Unit Trust,Broker,Agent';
            OptionMembers = " ","Unit Trust",Broker,Agent;
        }
        field(70000; "KBA Code"; Code[10])
        {
            TableRelation = "Employee Bank AccountX".Code;
            DataClassification = ToBeClassified;
        }
        field(70001; "KBA Branch Code"; Code[10])
        {
            TableRelation = "Employee Bank AccountX"."Bank Branch No.";
            DataClassification = ToBeClassified;
        }
        field(70002; "Withholding Tax Code"; Code[10])
        {
            TableRelation = "Tariff Codes1";
            DataClassification = ToBeClassified;
        }
        field(70004; "Working Hours"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(70005; Prequalification; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Prequalified Suppliers1" where("Vendor No" = field("No.")));
        }
        field(70006; "Special Groups Type"; Code[50])
        {
            TableRelation = "Vendor Target Groups".Code;
            DataClassification = ToBeClassified;
        }
        field(70007; "Secondary Contact No."; Code[50])
        {
            TableRelation = Contact;
            DataClassification = ToBeClassified;
            Caption = 'Secondary Contact No.';

            trigger OnValidate()
            var
                Cont: Record Contact;
                ContBusRel: Record "Contact Business Relation";
            begin

                "Secondary Contact" := '';
                IF "Secondary Contact No." <> '' THEN BEGIN
                  Cont.GET("Secondary Contact No.");

                  ContBusRel.SETCURRENTKEY("Link to Table","No.");
                  ContBusRel.SETRANGE("Link to Table",ContBusRel."Link to Table"::Vendor);
                  ContBusRel.SETRANGE("No.","No.");
                  ContBusRel.FINDFIRST;

                  IF Cont."Company No." <> ContBusRel."Contact No." THEN
                    ERROR(Text004,Cont."No.",Cont.Name,"No.",Name);

                  IF Cont.Type = Cont.Type::Person THEN
                    "Secondary Contact" := Cont.Name
                END;
            end;

            trigger OnLookup()
            var
                Cont: Record Contact;
                ContBusRel: Record "Contact Business Relation";
            begin

                ContBusRel.SETCURRENTKEY("Link to Table","No.");
                ContBusRel.SETRANGE("Link to Table",ContBusRel."Link to Table"::Vendor);
                ContBusRel.SETRANGE("No.","No.");
                IF ContBusRel.FINDFIRST THEN
                  Cont.SETRANGE("Company No.",ContBusRel."Contact No.")
                ELSE
                  Cont.SETRANGE("No.",'');

                IF "Secondary Contact No." <> '' THEN
                  IF Cont.GET("Secondary Contact No.") THEN ;
                IF PAGE.RUNMODAL(0,Cont) = ACTION::LookupOK THEN
                  VALIDATE("Secondary Contact No.",Cont."No.");
            end;
        }
        field(70008; "Secondary Contact"; Text[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'Secondary Contact';

            trigger OnValidate()
            begin
                IF RMSetup.GET THEN
                  IF RMSetup."Bus. Rel. Code for Vendors" <> '' THEN
                    IF (xRec."Secondary Contact" = '') AND (xRec."Secondary Contact No." = '') THEN BEGIN
                      MODIFY;
                      // BC29: Standard function only accepts the Vendor table
                      // UpdateContFromVend.OnModify(Rec);
                      // BC29: Standard function only accepts the Vendor table
                      // UpdateContFromVend.InsertNewContactPerson(Rec,FALSE);
                      MODIFY(TRUE);
                    END
            end;
        }
        field(70009; "Maximum Order Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(70010; "Minimum Order Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(70011; "Supplier Registration No."; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(70012; "Registration Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(70013; "Registration Expiry Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(70014; "Maximum Order Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(70015; "Minimum Order Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(70016; ReviewerID; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(70017; "Vendor Bank"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(70018; "Bank Branch Code"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(70019; "SWIFT Code"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(70020; "IBAN Code"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(70021; "Procurement status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Open,Awarded;
        }
        field(70022; Paye; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(70023; "Net Pay"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(70060; "Ownership Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Sole Ownership.Partnership,Registered Company';
            OptionMembers = " ","Sole Ownership.Partnership","Registered Company";
        }
        field(70061; "Registration/Incorporation No."; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(70062; "Reg/Incorporation Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(70063; "Operations Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(70064; "PIN No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(70065; "NSSF No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(70066; "NHIF No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(70067; "Current Vendor Class"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(70068; "Vendor Cluster"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'General,Special';
            OptionMembers = General,Special;
        }
        field(70069; "Supplier Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Local,Foreign';
            OptionMembers = "Local",Foreign;
        }
        field(70070; "Nominal Capital LCY"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(70071; "Issued Capital LCY"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(70072; "Dealer Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Manufacturer,Distributor,Partner,Reseller,Other';
            OptionMembers = Manufacturer,Distributor,Partner,Reseller,Other;
        }
        field(70073; "Max Value of Business"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(70074; "Nature of Business"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(70075; "Fixed Line Tel No"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(70076; "Building/House No"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(70077; Floor; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(70078; "Plot No"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(70079; Street; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(70080; "Authorized Signatory Name"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(70081; "Signatory Designation"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(70082; "Vision Statement"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(70083; "Mission Statement"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(70084; "Total Number of Employees"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Search Name")
        {
        }
        key(Key3; "Vendor Posting Group")
        {
        }
        key(Key4; "Currency Code")
        {
        }
        key(Key5; Priority)
        {
        }
        key(Key6; "Country/Region Code")
        {
        }
        key(Key7; "Gen. Bus. Posting Group")
        {
        }
        key(Key8; "VAT Registration No.")
        {
        }
        key(Key9; Name)
        {
        }
        key(Key10; City)
        {
        }
        key(Key11; "Post Code")
        {
        }
        key(Key12; "Phone No.")
        {
        }
        key(Key13; Contact)
        {
        }
        key(Key14; Blocked)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "No.", Name, City, "Post Code", "Phone No.", Contact)
        {
        }
        fieldgroup(Brick; "No.", Name, "Balance (LCY)", Contact, "Balance Due (LCY)", Image)
        {
        }
    }

    var
        Text000: Label 'You cannot delete %1 %2 because there is at least one outstanding Purchase %3 for this vendor.';
        Text002: Label 'You have set %1 to %2. Do you want to update the %3 price list accordingly?';
        Text003: Label 'Do you wish to create a contact for %1 %2?';
        PurchSetup: Record "Purchases & Payables Setup";
        CommentLine: Record "Comment Line";
        PostCode: Record "Post Code";
        VendBankAcc: Record "Vendor Bank Account";
        OrderAddr: Record "Order Address";
        GenBusPostingGrp: Record "Gen. Business Posting Group";
        ItemCrossReference: Record "Item Reference";
        RMSetup: Record "Marketing Setup";
        ServiceItem: Record "Service Item";
        SalespersonPurchaser: Record "Salesperson/Purchaser";
        CustomizedCalendarChange: Record "Customized Calendar Change";
        NoSeriesMgt: Codeunit "No. Series";
        MoveEntries: Codeunit MoveEntries;
        UpdateContFromVend: Codeunit "VendCont-Update";
        DimMgt: Codeunit DimensionManagement;
        LeadTimeMgt: Codeunit "Lead-Time Management";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CalendarManagement: Codeunit "Calendar Management";
        InsertFromContact: Boolean;
        Text004: Label 'Contact %1 %2 is not related to vendor %3 %4.';
        Text005: Label 'post';
        Text006: Label 'create';
        Text007: Label 'You cannot %1 this type of document when Vendor %2 is blocked with type %3';
        Text008: Label 'The %1 %2 has been assigned to %3 %4.\The same %1 cannot be entered on more than one %3.';
        Text009: Label 'Reconciling IC transactions may be difficult if you change IC Partner Code because this %1 has ledger entries in a fiscal year that has not yet been closed.\ Do you still want to change the IC Partner Code?';
        Text010: Label 'You cannot change the contents of the %1 field because this %2 has one or more open ledger entries.';
        Text011: Label 'Before you can use Online Map, you must fill in the Online Map Setup window.\See Setting Up Online Map in Help.';
        SelectVendorErr: Label 'You must select an existing vendor.';
        CreateNewVendTxt: Label 'Create a new vendor card for %1.';
        VendNotRegisteredTxt: Label 'This vendor is not registered. To continue, choose one of the following options:';
        SelectVendTxt: Label 'Select an existing vendor.';
        InsertFromTemplate: Boolean;
        PrivacyBlockedActionErr: Label 'You cannot %1 this type of document when Vendor %2 is blocked for privacy.';
        PrivacyBlockedGenericTxt: Label 'Privacy Blocked must not be true for vendor %1.';
        ConfirmBlockedPrivacyBlockedQst: Label 'If you change the Blocked field, the Privacy Blocked field is changed to No. Do you want to continue?';
        CanNotChangeBlockedDueToPrivacyBlockedErr: Label 'The Blocked field cannot be changed because the user is blocked for privacy reasons.';
        PhoneNoCannotContainLettersErr: Label 'You cannot enter letters in this field.';

    procedure AssistEdit(OldVend: Record "Vendor Registration"): Boolean
    var
        Vend: Record "Vendor Registration";
    begin
        WITH Vend DO BEGIN
          Vend := Rec;
          PurchSetup.GET;
          PurchSetup.TESTFIELD("Vendor Nos.");
          IF NoSeriesMgt.LookupRelatedNoSeries(PurchSetup."Vendor Nos.", OldVend."No. Series", "No. Series") THEN BEGIN
            PurchSetup.GET;
            PurchSetup.TESTFIELD("Vendor Nos.");
            "No." := NoSeriesMgt.GetNextNo("No. Series");
            Rec := Vend;
            EXIT(TRUE);
          END;
        END;
    end;

    procedure ValidateShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    begin
        DimMgt.ValidateDimValueCode(FieldNumber,ShortcutDimCode);
        DimMgt.SaveDefaultDim(DATABASE::Vendor,"No.",FieldNumber,ShortcutDimCode);
        MODIFY;
    end;

    procedure ShowContact()
    var
        ContBusRel: Record "Contact Business Relation";
        Cont: Record Contact;
        OfficeContact: Record Contact;
        OfficeMgt: Codeunit "Office Management";
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        IF OfficeMgt.GetContact(OfficeContact,"No.") AND (OfficeContact.COUNT = 1) THEN
          PAGE.RUN(PAGE::"Contact Card",OfficeContact)
        ELSE BEGIN
          IF "No." = '' THEN
            EXIT;

          ContBusRel.SETCURRENTKEY("Link to Table","No.");
          ContBusRel.SETRANGE("Link to Table",ContBusRel."Link to Table"::Vendor);
          ContBusRel.SETRANGE("No.","No.");
          IF NOT ContBusRel.FINDFIRST THEN BEGIN
            IF NOT ConfirmManagement.GetResponseOrDefault(STRSUBSTNO(Text003,TABLECAPTION,"No."),TRUE) THEN
              EXIT;
            // BC29: Standard function only accepts the Vendor table
            // UpdateContFromVend.InsertNewContact(Rec,FALSE);
            ContBusRel.FINDFIRST;
          END;
          COMMIT;

          Cont.FILTERGROUP(2);
          Cont.SETRANGE("Company No.",ContBusRel."Contact No.");
          PAGE.RUN(PAGE::"Contact List",Cont);
        END;
    end;

    procedure SetInsertFromContact(FromContact: Boolean)
    begin
        InsertFromContact := FromContact;
    end;

    procedure CheckBlockedVendOnDocs(Vend2: Record Vendor; Transaction: Boolean)
    begin
        IF Vend2."Privacy Blocked" THEN
          VendPrivacyBlockedErrorMessage(Vend2,Transaction);

        IF Vend2.Blocked = Vend2.Blocked::All THEN
          VendBlockedErrorMessage(Vend2,Transaction);
    end;

    procedure CheckBlockedVendOnJnls(Vend2: Record Vendor; DocType: Option " ",Payment,Invoice,"Credit Memo","Finance Charge Memo",Reminder,Refund; Transaction: Boolean)
    begin
        WITH Vend2 DO BEGIN
          IF "Privacy Blocked" THEN
            VendPrivacyBlockedErrorMessage(Vend2,Transaction);

          IF (Blocked = Blocked::All) OR
             (Blocked = Blocked::Payment) AND (DocType = DocType::Payment)
          THEN
            VendBlockedErrorMessage(Vend2,Transaction);
        END;
    end;

    procedure CreateAndShowNewInvoice()
    var
        PurchaseHeader: Record "Purchase Header";
    begin
        PurchaseHeader."Document Type" := PurchaseHeader."Document Type"::Invoice;
        PurchaseHeader.SETRANGE("Buy-from Vendor No.","No.");
        PurchaseHeader.INSERT(TRUE);
        COMMIT;
        PAGE.RUN(PAGE::"Purchase Invoice",PurchaseHeader)
    end;

    procedure CreateAndShowNewCreditMemo()
    var
        PurchaseHeader: Record "Purchase Header";
    begin
        PurchaseHeader."Document Type" := PurchaseHeader."Document Type"::"Credit Memo";
        PurchaseHeader.SETRANGE("Buy-from Vendor No.","No.");
        PurchaseHeader.INSERT(TRUE);
        COMMIT;
        PAGE.RUN(PAGE::"Purchase Credit Memo",PurchaseHeader)
    end;

    procedure CreateAndShowNewPurchaseOrder()
    var
        PurchaseHeader: Record "Purchase Header";
    begin
        PurchaseHeader."Document Type" := PurchaseHeader."Document Type"::Order;
        PurchaseHeader.SETRANGE("Buy-from Vendor No.","No.");
        PurchaseHeader.INSERT(TRUE);
        COMMIT;
        PAGE.RUN(PAGE::"Purchase Order",PurchaseHeader);
    end;

    procedure VendBlockedErrorMessage(Vend2: Record Vendor; Transaction: Boolean)
    var
        "Action": Text[30];
    begin
        IF Transaction THEN
          Action := Text005
        ELSE
          Action := Text006;
        ERROR(Text007,Action,Vend2."No.",Vend2.Blocked);
    end;

    procedure VendPrivacyBlockedErrorMessage(Vend2: Record Vendor; Transaction: Boolean)
    var
        "Action": Text[30];
    begin
        IF Transaction THEN
          Action := Text005
        ELSE
          Action := Text006;

        ERROR(PrivacyBlockedActionErr,Action,Vend2."No.");
    end;

    procedure GetPrivacyBlockedGenericErrorText(Vend2: Record Vendor): Text[250]
    begin
        EXIT(STRSUBSTNO(PrivacyBlockedGenericTxt,Vend2."No."));
    end;

    procedure DisplayMap()
    var
        MapPoint: Record "Online Map Setup";
        MapMgt: Codeunit "Online Map Management";
    begin
        IF MapPoint.FINDFIRST THEN
          MapMgt.MakeSelection(DATABASE::Vendor,GETPOSITION)
        ELSE
          MESSAGE(Text011);
    end;

    procedure CalcOverDueBalance() OverDueBalance: Decimal
    var
        VendLedgEntryRemainAmtQuery: Query "Vend. Ledg. Entry Remain. Amt.";
    begin
        VendLedgEntryRemainAmtQuery.SETRANGE(Vendor_No,"No.");
        VendLedgEntryRemainAmtQuery.SETRANGE(IsOpen,TRUE);
        VendLedgEntryRemainAmtQuery.SETFILTER(Due_Date,'<%1',WORKDATE);
        VendLedgEntryRemainAmtQuery.OPEN;

        IF VendLedgEntryRemainAmtQuery.READ THEN
          OverDueBalance := -VendLedgEntryRemainAmtQuery.Sum_Remaining_Amt_LCY;
    end;

    procedure GetInvoicedPrepmtAmountLCY(): Decimal
    var
        PurchLine: Record "Purchase Line";
    begin
        PurchLine.SETCURRENTKEY("Document Type","Pay-to Vendor No.");
        PurchLine.SETRANGE("Document Type",PurchLine."Document Type"::Order);
        PurchLine.SETRANGE("Pay-to Vendor No.","No.");
        PurchLine.CALCSUMS("Prepmt. Amount Inv. (LCY)","Prepmt. VAT Amount Inv. (LCY)");
        EXIT(PurchLine."Prepmt. Amount Inv. (LCY)" + PurchLine."Prepmt. VAT Amount Inv. (LCY)");
    end;

    procedure GetTotalAmountLCY(): Decimal
    begin
        CALCFIELDS(
          "Balance (LCY)","Outstanding Orders (LCY)","Amt. Rcd. Not Invoiced (LCY)","Outstanding Invoices (LCY)");

        EXIT(
          "Balance (LCY)" + "Outstanding Orders (LCY)" +
          "Amt. Rcd. Not Invoiced (LCY)" + "Outstanding Invoices (LCY)" - GetInvoicedPrepmtAmountLCY);
    end;

    procedure HasAddress(): Boolean
    begin
        CASE TRUE OF
          Address <> '':
            EXIT(TRUE);
          "Address 2" <> '':
            EXIT(TRUE);
          City <> '':
            EXIT(TRUE);
          "Country/Region Code" <> '':
            EXIT(TRUE);
          County <> '':
            EXIT(TRUE);
          "Post Code" <> '':
            EXIT(TRUE);
          Contact <> '':
            EXIT(TRUE);
        END;

        EXIT(FALSE);
    end;

    procedure GetVendorNo(VendorText: Text[100]): Code[20]
    begin
        EXIT(GetVendorNoOpenCard(VendorText,TRUE));
    end;

    procedure GetVendorNoOpenCard(VendorText: Text[100]; ShowVendorCard: Boolean): Code[20]
    var
        Vendor: Record Vendor;
        VendorNo: Code[20];
        NoFiltersApplied: Boolean;
        VendorWithoutQuote: Text;
        VendorFilterFromStart: Text;
        VendorFilterContains: Text;
    begin
        IF VendorText = '' THEN
          EXIT('');

        IF STRLEN(VendorText) <= MAXSTRLEN(Vendor."No.") THEN
          IF Vendor.GET(VendorText) THEN
            EXIT(Vendor."No.");

        VendorWithoutQuote := CONVERTSTR(VendorText,'''','?');

        Vendor.SETFILTER(Name,'''@' + VendorWithoutQuote + '''');
        IF Vendor.FINDFIRST THEN
          EXIT(Vendor."No.");
        Vendor.SETRANGE(Name);

        VendorFilterFromStart := '''@' + VendorWithoutQuote + '*''';

        Vendor.FILTERGROUP := -1;
        Vendor.SETFILTER("No.",VendorFilterFromStart);
        Vendor.SETFILTER(Name,VendorFilterFromStart);
        IF Vendor.FINDFIRST THEN
          EXIT(Vendor."No.");

        VendorFilterContains := '''@*' + VendorWithoutQuote + '*''';

        Vendor.SETFILTER("No.",VendorFilterContains);
        Vendor.SETFILTER(Name,VendorFilterContains);
        Vendor.SETFILTER(City,VendorFilterContains);
        Vendor.SETFILTER(Contact,VendorFilterContains);
        Vendor.SETFILTER("Phone No.",VendorFilterContains);
        Vendor.SETFILTER("Post Code",VendorFilterContains);

        IF Vendor.COUNT = 0 THEN
          MarkVendorsWithSimilarName(Vendor,VendorText);

        IF Vendor.COUNT = 1 THEN BEGIN
          Vendor.FINDFIRST;
          EXIT(Vendor."No.");
        END;

        IF NOT GUIALLOWED THEN
          ERROR(SelectVendorErr);

        IF Vendor.COUNT = 0 THEN BEGIN
          IF Vendor.WRITEPERMISSION THEN
            CASE STRMENU(STRSUBSTNO('%1,%2',STRSUBSTNO(CreateNewVendTxt,VendorText),SelectVendTxt),1,VendNotRegisteredTxt) OF
              0:
                ERROR(SelectVendorErr);
              1:
                EXIT(CreateNewVendor(COPYSTR(VendorText,1,MAXSTRLEN(Vendor.Name)),ShowVendorCard));
            END;
          Vendor.RESET;
          NoFiltersApplied := TRUE;
        END;

        IF ShowVendorCard THEN
          VendorNo := PickVendor(Vendor,NoFiltersApplied)
        ELSE
          EXIT('');

        IF VendorNo <> '' THEN
          EXIT(VendorNo);

        ERROR(SelectVendorErr);
    end;

    local procedure MarkVendorsWithSimilarName(var Vendor: Record Vendor; VendorText: Text)
    var
        TypeHelper: Codeunit "Type Helper";
        VendorCount: Integer;
        VendorTextLenght: Integer;
        Treshold: Integer;
    begin
        IF VendorText = '' THEN
          EXIT;
        IF STRLEN(VendorText) > MAXSTRLEN(Vendor.Name) THEN
          EXIT;
        VendorTextLenght := STRLEN(VendorText);
        Treshold := VendorTextLenght DIV 5;
        IF Treshold = 0 THEN
          EXIT;
        Vendor.RESET;
        Vendor.ASCENDING(FALSE); // most likely to search for newest Vendors
        IF Vendor.FINDSET THEN
          REPEAT
            VendorCount += 1;
            IF ABS(VendorTextLenght - STRLEN(Vendor.Name)) <= Treshold THEN
              IF TypeHelper.TextDistance(UPPERCASE(VendorText),UPPERCASE(Vendor.Name)) <= Treshold THEN
                Vendor.MARK(TRUE);
          UNTIL Vendor.MARK OR (Vendor.NEXT = 0) OR (VendorCount > 1000);
        Vendor.MARKEDONLY(TRUE);
    end;

    local procedure CreateNewVendor(VendorName: Text[100]; ShowVendorCard: Boolean): Code[20]
    var
        Vendor: Record Vendor;
        MiniVendorTemplate: Codeunit "Vendor Templ. Mgt.";
        VendorCard: Page "Vendor Card";
    begin
        IF NOT MiniVendorTemplate.InsertVendorFromTemplate(Vendor) THEN
          ERROR(SelectVendorErr);

        Vendor.Name := VendorName;
        Vendor.MODIFY(TRUE);
        COMMIT;
        IF NOT ShowVendorCard THEN
          EXIT(Vendor."No.");
        Vendor.SETRANGE("No.",Vendor."No.");
        VendorCard.SETTABLEVIEW(Vendor);
        IF NOT (VendorCard.RUNMODAL = ACTION::OK) THEN
          ERROR(SelectVendorErr);

        EXIT(Vendor."No.");
    end;

    local procedure PickVendor(var Vendor: Record Vendor; NoFiltersApplied: Boolean): Code[20]
    var
        VendorList: Page "Vendor List";
    begin
        IF NOT NoFiltersApplied THEN
          MarkVendorsByFilters(Vendor);

        VendorList.SETTABLEVIEW(Vendor);
        VendorList.SETRECORD(Vendor);
        VendorList.LOOKUPMODE := TRUE;
        IF VendorList.RUNMODAL = ACTION::LookupOK THEN
          VendorList.GETRECORD(Vendor)
        ELSE
          CLEAR(Vendor);

        EXIT(Vendor."No.");
    end;

    local procedure MarkVendorsByFilters(var Vendor: Record Vendor)
    begin
        IF Vendor.FINDSET THEN
          REPEAT
            Vendor.MARK(TRUE);
          UNTIL Vendor.NEXT = 0;
        IF Vendor.FINDFIRST THEN;
        Vendor.MARKEDONLY := TRUE;
    end;

    procedure OpenVendorLedgerEntries(FilterOnDueEntries: Boolean)
    var
        DetailedVendorLedgEntry: Record "Detailed Vendor Ledg. Entry";
        VendorLedgerEntry: Record "Vendor Ledger Entry";
    begin
        DetailedVendorLedgEntry.SETRANGE("Vendor No.","No.");
        COPYFILTER("Global Dimension 1 Filter",DetailedVendorLedgEntry."Initial Entry Global Dim. 1");
        COPYFILTER("Global Dimension 2 Filter",DetailedVendorLedgEntry."Initial Entry Global Dim. 2");
        IF FilterOnDueEntries AND (GETFILTER("Date Filter") <> '') THEN BEGIN
          COPYFILTER("Date Filter",DetailedVendorLedgEntry."Initial Entry Due Date");
          DetailedVendorLedgEntry.SETFILTER("Posting Date",'<=%1',GETRANGEMAX("Date Filter"));
        END;
        COPYFILTER("Currency Filter",DetailedVendorLedgEntry."Currency Code");
        VendorLedgerEntry.DrillDownOnEntries(DetailedVendorLedgEntry);
    end;

    local procedure IsContactUpdateNeeded(): Boolean
    var
        VendContUpdate: Codeunit "VendCont-Update";
        UpdateNeeded: Boolean;
    begin
        UpdateNeeded :=
          (Name <> xRec.Name) OR
          ("Search Name" <> xRec."Search Name") OR
          ("Name 2" <> xRec."Name 2") OR
          (Address <> xRec.Address) OR
          ("Address 2" <> xRec."Address 2") OR
          (City <> xRec.City) OR
          ("Phone No." <> xRec."Phone No.") OR
          ("Telex No." <> xRec."Telex No.") OR
          ("Territory Code" <> xRec."Territory Code") OR
          ("Currency Code" <> xRec."Currency Code") OR
          ("Language Code" <> xRec."Language Code") OR
          ("Purchaser Code" <> xRec."Purchaser Code") OR
          ("Country/Region Code" <> xRec."Country/Region Code") OR
          ("Fax No." <> xRec."Fax No.") OR
          ("Telex Answer Back" <> xRec."Telex Answer Back") OR
          ("VAT Registration No." <> xRec."VAT Registration No.") OR
          ("Post Code" <> xRec."Post Code") OR
          (County <> xRec.County) OR
          ("E-Mail" <> xRec."E-Mail") OR
          ("Home Page" <> xRec."Home Page");

        IF NOT UpdateNeeded AND NOT ISTEMPORARY THEN
          UpdateNeeded := VendContUpdate.ContactNameIsBlank("No.");

        OnBeforeIsContactUpdateNeeded(Rec,xRec,UpdateNeeded);
        EXIT(UpdateNeeded);
    end;

    procedure SetInsertFromTemplate(FromTemplate: Boolean)
    begin
        InsertFromTemplate := FromTemplate;
    end;

    procedure SetAddress(VendorAddress: Text[100]; VendorAddress2: Text[50]; VendorPostCode: Code[20]; VendorCity: Text[30]; VendorCounty: Text[30]; VendorCountryCode: Code[10]; VendorContact: Text[100])
    begin
        Address := VendorAddress;
        "Address 2" := VendorAddress2;
        "Post Code" := VendorPostCode;
        City := VendorCity;
        County := VendorCounty;
        "Country/Region Code" := VendorCountryCode;
        // BC29: Standard function only accepts the Vendor table
        // UpdateContFromVend.OnModify(Rec);
        Contact := VendorContact;
    end;

    local procedure SetDefaultPurchaser()
    var
        UserSetup: Record "User Setup";
    begin
        IF NOT UserSetup.GET(USERID) THEN
          EXIT;

        IF UserSetup."Salespers./Purch. Code" <> '' THEN
          VALIDATE("Purchaser Code",UserSetup."Salespers./Purch. Code");
    end;

    local procedure SetLastModifiedDateTime()
    begin
        "Last Modified Date Time" := CURRENTDATETIME;
        "Last Date Modified" := TODAY;
    end;

    local procedure VATRegistrationValidation()
    var
        VATRegistrationLog: Record "VAT Registration Log";
        VATRegistrationNoFormat: Record "VAT Registration No. Format";
        VATRegNoSrvConfig: Record "VAT Reg. No. Srv Config";
        VATRegistrationLogMgt: Codeunit "VAT Registration Log Mgt.";
        ResultRecordRef: RecordRef;
        ApplicableCountryCode: Code[10];
    begin
        IF NOT VATRegistrationNoFormat.Test("VAT Registration No.","Country/Region Code","No.",DATABASE::Vendor) THEN
          EXIT;
        // BC29: Standard function only accepts the Vendor table
        // VATRegistrationLogMgt.LogVendor(Rec);

        IF ("Country/Region Code" = '') AND (VATRegistrationNoFormat."Country/Region Code" = '') THEN
          EXIT;
        ApplicableCountryCode := "Country/Region Code";
        IF ApplicableCountryCode = '' THEN
          ApplicableCountryCode := VATRegistrationNoFormat."Country/Region Code";
        IF VATRegNoSrvConfig.VATRegNoSrvIsEnabled THEN BEGIN
          VATRegistrationLogMgt.ValidateVATRegNoWithVIES(ResultRecordRef,Rec,"No.",
            VATRegistrationLog."Account Type"::Vendor,ApplicableCountryCode);
          ResultRecordRef.SETTABLE(Rec);
        END;
    end;

    procedure UpdateCurrencyId()
    var
        Currency: Record Currency;
    begin
        IF "Currency Code" = '' THEN BEGIN
          CLEAR("Currency Id");
          EXIT;
        END;

        IF NOT Currency.GET("Currency Code") THEN
          EXIT;

        "Currency Id" := Currency.SystemId;
    end;

    procedure UpdatePaymentTermsId()
    var
        PaymentTerms: Record "Payment Terms";
    begin
        IF "Payment Terms Code" = '' THEN BEGIN
          CLEAR("Payment Terms Id");
          EXIT;
        END;

        IF NOT PaymentTerms.GET("Payment Terms Code") THEN
          EXIT;

        "Payment Terms Id" := PaymentTerms.SystemId;
    end;

    procedure UpdatePaymentMethodId()
    var
        PaymentMethod: Record "Payment Method";
    begin
        IF "Payment Method Code" = '' THEN BEGIN
          CLEAR("Payment Method Id");
          EXIT;
        END;

        IF NOT PaymentMethod.GET("Payment Method Code") THEN
          EXIT;

        "Payment Method Id" := PaymentMethod.SystemId;
    end;

    local procedure UpdateCurrencyCode()
    var
        Currency: Record Currency;
    begin
        IF NOT ISNULLGUID("Currency Id") THEN BEGIN
          Currency.SETRANGE(SystemId,"Currency Id");
          Currency.FINDFIRST;
        END;

        VALIDATE("Currency Code",Currency.Code);
    end;

    local procedure UpdatePaymentTermsCode()
    var
        PaymentTerms: Record "Payment Terms";
    begin
        IF NOT ISNULLGUID("Payment Terms Id") THEN BEGIN
          PaymentTerms.SETRANGE(SystemId,"Payment Terms Id");
          PaymentTerms.FINDFIRST;
        END;

        VALIDATE("Payment Terms Code",PaymentTerms.Code);
    end;

    local procedure UpdatePaymentMethodCode()
    var
        PaymentMethod: Record "Payment Method";
    begin
        IF NOT ISNULLGUID("Payment Method Id") THEN BEGIN
          PaymentMethod.SETRANGE(SystemId,"Payment Method Id");
          PaymentMethod.FINDFIRST;
        END;

        VALIDATE("Payment Method Code",PaymentMethod.Code);
    end;

    procedure UpdateReferencedIds()
    var
        GraphMgtGeneralTools: Codeunit "Graph Mgt - General Tools";
    begin
        IF ISTEMPORARY THEN
          EXIT;

        IF NOT GraphMgtGeneralTools.IsApiEnabled THEN
          EXIT;

        UpdateCurrencyId;
        UpdatePaymentTermsId;
        UpdatePaymentMethodId;
    end;

    procedure GetReferencedIds(var TempField: Record "Field" temporary)
    var
        DataTypeManagement: Codeunit "Data Type Management";
    begin
        DataTypeManagement.InsertFieldToBuffer(TempField,DATABASE::Vendor,FIELDNO("Currency Id"));
        DataTypeManagement.InsertFieldToBuffer(TempField,DATABASE::Vendor,FIELDNO("Payment Terms Id"));
        DataTypeManagement.InsertFieldToBuffer(TempField,DATABASE::Vendor,FIELDNO("Payment Method Id"));
    end;

    local procedure ValidatePurchaserCode()
    begin
        IF "Purchaser Code" <> '' THEN
          IF SalespersonPurchaser.GET("Purchaser Code") THEN
            IF SalespersonPurchaser.VerifySalesPersonPurchaserPrivacyBlocked(SalespersonPurchaser) THEN
              ERROR(SalespersonPurchaser.GetPrivacyBlockedGenericText(SalespersonPurchaser,FALSE))
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeIsContactUpdateNeeded(Vendor: Record "Vendor Registration"; xVendor: Record "Vendor Registration"; var UpdateNeeded: Boolean)
    begin
    end;

    trigger OnInsert()
    begin
        IF "No." = '' THEN BEGIN
          PurchSetup.GET;
          PurchSetup.TESTFIELD("Vendor Nos.");
          if "No." = '' then begin
              "No. Series" := PurchSetup."Vendor Nos.";
              if NoSeriesMgt.AreRelated(PurchSetup."Vendor Nos.", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(PurchSetup."Vendor Nos.");
        END;

        IF "Invoice Disc. Code" = '' THEN
          "Invoice Disc. Code" := "No.";

        // BC29: Standard function only accepts the Vendor table
        // IF NOT (InsertFromContact OR (InsertFromTemplate AND (Contact <> ''))) THEN
          // UpdateContFromVend.OnInsert(Rec);

        IF "Purchaser Code" = '' THEN
          SetDefaultPurchaser;

        DimMgt.UpdateDefaultDim(
          DATABASE::Vendor,"No.",
          "Global Dimension 1 Code","Global Dimension 2 Code");

        UpdateReferencedIds;
        SetLastModifiedDateTime;
    end;

    trigger OnModify()
    begin
        UpdateReferencedIds;
        SetLastModifiedDateTime;

        IF IsContactUpdateNeeded THEN BEGIN
          MODIFY;
          // BC29: Standard function only accepts the Vendor table
          // UpdateContFromVend.OnModify(Rec);
          IF NOT FIND THEN BEGIN
            RESET;
            IF FIND THEN;
          END;
        END;
    end;

    trigger OnDelete()
    var
        ItemVendor: Record "Item Vendor";
        PurchPrice: Record "Purchase Price";
        PurchLineDiscount: Record "Purchase Line Discount";
        PurchPrepmtPct: Record "Purchase Prepayment %";
        // BC29: Table 'Social Listening Search Topic' is missing
        // SocialListeningSearchTopic: Record "Social Listening Search Topic";
        CustomReportSelection: Record "Custom Report Selection";
        PurchOrderLine: Record "Purchase Line";
        VATRegistrationLogMgt: Codeunit "VAT Registration Log Mgt.";
    begin
        // BC29: Standard function only accepts the Vendor table
        // ApprovalsMgmt.OnCancelVendorApprovalRequest(Rec);

        // BC29: Standard function only accepts the Vendor table
        // MoveEntries.MoveVendorEntries(Rec);

        CommentLine.SETRANGE("Table Name",CommentLine."Table Name"::Vendor);
        CommentLine.SETRANGE("No.","No.");
        CommentLine.DELETEALL;

        VendBankAcc.SETRANGE("Vendor No.","No.");
        VendBankAcc.DELETEALL;

        OrderAddr.SETRANGE("Vendor No.","No.");
        OrderAddr.DELETEALL;

        ItemCrossReference.SETCURRENTKEY("Reference Type","Reference Type No.");
        ItemCrossReference.SETRANGE("Reference Type",ItemCrossReference."Reference Type"::Vendor);
        ItemCrossReference.SETRANGE("Reference Type No.","No.");
        ItemCrossReference.DELETEALL;

        PurchOrderLine.SETCURRENTKEY("Document Type","Pay-to Vendor No.");
        PurchOrderLine.SETRANGE("Pay-to Vendor No.","No.");
        IF PurchOrderLine.FINDFIRST THEN
          ERROR(
            Text000,
            TABLECAPTION,"No.",
            PurchOrderLine."Document Type");

        PurchOrderLine.SETRANGE("Pay-to Vendor No.");
        PurchOrderLine.SETRANGE("Buy-from Vendor No.","No.");
        IF NOT PurchOrderLine.ISEMPTY THEN
          ERROR(
            Text000,
            TABLECAPTION,"No.");

        // BC29: Standard function only accepts the Vendor table
        // UpdateContFromVend.OnDelete(Rec);

        DimMgt.DeleteDefaultDim(DATABASE::Vendor,"No.");

        ServiceItem.SETRANGE("Vendor No.","No.");
        ServiceItem.MODIFYALL("Vendor No.",'');

        ItemVendor.SETRANGE("Vendor No.","No.");
        ItemVendor.DELETEALL(TRUE);

        // BC29: Social Listening was removed
        // IF NOT SocialListeningSearchTopic.ISEMPTY THEN BEGIN
          // SocialListeningSearchTopic.FindSearchTopic(SocialListeningSearchTopic."Source Type"::Vendor,"No.");
          // SocialListeningSearchTopic.DELETEALL;
        // END;

        PurchPrice.SETCURRENTKEY("Vendor No.");
        PurchPrice.SETRANGE("Vendor No.","No.");
        PurchPrice.DELETEALL(TRUE);

        PurchLineDiscount.SETCURRENTKEY("Vendor No.");
        PurchLineDiscount.SETRANGE("Vendor No.","No.");
        PurchLineDiscount.DELETEALL(TRUE);

        CustomReportSelection.SETRANGE("Source Type",DATABASE::Vendor);
        CustomReportSelection.SETRANGE("Source No.","No.");
        CustomReportSelection.DELETEALL;

        PurchPrepmtPct.SETCURRENTKEY("Vendor No.");
        PurchPrepmtPct.SETRANGE("Vendor No.","No.");
        PurchPrepmtPct.DELETEALL(TRUE);

        // BC29: Standard function only accepts the Vendor table
        // VATRegistrationLogMgt.DeleteVendorLog(Rec);

        // BC29: Intrastat moved to the Intrastat extension. IntrastatSetup.CheckDeleteIntrastatContact(IntrastatSetup."Intrastat Contact Type"::Vendor,"No.");

        CalendarManagement.DeleteCustomizedBaseCalendarData(CustomizedCalendarChange."Source Type"::Vendor,"No.");
    end;

    trigger OnRename()
    begin
        ApprovalsMgmt.OnRenameRecordInApprovalRequest(xRec.RECORDID,RECORDID);
        DimMgt.RenameDefaultDim(DATABASE::Vendor,xRec."No.","No.");
        SetLastModifiedDateTime;
        IF xRec."Invoice Disc. Code" = xRec."No." THEN
          "Invoice Disc. Code" := "No.";

        CalendarManagement.RenameCustomizedBaseCalendarData(CustomizedCalendarChange."Source Type"::Vendor,"No.",xRec."No.");
    end;
}

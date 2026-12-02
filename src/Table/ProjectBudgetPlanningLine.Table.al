table 65037 "Project Budget Planning Line"
{
    Caption = 'Project Budget Planning Line';
    LookupPageId = "Job Planning Lines";
    DrillDownPageId = "Job Planning Lines";

    fields
    {
        field(1; "Line No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'Line No.';
            Editable = false;
        }
        field(2; "Job No."; Code[20])
        {
            TableRelation = Job;
            Caption = 'Job No.';
            NotBlank = true;
        }
        field(3; "Planning Date"; Date)
        {
            Caption = 'Planning Date';

            trigger OnValidate()
            begin
                /*ValidateModification(xRec."Planning Date" <> "Planning Date");

                VALIDATE("Document Date","Planning Date");
                IF ("Currency Date" = 0D) OR ("Currency Date" = xRec."Planning Date") THEN
                  VALIDATE("Currency Date","Planning Date");
                IF (Type <> Type::Text) AND ("No." <> '') THEN
                  UpdateAllAmounts;
                IF "Planning Date" <> 0D THEN
                  CheckItemAvailable(FIELDNO("Planning Date"));
                IF CurrFieldNo = FIELDNO("Planned Delivery Date") THEN
                  UpdateReservation(CurrFieldNo)
                ELSE
                  UpdateReservation(FIELDNO("Planning Date"));
                "Planned Delivery Date" := "Planning Date";
                */
            end;
        }
        field(4; "Document No."; Code[20])
        {
            Caption = 'Document No.';

            trigger OnValidate()
            begin
                //ValidateModification(xRec."Document No." <> "Document No.");
            end;
        }
        field(5; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = 'Resource,Item,G/L Account,Text';
            OptionMembers = Resource,Item,"G/L Account",Text;

            trigger OnValidate()
            begin
                /*ValidateModification(xRec.Type <> Type);

                UpdateReservation(FIELDNO(Type));

                VALIDATE("No.",'');
                IF Type = Type::Item THEN BEGIN
                  GetLocation("Location Code");
                  Location.TESTFIELD("Directed Put-away and Pick",FALSE);
                END;
                */
            end;
        }
        field(7; "No."; Code[20])
        {
            TableRelation = if (Type = const(Resource)) Resource else if (Type = const(Item)) Item where(Blocked = const(false)) else if (Type = const("G/L Account")) "G/L Account" else if (Type = const(Text)) "Standard Text";
            Caption = 'No.';

            trigger OnValidate()
            begin
                /*ValidateModification(xRec."No." <> "No.");

                CheckUsageLinkRelations;

                UpdateReservation(FIELDNO("No."));

                UpdateDescription;

                IF ("No." = '') OR ("No." <> xRec."No.") THEN BEGIN
                  "Unit of Measure Code" := '';
                  "Qty. per Unit of Measure" := 1;
                  "Variant Code" := '';
                  "Work Type Code" := '';
                  "Gen. Bus. Posting Group" := '';
                  "Gen. Prod. Posting Group" := '';
                  DeleteAmounts;
                  "Cost Factor" := 0;
                  IF "No." = '' THEN
                    EXIT;
                END;

                GetJob;
                "Customer Price Group" := Job."Customer Price Group";

                CASE Type OF
                  Type::Resource:
                    BEGIN
                      Res.GET("No.");
                      Res.CheckResourcePrivacyBlocked(FALSE);
                      Res.TESTFIELD(Blocked,FALSE);
                      Res.TESTFIELD("Gen. Prod. Posting Group");
                      IF Description = '' THEN
                        Description := Res.Name;
                      IF "Description 2" = '' THEN
                        "Description 2" := Res."Name 2";
                      "Gen. Prod. Posting Group" := Res."Gen. Prod. Posting Group";
                      "Resource Group No." := Res."Resource Group No.";
                      VALIDATE("Unit of Measure Code",Res."Base Unit of Measure");
                    END;
                  Type::Item:
                    BEGIN
                      GetItem;
                      Item.TESTFIELD(Blocked,FALSE);
                      Item.TESTFIELD("Gen. Prod. Posting Group");
                      Description := Item.Description;
                      "Description 2" := Item."Description 2";
                      IF Job."Language Code" <> '' THEN
                        GetItemTranslation;
                      "Gen. Prod. Posting Group" := Item."Gen. Prod. Posting Group";
                      VALIDATE("Unit of Measure Code",Item."Base Unit of Measure");
                      IF "Usage Link" THEN
                        IF Item.Reserve = Item.Reserve::Optional THEN
                          Reserve := Job.Reserve
                        ELSE
                          Reserve := Item.Reserve;
                    END;
                  Type::"G/L Account":
                    BEGIN
                      GLAcc.GET("No.");
                      GLAcc.CheckGLAcc;
                      GLAcc.TESTFIELD("Direct Posting",TRUE);
                      GLAcc.TESTFIELD("Gen. Prod. Posting Group");
                      Description := GLAcc.Name;
                      "Gen. Bus. Posting Group" := GLAcc."Gen. Bus. Posting Group";
                      "Gen. Prod. Posting Group" := GLAcc."Gen. Prod. Posting Group";
                      "Unit of Measure Code" := '';
                      "Direct Unit Cost (LCY)" := 0;
                      "Unit Cost (LCY)" := 0;
                      "Unit Price" := 0;
                    END;
                  Type::Text:
                    BEGIN
                      StandardText.GET("No.");
                      Description := StandardText.Description;
                    END;
                END;

                IF Type <> Type::Text THEN
                  VALIDATE(Quantity);
                  */
            end;
        }
        field(8; Description; Text[100])
        {
            Caption = 'Description';

            trigger OnValidate()
            begin
                //ValidateModification(xRec.Description <> Description);
            end;
        }
        field(9; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            var
                Delta: Decimal;
            begin
                /*IF "Usage Link" THEN
                  IF NOT BypassQtyValidation THEN BEGIN
                    IF ("Qty. Posted" > 0) AND (Quantity < "Qty. Posted") THEN
                      ERROR(QtyLessErr,FIELDCAPTION(Quantity),FIELDCAPTION("Qty. Posted"));
                    IF ("Qty. Posted" < 0) AND (Quantity > "Qty. Posted") THEN
                      ERROR(QtyGreaterErr,FIELDCAPTION(Quantity),FIELDCAPTION("Qty. Posted"));
                  END;

                CALCFIELDS("Qty. Transferred to Invoice");
                IF ("Qty. Transferred to Invoice" > 0) AND (Quantity < "Qty. Transferred to Invoice") THEN
                  ERROR(QtyLessErr,FIELDCAPTION(Quantity),FIELDCAPTION("Qty. Transferred to Invoice"));
                IF ("Qty. Transferred to Invoice" < 0) AND (Quantity > "Qty. Transferred to Invoice") THEN
                  ERROR(QtyGreaterErr,FIELDCAPTION(Quantity),FIELDCAPTION("Qty. Transferred to Invoice"));

                CASE Type OF
                  Type::Item:
                    IF NOT Item.GET("No.") THEN
                      ERROR(MissingItemResourceGLErr,Type,Item.FIELDCAPTION("No."));
                  Type::Resource:
                    IF NOT Res.GET("No.") THEN
                      ERROR(MissingItemResourceGLErr,Type,Res.FIELDCAPTION("No."));
                  Type::"G/L Account":
                    IF NOT GLAcc.GET("No.") THEN
                      ERROR(MissingItemResourceGLErr,Type,GLAcc.FIELDCAPTION("No."));
                END;

                "Quantity (Base)" := CalcBaseQty(Quantity);

                IF "Usage Link" AND (xRec."No." = "No.") THEN BEGIN
                  Delta := Quantity - xRec.Quantity;
                  VALIDATE("Remaining Qty.","Remaining Qty." + Delta);
                  VALIDATE("Qty. to Transfer to Journal","Qty. to Transfer to Journal" + Delta);
                END;

                UpdateQtyToTransfer;
                UpdateQtyToInvoice;

                CheckItemAvailable(FIELDNO(Quantity));
                UpdateReservation(FIELDNO(Quantity));

                UpdateAllAmounts;
                BypassQtyValidation := FALSE;
                */
                JobPlanningLines.RESET;
                JobPlanningLines.SETRANGE("Job No.","Job No.");
                JobPlanningLines.SETRANGE("Job Task No.","Job Task No.");
                IF JobPlanningLines.FIND('-') THEN BEGIN
                Quantity:=JobPlanningLines.Quantity;
                END;
            end;
        }
        field(11; "Direct Unit Cost (LCY)"; Decimal)
        {
            Caption = 'Direct Unit Cost (LCY)';
            AutoFormatType = 2;
        }
        field(12; "Unit Cost (LCY)"; Decimal)
        {
            Caption = 'Unit Cost (LCY)';
            Editable = false;
            AutoFormatType = 2;

            trigger OnValidate()
            begin
                /*ValidateModification(xRec."Unit Cost (LCY)" <> "Unit Cost (LCY)");

                IF (Type = Type::Item) AND
                   Item.GET("No.") AND
                   (Item."Costing Method" = Item."Costing Method"::Standard)
                THEN
                  UpdateAllAmounts
                ELSE BEGIN
                  InitRoundingPrecisions;
                  "Unit Cost" := ROUND(
                      CurrExchRate.ExchangeAmtLCYToFCY(
                        "Currency Date","Currency Code",
                        "Unit Cost (LCY)","Currency Factor"),
                      UnitAmountRoundingPrecisionFCY);
                  UpdateAllAmounts;
                END;
                */
                "Unit Cost":="Unit Cost (LCY)";
                "Total Cost":=Quantity*"Unit Cost (LCY)";
                "Total Cost (LCY)":=Quantity*"Unit Cost (LCY)";
            end;
        }
        field(13; "Total Cost (LCY)"; Decimal)
        {
            Caption = 'Total Cost (LCY)';
            Editable = false;
            AutoFormatType = 1;
        }
        field(14; "Unit Price (LCY)"; Decimal)
        {
            Caption = 'Unit Price (LCY)';
            Editable = false;
            AutoFormatType = 2;

            trigger OnValidate()
            begin
                /*ValidateModification(xRec."Unit Price (LCY)" <> "Unit Price (LCY)");

                InitRoundingPrecisions;
                "Unit Price" := ROUND(
                    CurrExchRate.ExchangeAmtLCYToFCY(
                      "Currency Date","Currency Code",
                      "Unit Price (LCY)","Currency Factor"),
                    UnitAmountRoundingPrecisionFCY);
                UpdateAllAmounts;
                */
            end;
        }
        field(15; "Total Price (LCY)"; Decimal)
        {
            Caption = 'Total Price (LCY)';
            Editable = false;
            AutoFormatType = 1;
        }
        field(16; "Resource Group No."; Code[20])
        {
            TableRelation = "Resource Group";
            Caption = 'Resource Group No.';
            Editable = false;
        }
        field(17; "Unit of Measure Code"; Code[10])
        {
            TableRelation = if (Type = const(Item)) "Item Unit of Measure".Code where("Item No." = field("No.")) else if (Type = const(Resource)) "Resource Unit of Measure".Code where("Resource No." = field("No.")) else "Unit of Measure";
            Caption = 'Unit of Measure Code';

            trigger OnValidate()
            var
                Resource: Record Resource;
            begin
                /*ValidateModification(xRec."Unit of Measure Code" <> "Unit of Measure Code");

                GetGLSetup;
                CASE Type OF
                  Type::Item:
                    BEGIN
                      Item.GET("No.");
                      "Qty. per Unit of Measure" :=
                        UOMMgt.GetQtyPerUnitOfMeasure(Item,"Unit of Measure Code");
                    END;
                  Type::Resource:
                    BEGIN
                      IF CurrFieldNo <> FIELDNO("Work Type Code") THEN
                        IF "Work Type Code" <> '' THEN BEGIN
                          WorkType.GET("Work Type Code");
                          IF WorkType."Unit of Measure Code" <> '' THEN
                            TESTFIELD("Unit of Measure Code",WorkType."Unit of Measure Code");
                        END ELSE
                          TESTFIELD("Work Type Code",'');
                      IF "Unit of Measure Code" = '' THEN BEGIN
                        Resource.GET("No.");
                        "Unit of Measure Code" := Resource."Base Unit of Measure";
                      END;
                      ResourceUnitOfMeasure.GET("No.","Unit of Measure Code");
                      "Qty. per Unit of Measure" := ResourceUnitOfMeasure."Qty. per Unit of Measure";
                      "Quantity (Base)" := Quantity * "Qty. per Unit of Measure";
                    END;
                  Type::"G/L Account":
                    "Qty. per Unit of Measure" := 1;
                END;
                CheckItemAvailable(FIELDNO("Unit of Measure Code"));
                UpdateReservation(FIELDNO("Unit of Measure Code"));
                VALIDATE(Quantity);
                */
            end;
        }
        field(20; "Location Code"; Code[10])
        {
            TableRelation = Location where("Use As In-Transit" = const(false));
            Caption = 'Location Code';

            trigger OnValidate()
            begin
                /*ValidateModification(xRec."Location Code" <> "Location Code");

                "Bin Code" := '';
                IF Type = Type::Item THEN BEGIN
                  GetLocation("Location Code");
                  Location.TESTFIELD("Directed Put-away and Pick",FALSE);
                  CheckItemAvailable(FIELDNO("Location Code"));
                  UpdateReservation(FIELDNO("Location Code"));
                  VALIDATE(Quantity);
                END;
                */
            end;
        }
        field(29; "Last Date Modified"; Date)
        {
            Caption = 'Last Date Modified';
            Editable = false;
        }
        field(30; "User ID"; Code[50])
        {
            TableRelation = User."User Name";
            TestTableRelation = false;
            DataClassification = EndUserIdentifiableInformation;
            Caption = 'User ID';
            Editable = false;

            trigger OnLookup()
            var
                UserMgt: Codeunit "User Management";
            begin
                BC14Compatibility.LookupUserID("User ID");
            end;
        }
        field(32; "Work Type Code"; Code[10])
        {
            TableRelation = "Work Type";
            Caption = 'Work Type Code';

            trigger OnValidate()
            begin
                /*ValidateModification(xRec."Work Type Code" <> "Work Type Code");
                TESTFIELD(Type,Type::Resource);

                VALIDATE("Line Discount %",0);
                IF ("Work Type Code" = '') AND (xRec."Work Type Code" <> '') THEN BEGIN
                  Res.GET("No.");
                  "Unit of Measure Code" := Res."Base Unit of Measure";
                  VALIDATE("Unit of Measure Code");
                END;
                IF WorkType.GET("Work Type Code") THEN
                  IF WorkType."Unit of Measure Code" <> '' THEN BEGIN
                    "Unit of Measure Code" := WorkType."Unit of Measure Code";
                    IF ResourceUnitOfMeasure.GET("No.","Unit of Measure Code") THEN
                      "Qty. per Unit of Measure" := ResourceUnitOfMeasure."Qty. per Unit of Measure";
                  END ELSE BEGIN
                    Res.GET("No.");
                    "Unit of Measure Code" := Res."Base Unit of Measure";
                    VALIDATE("Unit of Measure Code");
                  END;
                VALIDATE(Quantity);
                */
            end;
        }
        field(33; "Customer Price Group"; Code[10])
        {
            TableRelation = "Customer Price Group";
            Caption = 'Customer Price Group';

            trigger OnValidate()
            begin
                /*IF (Type = Type::Item) AND ("No." <> '') THEN
                  UpdateAllAmounts;*/
            end;
        }
        field(79; "Country/Region Code"; Code[10])
        {
            TableRelation = "Country/Region";
            Caption = 'Country/Region Code';
            Editable = false;
        }
        field(80; "Gen. Bus. Posting Group"; Code[20])
        {
            TableRelation = "Gen. Business Posting Group";
            Caption = 'Gen. Bus. Posting Group';
            Editable = false;
        }
        field(81; "Gen. Prod. Posting Group"; Code[20])
        {
            TableRelation = "Gen. Product Posting Group";
            Caption = 'Gen. Prod. Posting Group';
            Editable = false;
        }
        field(83; "Document Date"; Date)
        {
            Caption = 'Document Date';
        }
        field(1000; "Job Task No."; Code[20])
        {
            TableRelation = "Job Task"."Job Task No." where("Job No." = field("Job No."), "Job Task Type" = const(Posting));
            Caption = 'Job Task No.';
            NotBlank = true;

            trigger OnValidate()
            begin

                 JobPlanningLines.RESET;
                 JobPlanningLines.SETRANGE("Job No.","Job No.");
                JobPlanningLines.SETRANGE("Job Task No.","Job Task No.");
                 IF JobPlanningLines.FIND('-') THEN BEGIN
                     //JobTask.CALCFIELDS("Schedule (Total Cost)");
                    "Total Cost":=JobPlanningLines."Total Cost";
                    "Total Cost (LCY)":=JobPlanningLines."Total Cost (LCY)";
                     Type:=JobPlanningLines.Type;
                     "No.":=JobPlanningLines."No.";
                     "Document No.":=JobPlanningLines."Document No.";
                     "Planning Date":=JobPlanningLines."Planning Date";
                     Description:=JobPlanningLines.Description;
                END;
            end;
        }
        field(1001; "Line Amount (LCY)"; Decimal)
        {
            Caption = 'Line Amount (LCY)';
            Editable = false;
            AutoFormatType = 1;
        }
        field(1002; "Unit Cost"; Decimal)
        {
            Caption = 'Unit Cost';
            AutoFormatType = 2;
            AutoFormatExpression = "Currency Code";

            trigger OnValidate()
            begin
                //ValidateModification(xRec."Unit Cost" <> "Unit Cost");

                //UpdateAllAmounts;
            end;
        }
        field(1003; "Total Cost"; Decimal)
        {
            Caption = 'Total Cost';
            Editable = false;
            AutoFormatType = 1;
            AutoFormatExpression = "Currency Code";
        }
        field(1004; "Unit Price"; Decimal)
        {
            Caption = 'Unit Price';
            AutoFormatType = 2;
            AutoFormatExpression = "Currency Code";

            trigger OnValidate()
            begin
                ValidateModification(xRec."Unit Price" <> "Unit Price");

                UpdateAllAmounts;
            end;
        }
        field(1005; "Total Price"; Decimal)
        {
            Caption = 'Total Price';
            Editable = false;
            AutoFormatType = 1;
            AutoFormatExpression = "Currency Code";
        }
        field(1006; "Line Amount"; Decimal)
        {
            Caption = 'Line Amount';
            AutoFormatType = 1;
            AutoFormatExpression = "Currency Code";

            trigger OnValidate()
            begin
                ValidateModification(xRec."Line Amount" <> "Line Amount");

                UpdateAllAmounts;
            end;
        }
        field(1007; "Line Discount Amount"; Decimal)
        {
            Caption = 'Line Discount Amount';
            AutoFormatType = 1;
            AutoFormatExpression = "Currency Code";

            trigger OnValidate()
            begin
                ValidateModification(xRec."Line Discount Amount" <> "Line Discount Amount");

                UpdateAllAmounts;
            end;
        }
        field(1008; "Line Discount Amount (LCY)"; Decimal)
        {
            Caption = 'Line Discount Amount (LCY)';
            Editable = false;
            AutoFormatType = 1;

            trigger OnValidate()
            begin
                ValidateModification(xRec."Line Discount Amount (LCY)" <> "Line Discount Amount (LCY)");

                InitRoundingPrecisions;
                "Line Discount Amount" := ROUND(
                    CurrExchRate.ExchangeAmtLCYToFCY(
                      "Currency Date","Currency Code",
                      "Line Discount Amount (LCY)","Currency Factor"),
                    AmountRoundingPrecisionFCY);
                UpdateAllAmounts;
            end;
        }
        field(1015; "Cost Factor"; Decimal)
        {
            Caption = 'Cost Factor';
            Editable = false;

            trigger OnValidate()
            begin
                ValidateModification(xRec."Cost Factor" <> "Cost Factor");

                UpdateAllAmounts;
            end;
        }
        field(1019; "Serial No."; Code[50])
        {
            Caption = 'Serial No.';
            Editable = false;
        }
        field(1020; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
            Editable = false;
        }
        field(1021; "Line Discount %"; Decimal)
        {
            Caption = 'Line Discount %';
            DecimalPlaces = 0 : 5;
            BlankZero = true;

            trigger OnValidate()
            begin
                ValidateModification(xRec."Line Discount %" <> "Line Discount %");

                UpdateAllAmounts;
            end;
        }
        field(1022; "Line Type"; Option)
        {
            Caption = 'Line Type';
            OptionCaption = 'Budget,Billable,Both Budget and Billable';
            OptionMembers = Budget,Billable,"Both Budget and Billable";

            trigger OnValidate()
            begin
                "Schedule Line" := TRUE;
                "Contract Line" := TRUE;
                IF "Line Type" = "Line Type"::Budget THEN
                  "Contract Line" := FALSE;
                IF "Line Type" = "Line Type"::Billable THEN
                  "Schedule Line" := FALSE;

                IF NOT "Contract Line" AND (("Qty. Transferred to Invoice" <> 0) OR ("Qty. Invoiced" <> 0)) THEN
                  ERROR(LineTypeErr,TABLECAPTION,FIELDCAPTION("Line Type"),"Line Type");

                ControlUsageLink;
            end;
        }
        field(1023; "Currency Code"; Code[10])
        {
            TableRelation = Currency;
            Caption = 'Currency Code';
            Editable = false;

            trigger OnValidate()
            begin
                ValidateModification(xRec."Currency Code" <> "Currency Code");

                UpdateCurrencyFactor;
                UpdateAllAmounts;
            end;
        }
        field(1024; "Currency Date"; Date)
        {
            AccessByPermission = tabledata Currency = R;
            Caption = 'Currency Date';

            trigger OnValidate()
            begin
                ValidateModification(xRec."Currency Date" <> "Currency Date");

                UpdateCurrencyFactor;
                IF (CurrFieldNo <> FIELDNO("Planning Date")) AND ("No." <> '') THEN
                  UpdateFromCurrency;
            end;
        }
        field(1025; "Currency Factor"; Decimal)
        {
            Caption = 'Currency Factor';
            DecimalPlaces = 0 : 15;
            MinValue = 0;
            Editable = false;

            trigger OnValidate()
            begin
                ValidateModification(xRec."Currency Factor" <> "Currency Factor");

                IF ("Currency Code" = '') AND ("Currency Factor" <> 0) THEN
                  FIELDERROR("Currency Factor",STRSUBSTNO(CurrencyFactorErr,FIELDCAPTION("Currency Code")));
                UpdateAllAmounts;
            end;
        }
        field(1026; "Schedule Line"; Boolean)
        {
            InitValue = true;
            Caption = 'Budget Line';
            Editable = false;
        }
        field(1027; "Contract Line"; Boolean)
        {
            Caption = 'Billable Line';
            Editable = false;
        }
        field(1030; "Job Contract Entry No."; Integer)
        {
            Caption = 'Job Contract Entry No.';
            Editable = false;
        }
        field(1035; "Invoiced Amount (LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Job Planning Line Invoice"."Invoiced Amount (LCY)" where("Job No." = field("Job No."), "Job Task No." = field("Job Task No."), "Job Planning Line No." = field("Line No.")));
            Caption = 'Invoiced Amount (LCY)';
            Editable = false;
        }
        field(1036; "Invoiced Cost Amount (LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Job Planning Line Invoice"."Invoiced Cost Amount (LCY)" where("Job No." = field("Job No."), "Job Task No." = field("Job Task No."), "Job Planning Line No." = field("Line No.")));
            Caption = 'Invoiced Cost Amount (LCY)';
            Editable = false;
        }
        field(1037; "VAT Unit Price"; Decimal)
        {
            Caption = 'VAT Unit Price';
        }
        field(1038; "VAT Line Discount Amount"; Decimal)
        {
            Caption = 'VAT Line Discount Amount';
        }
        field(1039; "VAT Line Amount"; Decimal)
        {
            Caption = 'VAT Line Amount';
        }
        field(1041; "VAT %"; Decimal)
        {
            Caption = 'VAT %';
        }
        field(1042; "Description 2"; Text[50])
        {
            Caption = 'Description 2';
        }
        field(1043; "Job Ledger Entry No."; Integer)
        {
            TableRelation = "Job Ledger Entry";
            Caption = 'Job Ledger Entry No.';
            BlankZero = true;
            Editable = false;
        }
        field(1048; Status; Option)
        {
            InitValue = "Order";
            Caption = 'Status';
            OptionCaption = 'Planning,Quote,Order,Completed';
            OptionMembers = Planning,Quote,"Order",Completed;
            Editable = false;
        }
        field(1050; "Ledger Entry Type"; Option)
        {
            Caption = 'Ledger Entry Type';
            OptionCaption = ' ,Resource,Item,G/L Account';
            OptionMembers = " ",Resource,Item,"G/L Account";
        }
        field(1051; "Ledger Entry No."; Integer)
        {
            TableRelation = if ("Ledger Entry Type" = const(Resource)) "Res. Ledger Entry" else if ("Ledger Entry Type" = const(Item)) "Item Ledger Entry" else if ("Ledger Entry Type" = const("G/L Account")) "G/L Entry";
            Caption = 'Ledger Entry No.';
            BlankZero = true;
        }
        field(1052; "System-Created Entry"; Boolean)
        {
            Caption = 'System-Created Entry';
        }
        field(1053; "Usage Link"; Boolean)
        {
            Caption = 'Usage Link';

            trigger OnValidate()
            begin
                IF "Usage Link" AND ("Line Type" = "Line Type"::Billable) THEN
                  ERROR(UsageLinkErr,FIELDCAPTION("Usage Link"),TABLECAPTION,FIELDCAPTION("Line Type"),"Line Type");

                ControlUsageLink;

                CheckItemAvailable(FIELDNO("Usage Link"));
                UpdateReservation(FIELDNO("Usage Link"));
            end;
        }
        field(1060; "Remaining Qty."; Decimal)
        {
            Caption = 'Remaining Qty.';
            DecimalPlaces = 0 : 5;
            Editable = false;

            trigger OnValidate()
            begin
                VALIDATE("Remaining Qty. (Base)",CalcBaseQty("Remaining Qty."));
            end;
        }
        field(1061; "Remaining Qty. (Base)"; Decimal)
        {
            Caption = 'Remaining Qty. (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(1062; "Remaining Total Cost"; Decimal)
        {
            Caption = 'Remaining Total Cost';
            Editable = false;
            AutoFormatType = 1;
            AutoFormatExpression = "Currency Code";
        }
        field(1063; "Remaining Total Cost (LCY)"; Decimal)
        {
            Caption = 'Remaining Total Cost (LCY)';
            Editable = false;
            AutoFormatType = 1;
        }
        field(1064; "Remaining Line Amount"; Decimal)
        {
            Caption = 'Remaining Line Amount';
            Editable = false;
            AutoFormatType = 1;
            AutoFormatExpression = "Currency Code";
        }
        field(1065; "Remaining Line Amount (LCY)"; Decimal)
        {
            Caption = 'Remaining Line Amount (LCY)';
            Editable = false;
            AutoFormatType = 1;
        }
        field(1070; "Qty. Posted"; Decimal)
        {
            Caption = 'Qty. Posted';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(1071; "Qty. to Transfer to Journal"; Decimal)
        {
            Caption = 'Qty. to Transfer to Journal';
            DecimalPlaces = 0 : 5;
        }
        field(1072; "Posted Total Cost"; Decimal)
        {
            Caption = 'Posted Total Cost';
            Editable = false;
            AutoFormatType = 1;
            AutoFormatExpression = "Currency Code";
        }
        field(1073; "Posted Total Cost (LCY)"; Decimal)
        {
            Caption = 'Posted Total Cost (LCY)';
            Editable = false;
            AutoFormatType = 1;
        }
        field(1074; "Posted Line Amount"; Decimal)
        {
            Caption = 'Posted Line Amount';
            Editable = false;
            AutoFormatType = 1;
            AutoFormatExpression = "Currency Code";
        }
        field(1075; "Posted Line Amount (LCY)"; Decimal)
        {
            Caption = 'Posted Line Amount (LCY)';
            Editable = false;
            AutoFormatType = 1;
        }
        field(1080; "Qty. Transferred to Invoice"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Job Planning Line Invoice"."Quantity Transferred" where("Job No." = field("Job No."), "Job Task No." = field("Job Task No."), "Job Planning Line No." = field("Line No.")));
            Caption = 'Qty. Transferred to Invoice';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(1081; "Qty. to Transfer to Invoice"; Decimal)
        {
            Caption = 'Qty. to Transfer to Invoice';
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            begin
                IF "Qty. to Transfer to Invoice" = 0 THEN
                  EXIT;

                IF "Contract Line" THEN BEGIN
                  IF Quantity = "Qty. Transferred to Invoice" THEN
                    ERROR(QtyAlreadyTransferredErr,TABLECAPTION);

                  IF Quantity > 0 THEN BEGIN
                    IF ("Qty. to Transfer to Invoice" > 0) AND ("Qty. to Transfer to Invoice" > (Quantity - "Qty. Transferred to Invoice")) OR
                       ("Qty. to Transfer to Invoice" < 0)
                    THEN
                      ERROR(QtyToTransferToInvoiceErr,FIELDCAPTION("Qty. to Transfer to Invoice"),0,Quantity - "Qty. Transferred to Invoice");
                  END ELSE BEGIN
                    IF ("Qty. to Transfer to Invoice" > 0) OR
                       ("Qty. to Transfer to Invoice" < 0) AND ("Qty. to Transfer to Invoice" < (Quantity - "Qty. Transferred to Invoice"))
                    THEN
                      ERROR(QtyToTransferToInvoiceErr,FIELDCAPTION("Qty. to Transfer to Invoice"),Quantity - "Qty. Transferred to Invoice",0);
                  END;
                END ELSE
                  ERROR(NoContractLineErr,FIELDCAPTION("Qty. to Transfer to Invoice"),TABLECAPTION,"Line Type");
            end;
        }
        field(1090; "Qty. Invoiced"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Job Planning Line Invoice"."Quantity Transferred" where("Job No." = field("Job No."), "Job Task No." = field("Job Task No."), "Job Planning Line No." = field("Line No."), "Document Type" = filter("Posted Invoice" | "Posted Credit Memo")));
            Caption = 'Qty. Invoiced';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(1091; "Qty. to Invoice"; Decimal)
        {
            Caption = 'Qty. to Invoice';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(1100; "Reserved Quantity"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = -sum("Reservation Entry".Quantity where("Source Type" = const(1003), "Source Subtype" = field(Status), "Source ID" = field("Job No."), "Source Ref. No." = field("Job Contract Entry No."), "Reservation Status" = const(Reservation)));
            AccessByPermission = tabledata Item = R;
            Caption = 'Reserved Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(1101; "Reserved Qty. (Base)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = -sum("Reservation Entry"."Quantity (Base)" where("Source Type" = const(1003), "Source Subtype" = field(Status), "Source ID" = field("Job No."), "Source Ref. No." = field("Job Contract Entry No."), "Reservation Status" = const(Reservation)));
            AccessByPermission = tabledata Item = R;
            Caption = 'Reserved Qty. (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;

            trigger OnValidate()
            begin
                TESTFIELD("Qty. per Unit of Measure");
                UpdatePlanned;
            end;
        }
        field(1102; Reserve; Option)
        {
            AccessByPermission = tabledata Item = R;
            Caption = 'Reserve';
            OptionCaption = 'Never,Optional,Always';
            OptionMembers = Never,Optional,Always;

            trigger OnValidate()
            begin
                IF Reserve <> Reserve::Never THEN BEGIN
                  TESTFIELD(Type,Type::Item);
                  TESTFIELD("No.");
                  TESTFIELD("Usage Link");
                END;
                CALCFIELDS("Reserved Qty. (Base)");
                IF (Reserve = Reserve::Never) AND ("Reserved Qty. (Base)" > 0) THEN
                  TESTFIELD("Reserved Qty. (Base)",0);

                IF xRec.Reserve = Reserve::Always THEN BEGIN
                  GetItem;
                  IF Item.Reserve = Item.Reserve::Always THEN
                    TESTFIELD(Reserve,Reserve::Always);
                END;
            end;
        }
        field(1103; Planned; Boolean)
        {
            Caption = 'Planned';
            Editable = false;
        }
        field(5402; "Variant Code"; Code[10])
        {
            TableRelation = if (Type = const(Item)) "Item Variant".Code where("Item No." = field("No."));
            Caption = 'Variant Code';

            trigger OnValidate()
            begin
                ValidateModification(xRec."Variant Code" <> "Variant Code");

                IF "Variant Code" = '' THEN BEGIN
                  IF Type = Type::Item THEN BEGIN
                    Item.GET("No.");
                    Description := Item.Description;
                    "Description 2" := Item."Description 2";
                    GetItemTranslation;
                  END
                END ELSE BEGIN
                  TESTFIELD(Type,Type::Item);

                  ItemVariant.GET("No.","Variant Code");
                  Description := ItemVariant.Description;
                  "Description 2" := ItemVariant."Description 2";
                END;
                VALIDATE(Quantity);
                CheckItemAvailable(FIELDNO("Variant Code"));
                UpdateReservation(FIELDNO("Variant Code"));
            end;
        }
        field(5403; "Bin Code"; Code[20])
        {
            TableRelation = Bin.Code where("Location Code" = field("Location Code"));
            Caption = 'Bin Code';

            trigger OnValidate()
            begin
                ValidateModification(xRec."Bin Code" <> "Bin Code");

                TESTFIELD("Location Code");
                CheckItemAvailable(FIELDNO("Bin Code"));
                UpdateReservation(FIELDNO("Bin Code"));
            end;
        }
        field(5404; "Qty. per Unit of Measure"; Decimal)
        {
            InitValue = 1;
            Caption = 'Qty. per Unit of Measure';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(5410; "Quantity (Base)"; Decimal)
        {
            Caption = 'Quantity (Base)';
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            begin
                TESTFIELD("Qty. per Unit of Measure",1);
                VALIDATE(Quantity,"Quantity (Base)");
            end;
        }
        field(5790; "Requested Delivery Date"; Date)
        {
            Caption = 'Requested Delivery Date';

            trigger OnValidate()
            begin
                IF ("Requested Delivery Date" <> xRec."Requested Delivery Date") AND
                   ("Promised Delivery Date" <> 0D)
                THEN
                  ERROR(
                    RequestedDeliveryDateErr,
                    FIELDCAPTION("Requested Delivery Date"),
                    FIELDCAPTION("Promised Delivery Date"));

                IF "Requested Delivery Date" <> 0D THEN
                  VALIDATE("Planned Delivery Date","Requested Delivery Date")
            end;
        }
        field(5791; "Promised Delivery Date"; Date)
        {
            Caption = 'Promised Delivery Date';

            trigger OnValidate()
            begin
                IF "Promised Delivery Date" <> 0D THEN
                  VALIDATE("Planned Delivery Date","Promised Delivery Date")
                ELSE
                  VALIDATE("Requested Delivery Date");
            end;
        }
        field(5794; "Planned Delivery Date"; Date)
        {
            Caption = 'Planned Delivery Date';

            trigger OnValidate()
            begin
                VALIDATE("Planning Date","Planned Delivery Date");
            end;
        }
        field(5900; "Service Order No."; Code[20])
        {
            Caption = 'Service Order No.';
        }
        field(65001; "Budget Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Original,Revised,Suplementary';
            OptionMembers = Original,Revised,Suplementary;
            Description = 'Added for Project Procurement Plan';
        }
        field(65002; "Job Budget Templates"; Code[100])
        {
            TableRelation = "Job Budget Templates";
            DataClassification = ToBeClassified;
            Description = 'Added for Project Procurement Plan';
        }
        field(65003; "Project Budget ID"; Code[50])
        {
            DataClassification = ToBeClassified;
            Description = 'Added for Project Procurement Plan';
        }
        field(65004; Transferred; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(65005; "Destination job Task No."; Code[20])
        {
            TableRelation = "Job Task"."Job Task No." where("Job No." = field("Job No."), "Job Task Type" = const(Posting));
            Caption = 'Job Task No.';
            NotBlank = true;

            trigger OnValidate()
            begin

                 JobPlanningLines.RESET;
                 JobPlanningLines.SETRANGE("Job No.","Job No.");
                JobPlanningLines.SETRANGE("Job Task No.","Job Task No.");
                 IF JobPlanningLines.FIND('-') THEN BEGIN
                     //JobTask.CALCFIELDS("Schedule (Total Cost)");
                    "Total Cost":=JobPlanningLines."Total Cost";
                    "Total Cost (LCY)":=JobPlanningLines."Total Cost (LCY)";
                     Type:=JobPlanningLines.Type;
                     "No.":=JobPlanningLines."No.";
                     "Document No.":=JobPlanningLines."Document No.";
                     "Planning Date":=JobPlanningLines."Planning Date";
                     Description:=JobPlanningLines.Description;
                END;
            end;
        }
        field(65006; "Destination Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            var
                Delta: Decimal;
            begin
                /*IF "Usage Link" THEN
                  IF NOT BypassQtyValidation THEN BEGIN
                    IF ("Qty. Posted" > 0) AND (Quantity < "Qty. Posted") THEN
                      ERROR(QtyLessErr,FIELDCAPTION(Quantity),FIELDCAPTION("Qty. Posted"));
                    IF ("Qty. Posted" < 0) AND (Quantity > "Qty. Posted") THEN
                      ERROR(QtyGreaterErr,FIELDCAPTION(Quantity),FIELDCAPTION("Qty. Posted"));
                  END;

                CALCFIELDS("Qty. Transferred to Invoice");
                IF ("Qty. Transferred to Invoice" > 0) AND (Quantity < "Qty. Transferred to Invoice") THEN
                  ERROR(QtyLessErr,FIELDCAPTION(Quantity),FIELDCAPTION("Qty. Transferred to Invoice"));
                IF ("Qty. Transferred to Invoice" < 0) AND (Quantity > "Qty. Transferred to Invoice") THEN
                  ERROR(QtyGreaterErr,FIELDCAPTION(Quantity),FIELDCAPTION("Qty. Transferred to Invoice"));

                CASE Type OF
                  Type::Item:
                    IF NOT Item.GET("No.") THEN
                      ERROR(MissingItemResourceGLErr,Type,Item.FIELDCAPTION("No."));
                  Type::Resource:
                    IF NOT Res.GET("No.") THEN
                      ERROR(MissingItemResourceGLErr,Type,Res.FIELDCAPTION("No."));
                  Type::"G/L Account":
                    IF NOT GLAcc.GET("No.") THEN
                      ERROR(MissingItemResourceGLErr,Type,GLAcc.FIELDCAPTION("No."));
                END;

                "Quantity (Base)" := CalcBaseQty(Quantity);

                IF "Usage Link" AND (xRec."No." = "No.") THEN BEGIN
                  Delta := Quantity - xRec.Quantity;
                  VALIDATE("Remaining Qty.","Remaining Qty." + Delta);
                  VALIDATE("Qty. to Transfer to Journal","Qty. to Transfer to Journal" + Delta);
                END;

                UpdateQtyToTransfer;
                UpdateQtyToInvoice;

                CheckItemAvailable(FIELDNO(Quantity));
                UpdateReservation(FIELDNO(Quantity));

                UpdateAllAmounts;
                BypassQtyValidation := FALSE;
                */
            end;
        }
    }
    keys
    {
        key(Key1; "Job No.", "Line No.", "Project Budget ID", "Job Task No.")
        {
            Clustered = true;
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
        GLAcc: Record "G/L Account";
        Location: Record Location;
        Item: Record Item;
        JobTask: Record "Job Task";
        ItemVariant: Record "Item Variant";
        Res: Record Resource;
        ResCost: Record "Resource Cost";
        WorkType: Record "Work Type";
        Job: Record Job;
        ResourceUnitOfMeasure: Record "Resource Unit of Measure";
        CurrExchRate: Record "Currency Exchange Rate";
        SKU: Record "Stockkeeping Unit";
        StandardText: Record "Standard Text";
        ItemTranslation: Record "Item Translation";
        GLSetup: Record "General Ledger Setup";
        JobPlanningLineReserve: Codeunit "Job Planning Line-Reserve";
        UOMMgt: Codeunit "Unit of Measure Management";
        ItemCheckAvail: Codeunit "Item-Check Avail.";
        CurrencyFactorErr: Label 'cannot be specified without %1';
        RecordRenameErr: Label 'You cannot change the %1 or %2 of this %3.';
        CurrencyDate: Date;
        MissingItemResourceGLErr: Label 'You must specify %1 %2 in planning line.';
        HasGotGLSetup: Boolean;
        UnitAmountRoundingPrecision: Decimal;
        AmountRoundingPrecision: Decimal;
        QtyLessErr: Label '%1 cannot be less than %2.';
        ControlUsageLinkErr: Label 'The %1 must be a %2 and %3 must be enabled, because linked Job Ledger Entries exist.';
        JobUsageLinkErr: Label 'This %1 cannot be deleted because linked job ledger entries exist.';
        BypassQtyValidation: Boolean;
        LinkedJobLedgerErr: Label 'You cannot change this value because linked job ledger entries exist.';
        LineTypeErr: Label 'The %1 cannot be of %2 %3 because it is transferred to an invoice.';
        QtyToTransferToInvoiceErr: Label '%1 may not be lower than %2 and may not exceed %3.';
        AutoReserveQst: Label 'Automatic reservation is not possible.\Do you want to reserve items manually?';
        NoContractLineErr: Label '%1 cannot be set on a %2 of type %3.';
        QtyAlreadyTransferredErr: Label 'The %1 has already been completely transferred.';
        UsageLinkErr: Label '%1 cannot be enabled on a %2 with %3 %4.';
        QtyGreaterErr: Label '%1 cannot be higher than %2.';
        RequestedDeliveryDateErr: Label 'You cannot change the %1 when the %2 has been filled in.';
        UnitAmountRoundingPrecisionFCY: Decimal;
        AmountRoundingPrecisionFCY: Decimal;
        NotPossibleJobPlanningLineErr: Label 'It is not possible to deleted job planning line transferred to an invoice.';
        JobPlanningLines: Record "Job Planning Line";

    local procedure CalcBaseQty(Qty: Decimal): Decimal
    begin
        TESTFIELD("Qty. per Unit of Measure");
        EXIT(ROUND(Qty * "Qty. per Unit of Measure",0.00001));
    end;

    local procedure CheckItemAvailable(CalledByFieldNo: Integer)
    begin
        /*IF CurrFieldNo <> CalledByFieldNo THEN
          EXIT;
        IF Reserve = Reserve::Always THEN
          EXIT;
        IF (Type <> Type::Item) OR ("No." = '') THEN
          EXIT;
        IF Quantity <= 0 THEN
          EXIT;
        IF NOT (Status IN [Status::Order]) THEN
          EXIT;

        IF ItemCheckAvail.JobPlanningLineCheck(Rec) THEN
          ItemCheckAvail.RaiseUpdateInterruptedError;*/
    end;

    local procedure GetLocation(LocationCode: Code[10])
    begin
        IF LocationCode = '' THEN
          CLEAR(Location)
        ELSE
          IF Location.Code <> LocationCode THEN
            Location.GET(LocationCode);
    end;

    local procedure GetJob()
    begin
        IF ("Job No." <> Job."No.") AND ("Job No." <> '') THEN
          Job.GET("Job No.");
    end;

    procedure UpdateCurrencyFactor()
    begin
        IF "Currency Code" <> '' THEN BEGIN
          IF "Currency Date" = 0D THEN
            CurrencyDate := WORKDATE
          ELSE
            CurrencyDate := "Currency Date";
          "Currency Factor" := CurrExchRate.ExchangeRate(CurrencyDate,"Currency Code");
        END ELSE
          "Currency Factor" := 0;
    end;

    local procedure ItemExists(ItemNo: Code[20]): Boolean
    var
        Item2: Record Item;
    begin
        IF Type = Type::Item THEN
          IF NOT Item2.GET(ItemNo) THEN
            EXIT(FALSE);
        EXIT(TRUE);
    end;

    local procedure GetItem()
    begin
        IF "No." <> Item."No." THEN
          IF NOT Item.GET("No.") THEN
            CLEAR(Item);
    end;

    local procedure GetSKU(): Boolean
    begin
        IF (SKU."Location Code" = "Location Code") AND
           (SKU."Item No." = "No.") AND
           (SKU."Variant Code" = "Variant Code")
        THEN
          EXIT(TRUE);

        IF SKU.GET("Location Code","No.","Variant Code") THEN
          EXIT(TRUE);

        EXIT(FALSE);
    end;

    local procedure InitRoundingPrecisions()
    var
        Currency: Record Currency;
    begin
        IF (AmountRoundingPrecision = 0) OR
           (UnitAmountRoundingPrecision = 0) OR
           (AmountRoundingPrecisionFCY = 0) OR
           (UnitAmountRoundingPrecisionFCY = 0)
        THEN BEGIN
          CLEAR(Currency);
          Currency.InitRoundingPrecision;
          AmountRoundingPrecision := Currency."Amount Rounding Precision";
          UnitAmountRoundingPrecision := Currency."Unit-Amount Rounding Precision";

          IF "Currency Code" <> '' THEN BEGIN
            Currency.GET("Currency Code");
            Currency.TESTFIELD("Amount Rounding Precision");
            Currency.TESTFIELD("Unit-Amount Rounding Precision");
          END;

          AmountRoundingPrecisionFCY := Currency."Amount Rounding Precision";
          UnitAmountRoundingPrecisionFCY := Currency."Unit-Amount Rounding Precision";
        END;
    end;

    procedure Caption(): Text[250]
    var
        Job: Record Job;
        JobTask: Record "Job Task";
    begin
        /*IF NOT Job.GET("Job No.") THEN
          EXIT('');
        IF NOT JobTask.GET("Job No.","Job Task No.") THEN
          EXIT('');
        EXIT(STRSUBSTNO('%1 %2 %3 %4',
            Job."No.",
            Job.Description,
            JobTask."Job Task No.",
            JobTask.Description));*/
    end;

    procedure SetUpNewLine(LastJobPlanningLine: Record "Job Planning Line")
    begin
        /*"Document Date" := LastJobPlanningLine."Planning Date";
        "Document No." := LastJobPlanningLine."Document No.";
        Type := LastJobPlanningLine.Type;
        VALIDATE("Line Type",LastJobPlanningLine."Line Type");
        GetJob;
        "Currency Code" := Job."Currency Code";
        UpdateCurrencyFactor;
        IF LastJobPlanningLine."Planning Date" <> 0D THEN
          VALIDATE("Planning Date",LastJobPlanningLine."Planning Date");

        OnAfterSetupNewLine(Rec,LastJobPlanningLine);
        */
    end;

    procedure InitJobPlanningLine()
    var
        JobJnlManagement: Codeunit JobJnlManagement;
    begin
        GetJob;
        IF "Planning Date" = 0D THEN
          VALIDATE("Planning Date",WORKDATE);
        "Currency Code" := Job."Currency Code";
        UpdateCurrencyFactor;
        "VAT Unit Price" := 0;
        "VAT Line Discount Amount" := 0;
        "VAT Line Amount" := 0;
        "VAT %" := 0;
        "Job Contract Entry No." := JobJnlManagement.GetNextEntryNo;
        "User ID" := USERID;
        "Last Date Modified" := 0D;
        Status := Job.Status;
        ControlUsageLink;

        //OnAfterInitJobPlanningLine(Rec);
    end;

    local procedure DeleteAmounts()
    begin
        /*Quantity := 0;
        "Quantity (Base)" := 0;

        "Direct Unit Cost (LCY)" := 0;
        "Unit Cost (LCY)" := 0;
        "Unit Cost" := 0;

        "Total Cost (LCY)" := 0;
        "Total Cost" := 0;

        "Unit Price (LCY)" := 0;
        "Unit Price" := 0;

        "Total Price (LCY)" := 0;
        "Total Price" := 0;

        "Line Amount (LCY)" := 0;
        "Line Amount" := 0;

        "Line Discount %" := 0;

        "Line Discount Amount (LCY)" := 0;
        "Line Discount Amount" := 0;

        "Remaining Qty." := 0;
        "Remaining Qty. (Base)" := 0;
        "Remaining Total Cost" := 0;
        "Remaining Total Cost (LCY)" := 0;
        "Remaining Line Amount" := 0;
        "Remaining Line Amount (LCY)" := 0;

        "Qty. Posted" := 0;
        "Qty. to Transfer to Journal" := 0;
        "Posted Total Cost" := 0;
        "Posted Total Cost (LCY)" := 0;
        "Posted Line Amount" := 0;
        "Posted Line Amount (LCY)" := 0;

        "Qty. to Transfer to Invoice" := 0;
        "Qty. to Invoice" := 0;
        */
    end;

    local procedure UpdateFromCurrency()
    begin
        //UpdateAllAmounts;
    end;

    local procedure GetItemTranslation()
    begin
        /*GetJob;
        IF ItemTranslation.GET("No.","Variant Code",Job."Language Code") THEN BEGIN
          Description := ItemTranslation.Description;
          "Description 2" := ItemTranslation."Description 2";
        END;
        */
    end;

    local procedure GetGLSetup()
    begin
        /*IF HasGotGLSetup THEN
          EXIT;
        GLSetup.GET;
        HasGotGLSetup := TRUE;
        */
    end;

    local procedure UpdateAllAmounts()
    begin
        /*OnBeforeUpdateAllAmounts(Rec);

        InitRoundingPrecisions;

        UpdateUnitCost;
        UpdateTotalCost;
        FindPriceAndDiscount(Rec,CurrFieldNo);
        HandleCostFactor;
        UpdateUnitPrice;
        UpdateTotalPrice;
        UpdateAmountsAndDiscounts;
        UpdateRemainingCostsAndAmounts;
        IF Type = Type::Text THEN
          FIELDERROR(Type);
        */
    end;

    local procedure UpdateUnitCost()
    var
        RetrievedCost: Decimal;
    begin
        /*GetJob;
        IF (Type = Type::Item) AND Item.GET("No.") THEN
          IF Item."Costing Method" = Item."Costing Method"::Standard THEN BEGIN
            IF RetrieveCostPrice THEN BEGIN
              IF GetSKU THEN
                "Unit Cost (LCY)" := ROUND(SKU."Unit Cost" * "Qty. per Unit of Measure",UnitAmountRoundingPrecision)
              ELSE
                "Unit Cost (LCY)" := ROUND(Item."Unit Cost" * "Qty. per Unit of Measure",UnitAmountRoundingPrecision);
              "Unit Cost" := ROUND(
                  CurrExchRate.ExchangeAmtLCYToFCY(
                    "Currency Date","Currency Code",
                    "Unit Cost (LCY)","Currency Factor"),
                  UnitAmountRoundingPrecisionFCY);
            END ELSE
              RecalculateAmounts(Job."Exch. Calculation (Cost)",xRec."Unit Cost","Unit Cost","Unit Cost (LCY)");
          END ELSE BEGIN
            IF RetrieveCostPrice THEN BEGIN
              IF GetSKU THEN
                RetrievedCost := SKU."Unit Cost" * "Qty. per Unit of Measure"
              ELSE
                RetrievedCost := Item."Unit Cost" * "Qty. per Unit of Measure";
              "Unit Cost" := ROUND(
                  CurrExchRate.ExchangeAmtLCYToFCY(
                    "Currency Date","Currency Code",
                    RetrievedCost,"Currency Factor"),
                  UnitAmountRoundingPrecisionFCY);
              "Unit Cost (LCY)" := ROUND(RetrievedCost,UnitAmountRoundingPrecision);
            END ELSE
              RecalculateAmounts(Job."Exch. Calculation (Cost)",xRec."Unit Cost","Unit Cost","Unit Cost (LCY)");
          END
        ELSE
          IF (Type = Type::Resource) AND Res.GET("No.") THEN BEGIN
            IF RetrieveCostPrice THEN BEGIN
              ResCost.INIT;
              ResCost.Code := "No.";
              ResCost."Work Type Code" := "Work Type Code";
              CODEUNIT.RUN(CODEUNIT::"Resource-Find Cost",ResCost);
              OnAfterResourceFindCost(Rec,ResCost);
              "Direct Unit Cost (LCY)" := ROUND(ResCost."Direct Unit Cost" * "Qty. per Unit of Measure",UnitAmountRoundingPrecision);
              RetrievedCost := ResCost."Unit Cost" * "Qty. per Unit of Measure";
              "Unit Cost" := ROUND(
                  CurrExchRate.ExchangeAmtLCYToFCY(
                    "Currency Date","Currency Code",
                    RetrievedCost,"Currency Factor"),
                  UnitAmountRoundingPrecisionFCY);
              "Unit Cost (LCY)" := ROUND(RetrievedCost,UnitAmountRoundingPrecision);
            END ELSE
              RecalculateAmounts(Job."Exch. Calculation (Cost)",xRec."Unit Cost","Unit Cost","Unit Cost (LCY)");
          END ELSE
            RecalculateAmounts(Job."Exch. Calculation (Cost)",xRec."Unit Cost","Unit Cost","Unit Cost (LCY)");
        */
    end;

    local procedure RetrieveCostPrice(): Boolean
    var
        ShouldRetrieveCostPrice: Boolean;
        IsHandled: Boolean;
    begin
        /*IsHandled := FALSE;
        ShouldRetrieveCostPrice := FALSE;
        OnBeforeRetrieveCostPrice(Rec,xRec,ShouldRetrieveCostPrice,IsHandled);
        IF IsHandled THEN
          EXIT(ShouldRetrieveCostPrice);

        CASE Type OF
          Type::Item:
            ShouldRetrieveCostPrice :=
              ("No." <> xRec."No.") OR
              ("Location Code" <> xRec."Location Code") OR
              ("Variant Code" <> xRec."Variant Code") OR
              (NOT BypassQtyValidation AND (Quantity <> xRec.Quantity)) OR
              ("Unit of Measure Code" <> xRec."Unit of Measure Code");
          Type::Resource:
            ShouldRetrieveCostPrice :=
              ("No." <> xRec."No.") OR
              ("Work Type Code" <> xRec."Work Type Code") OR
              ("Unit of Measure Code" <> xRec."Unit of Measure Code");
          Type::"G/L Account":
            ShouldRetrieveCostPrice := "No." <> xRec."No.";
          ELSE
            EXIT(FALSE);
        END;
        EXIT(ShouldRetrieveCostPrice);
        */
    end;

    local procedure UpdateTotalCost()
    begin
        /*"Total Cost" := ROUND("Unit Cost" * Quantity,AmountRoundingPrecisionFCY);
        "Total Cost (LCY)" := ROUND(
            CurrExchRate.ExchangeAmtFCYToLCY(
              "Currency Date","Currency Code",
              "Total Cost","Currency Factor"),
            AmountRoundingPrecision);*/
    end;

    local procedure FindPriceAndDiscount(var JobPlanningLine: Record "Job Planning Line"; CalledByFieldNo: Integer)
    var
        SalesPriceCalcMgt: Codeunit "Sales Price Calc. Mgt.";
        PurchPriceCalcMgt: Codeunit "Purch. Price Calc. Mgt.";
    begin
        /*IF RetrieveCostPrice AND ("No." <> '') THEN BEGIN
          SalesPriceCalcMgt.FindJobPlanningLinePrice(JobPlanningLine,CalledByFieldNo);

          IF Type <> Type::"G/L Account" THEN
            PurchPriceCalcMgt.FindJobPlanningLinePrice(JobPlanningLine,CalledByFieldNo)
          ELSE BEGIN
            // Because the SalesPriceCalcMgt.FindJobJnlLinePrice function also retrieves costs for G/L Account,
            // cost and total cost need to get updated again.
            UpdateUnitCost;
            UpdateTotalCost;
          END;
        END;*/
    end;

    local procedure HandleCostFactor()
    begin
        /*IF ("Cost Factor" <> 0) AND (("Unit Cost" <> xRec."Unit Cost") OR ("Cost Factor" <> xRec."Cost Factor")) THEN
          "Unit Price" := ROUND("Unit Cost" * "Cost Factor",UnitAmountRoundingPrecisionFCY)
        ELSE
          IF (Item."Price/Profit Calculation" = Item."Price/Profit Calculation"::"Price=Cost+Profit") AND
             (Item."Profit %" < 100) AND
             ("Unit Cost" <> xRec."Unit Cost")
          THEN
            "Unit Price" := ROUND("Unit Cost" / (1 - Item."Profit %" / 100),UnitAmountRoundingPrecisionFCY);
        */
    end;

    local procedure UpdateUnitPrice()
    begin
        /*GetJob;
        RecalculateAmounts(Job."Exch. Calculation (Price)",xRec."Unit Price","Unit Price","Unit Price (LCY)");*/
    end;

    local procedure RecalculateAmounts(JobExchCalculation: Option "Fixed FCY","Fixed LCY"; xAmount: Decimal; var Amount: Decimal; var AmountLCY: Decimal)
    begin
        /*IF (xRec."Currency Factor" <> "Currency Factor") AND
           (Amount = xAmount) AND (JobExchCalculation = JobExchCalculation::"Fixed LCY")
        THEN
          Amount := ROUND(
              CurrExchRate.ExchangeAmtLCYToFCY(
                "Currency Date","Currency Code",
                AmountLCY,"Currency Factor"),
              UnitAmountRoundingPrecisionFCY)
        ELSE
          AmountLCY := ROUND(
              CurrExchRate.ExchangeAmtFCYToLCY(
                "Currency Date","Currency Code",
                Amount,"Currency Factor"),
              UnitAmountRoundingPrecision);
        */
    end;

    local procedure UpdateTotalPrice()
    begin
        /*"Total Price" := ROUND(Quantity * "Unit Price",AmountRoundingPrecisionFCY);
        "Total Price (LCY)" := ROUND(
            CurrExchRate.ExchangeAmtFCYToLCY(
              "Currency Date","Currency Code",
              "Total Price","Currency Factor"),
            AmountRoundingPrecision);
        */
    end;

    local procedure UpdateAmountsAndDiscounts()
    begin
        /*IF "Total Price" = 0 THEN BEGIN
          "Line Amount" := 0;
          "Line Discount Amount" := 0;
        END ELSE
          IF ("Line Amount" <> xRec."Line Amount") AND ("Line Discount Amount" = xRec."Line Discount Amount") THEN BEGIN
            "Line Amount" := ROUND("Line Amount",AmountRoundingPrecisionFCY);
            "Line Discount Amount" := "Total Price" - "Line Amount";
            "Line Discount %" :=
              ROUND("Line Discount Amount" / "Total Price" * 100,0.00001);
          END ELSE
            IF ("Line Discount Amount" <> xRec."Line Discount Amount") AND ("Line Amount" = xRec."Line Amount") THEN BEGIN
              "Line Discount Amount" := ROUND("Line Discount Amount",AmountRoundingPrecisionFCY);
              "Line Amount" := "Total Price" - "Line Discount Amount";
              "Line Discount %" :=
                ROUND("Line Discount Amount" / "Total Price" * 100,0.00001);
            END ELSE
              IF ("Line Discount Amount" = xRec."Line Discount Amount") AND
                 (("Line Amount" <> xRec."Line Amount") OR ("Line Discount %" <> xRec."Line Discount %") OR
                  ("Total Price" <> xRec."Total Price"))
              THEN BEGIN
                "Line Discount Amount" :=
                  ROUND("Total Price" * "Line Discount %" / 100,AmountRoundingPrecisionFCY);
                "Line Amount" := "Total Price" - "Line Discount Amount";
              END;

        "Line Amount (LCY)" := ROUND(
            CurrExchRate.ExchangeAmtFCYToLCY(
              "Currency Date","Currency Code",
              "Line Amount","Currency Factor"),
            AmountRoundingPrecision);

        "Line Discount Amount (LCY)" := ROUND(
            CurrExchRate.ExchangeAmtFCYToLCY(
              "Currency Date","Currency Code",
              "Line Discount Amount","Currency Factor"),
            AmountRoundingPrecision);
        */
    end;

    procedure Use(PostedQty: Decimal; PostedTotalCost: Decimal; PostedLineAmount: Decimal)
    begin
        /*IF "Usage Link" THEN BEGIN
          InitRoundingPrecisions;
          // Update Quantity Posted
          VALIDATE("Qty. Posted","Qty. Posted" + PostedQty);

          // Update Posted Costs and Amounts.
          "Posted Total Cost" += ROUND(PostedTotalCost,AmountRoundingPrecisionFCY);
          "Posted Total Cost (LCY)" := ROUND(
              CurrExchRate.ExchangeAmtFCYToLCY(
                "Currency Date","Currency Code",
                "Posted Total Cost","Currency Factor"),
              AmountRoundingPrecision);

          "Posted Line Amount" += ROUND(PostedLineAmount,AmountRoundingPrecisionFCY);
          "Posted Line Amount (LCY)" := ROUND(
              CurrExchRate.ExchangeAmtFCYToLCY(
                "Currency Date","Currency Code",
                "Posted Line Amount","Currency Factor"),
              AmountRoundingPrecision);

          // Update Remaining Quantity
          IF (PostedQty >= 0) = ("Remaining Qty." >= 0) THEN
            IF ABS(PostedQty) <= ABS("Remaining Qty.") THEN
              VALIDATE("Remaining Qty.","Remaining Qty." - PostedQty)
            ELSE BEGIN
              VALIDATE(Quantity,Quantity + PostedQty - "Remaining Qty.");
              VALIDATE("Remaining Qty.",0);
            END
          ELSE
            VALIDATE("Remaining Qty.","Remaining Qty." - PostedQty);

          // Update Remaining Costs and Amounts
          UpdateRemainingCostsAndAmounts;

          // Update Quantity to Post
          VALIDATE("Qty. to Transfer to Journal","Remaining Qty.");
        END ELSE
          ClearValues;

        MODIFY(TRUE);
        */
    end;

    local procedure UpdateRemainingCostsAndAmounts()
    begin
        /*IF "Usage Link" THEN BEGIN
          InitRoundingPrecisions;
          "Remaining Total Cost" := ROUND("Unit Cost" * "Remaining Qty.",AmountRoundingPrecisionFCY);
          "Remaining Total Cost (LCY)" := ROUND(
              CurrExchRate.ExchangeAmtFCYToLCY(
                "Currency Date","Currency Code",
                "Remaining Total Cost","Currency Factor"),
              AmountRoundingPrecision);
          "Remaining Line Amount" := CalcLineAmount("Remaining Qty.");
          "Remaining Line Amount (LCY)" := ROUND(
              CurrExchRate.ExchangeAmtFCYToLCY(
                "Currency Date","Currency Code",
                "Remaining Line Amount","Currency Factor"),
              AmountRoundingPrecision);
        END ELSE
          ClearValues;
        */
    end;

    procedure UpdateQtyToTransfer()
    begin
        /*IF "Contract Line" THEN BEGIN
          CALCFIELDS("Qty. Transferred to Invoice");
          VALIDATE("Qty. to Transfer to Invoice",Quantity - "Qty. Transferred to Invoice");
        END ELSE
          VALIDATE("Qty. to Transfer to Invoice",0);
        */
    end;

    procedure UpdateQtyToInvoice()
    begin
        /*IF "Contract Line" THEN BEGIN
          CALCFIELDS("Qty. Invoiced");
          VALIDATE("Qty. to Invoice",Quantity - "Qty. Invoiced")
        END ELSE
          VALIDATE("Qty. to Invoice",0);
        */
    end;

    procedure UpdatePostedTotalCost(AdjustJobCost: Decimal; AdjustJobCostLCY: Decimal)
    begin
        /*IF "Usage Link" THEN BEGIN
          InitRoundingPrecisions;
          "Posted Total Cost" += ROUND(AdjustJobCost,AmountRoundingPrecisionFCY);
          "Posted Total Cost (LCY)" += ROUND(AdjustJobCostLCY,AmountRoundingPrecision);
        END;
        */
    end;

    local procedure ValidateModification(FieldChanged: Boolean)
    begin
        /*IF FieldChanged THEN BEGIN
          CALCFIELDS("Qty. Transferred to Invoice");
          TESTFIELD("Qty. Transferred to Invoice",0);
        END;

        OnAfterValidateModification(Rec,FieldChanged);
        */
    end;

    local procedure CheckUsageLinkRelations()
    var
        JobUsageLink: Record "Job Usage Link";
    begin
        /*JobUsageLink.SETRANGE("Job No.","Job No.");
        JobUsageLink.SETRANGE("Job Task No.","Job Task No.");
        JobUsageLink.SETRANGE("Line No.","Line No.");
        IF NOT JobUsageLink.ISEMPTY THEN
          ERROR(LinkedJobLedgerErr);
          */
    end;

    local procedure ControlUsageLink()
    var
        JobUsageLink: Record "Job Usage Link";
    begin
        /*GetJob;

        IF Job."Apply Usage Link" THEN BEGIN
          IF "Schedule Line" THEN
            "Usage Link" := TRUE
          ELSE
            "Usage Link" := FALSE;
        END ELSE BEGIN
          IF NOT "Schedule Line" THEN
            "Usage Link" := FALSE;
        END;

        JobUsageLink.SETRANGE("Job No.","Job No.");
        JobUsageLink.SETRANGE("Job Task No.","Job Task No.");
        JobUsageLink.SETRANGE("Line No.","Line No.");
        IF NOT JobUsageLink.ISEMPTY AND NOT "Usage Link" THEN
          ERROR(ControlUsageLinkErr,TABLECAPTION,FIELDCAPTION("Schedule Line"),FIELDCAPTION("Usage Link"));

        VALIDATE("Remaining Qty.",Quantity - "Qty. Posted");
        VALIDATE("Qty. to Transfer to Journal",Quantity - "Qty. Posted");
        UpdateRemainingCostsAndAmounts;

        UpdateQtyToTransfer;
        UpdateQtyToInvoice;
        */
    end;

    local procedure CalcLineAmount(Qty: Decimal): Decimal
    var
        TotalPrice: Decimal;
    begin
        /*InitRoundingPrecisions;
        TotalPrice := ROUND(Qty * "Unit Price",AmountRoundingPrecisionFCY);
        EXIT(TotalPrice - ROUND(TotalPrice * "Line Discount %" / 100,AmountRoundingPrecisionFCY));
        */
    end;

    procedure Overdue(): Boolean
    begin
        /*IF ("Planning Date" < WORKDATE) AND ("Remaining Qty." > 0) THEN
          EXIT(TRUE);
        EXIT(FALSE);
        */
    end;

    procedure SetBypassQtyValidation(Bypass: Boolean)
    begin
        //BypassQtyValidation := Bypass;
    end;

    local procedure UpdateReservation(CalledByFieldNo: Integer)
    var
        ReservationCheckDateConfl: Codeunit "Reservation-Check Date Confl.";
    begin
        /*IF (CurrFieldNo <> CalledByFieldNo) AND (CurrFieldNo <> 0) THEN
          EXIT;
        CASE CalledByFieldNo OF
          FIELDNO("Planning Date"),FIELDNO("Planned Delivery Date"):
            IF (xRec."Planning Date" <> "Planning Date") AND
               (Quantity <> 0) AND
               (Reserve <> Reserve::Never)
            THEN
              ReservationCheckDateConfl.JobPlanningLineCheck(Rec,TRUE);
          FIELDNO(Quantity):
            JobPlanningLineReserve.VerifyQuantity(Rec,xRec);
          FIELDNO("Usage Link"):
            IF (Type = Type::Item) AND "Usage Link" THEN BEGIN
              GetItem;
              IF Item.Reserve = Item.Reserve::Optional THEN BEGIN
                GetJob;
                Reserve := Job.Reserve
              END ELSE
                Reserve := Item.Reserve;
            END ELSE
              Reserve := Reserve::Never;
        END;
        JobPlanningLineReserve.VerifyChange(Rec,xRec);
        UpdatePlanned;
        */
    end;

    local procedure UpdateDescription()
    begin
        /*IF (xRec.Type = xRec.Type::Resource) AND (xRec."No." <> '') THEN BEGIN
          Res.GET(xRec."No.");
          IF Description = Res.Name THEN
            Description := '';
          IF "Description 2" = Res."Name 2" THEN
            "Description 2" := '';
        END;
        */
    end;

    procedure ShowReservation()
    var
        Reservation: Page Reservation;
    begin
        /*TESTFIELD(Type,Type::Item);
        TESTFIELD("No.");
        TESTFIELD(Reserve);
        TESTFIELD("Usage Link");
        Reservation.SetJobPlanningLine(Rec);
        Reservation.RUNMODAL;
        */
    end;

    procedure ShowReservationEntries(Modal: Boolean)
    var
        ReservEntry: Record "Reservation Entry";
        ReservEngineMgt: Codeunit "Reservation Engine Mgt.";
    begin
        /*TESTFIELD(Type,Type::Item);
        TESTFIELD("No.");
        ReservEngineMgt.InitFilterAndSortingLookupFor(ReservEntry,TRUE);
        JobPlanningLineReserve.FilterReservFor(ReservEntry,Rec);
        IF Modal THEN
          PAGE.RUNMODAL(PAGE::"Reservation Entries",ReservEntry)
        ELSE
          PAGE.RUN(PAGE::"Reservation Entries",ReservEntry);
        */
    end;

    procedure AutoReserve()
    var
        ReservMgt: Codeunit "Reservation Management";
        FullAutoReservation: Boolean;
        QtyToReserve: Decimal;
        QtyToReserveBase: Decimal;
    begin
        /*TESTFIELD(Type,Type::Item);
        TESTFIELD("No.");
        IF Reserve = Reserve::Never THEN
          FIELDERROR(Reserve);
        JobPlanningLineReserve.ReservQuantity(Rec,QtyToReserve,QtyToReserveBase);
        IF QtyToReserveBase <> 0 THEN BEGIN
          ReservMgt.SetJobPlanningLine(Rec);
          TESTFIELD("Planning Date");
          ReservMgt.AutoReserve(FullAutoReservation,'',"Planning Date",QtyToReserve,QtyToReserveBase);
          FIND;
          IF NOT FullAutoReservation THEN BEGIN
            COMMIT;
            IF CONFIRM(AutoReserveQst,TRUE) THEN BEGIN
              ShowReservation;
              FIND;
            END;
          END;
          UpdatePlanned;
        END;
        */
    end;

    procedure ShowTracking()
    var
        OrderTrackingForm: Page "Order Tracking";
    begin
        /*OrderTrackingForm.SetJobPlanningLine(Rec);
        OrderTrackingForm.RUNMODAL;
        */
    end;

    procedure ShowOrderPromisingLine()
    var
        OrderPromisingLine: Record "Order Promising Line";
        OrderPromisingLines: Page "Order Promising Lines";
    begin
        /*OrderPromisingLine.SETRANGE("Source Type",OrderPromisingLine."Source Type"::Job);
        OrderPromisingLine.SETRANGE("Source Type",OrderPromisingLine."Source Type"::Job);
        OrderPromisingLine.SETRANGE("Source ID","Job No.");
        OrderPromisingLine.SETRANGE("Source Line No.","Job Contract Entry No.");

        OrderPromisingLines.SetSourceType(OrderPromisingLine."Source Type"::Job);
        OrderPromisingLines.SETTABLEVIEW(OrderPromisingLine);
        OrderPromisingLines.RUNMODAL;*/
    end;

    procedure FilterLinesWithItemToPlan(var Item: Record Item)
    begin
        /*RESET;
        SETCURRENTKEY(Status,Type,"No.","Variant Code","Location Code","Planning Date");
        SETRANGE(Status,Status::Order);
        SETRANGE(Type,Type::Item);
        SETRANGE("No.",Item."No.");
        SETFILTER("Variant Code",Item.GETFILTER("Variant Filter"));
        SETFILTER("Location Code",Item.GETFILTER("Location Filter"));
        SETFILTER("Planning Date",Item.GETFILTER("Date Filter"));
        SETFILTER("Remaining Qty. (Base)",'<>0');
        */
    end;

    procedure FindLinesWithItemToPlan(var Item: Record Item): Boolean
    begin
        /*FilterLinesWithItemToPlan(Item);
        EXIT(FIND('-'));*/
    end;

    procedure LinesWithItemToPlanExist(var Item: Record Item): Boolean
    begin
        /*FilterLinesWithItemToPlan(Item);
        EXIT(NOT ISEMPTY);*/
    end;

    procedure DrillDownJobInvoices()
    var
        JobInvoices: Page "Job Invoices";
    begin
        /*JobInvoices.SetShowDetails(FALSE);
        JobInvoices.SetPrJobPlanningLine(Rec);
        JobInvoices.RUN;*/
    end;

    local procedure CheckRelatedJobPlanningLineInvoice()
    var
        JobPlanningLineInvoice: Record "Job Planning Line Invoice";
    begin
        /*JobPlanningLineInvoice.SETRANGE("Job No.","Job No.");
        JobPlanningLineInvoice.SETRANGE("Job Task No.","Job Task No.");
        JobPlanningLineInvoice.SETRANGE("Job Planning Line No.","Line No.");
        IF NOT JobPlanningLineInvoice.ISEMPTY THEN
          ERROR(NotPossibleJobPlanningLineErr);*/
    end;

    procedure RowID1(): Text[250]
    var
        ItemTrackingMgt: Codeunit "Item Tracking Management";
    begin
        /*EXIT(
          ItemTrackingMgt.ComposeRowID(DATABASE::"Job Planning Line",Status,
            "Job No.",'',0,"Job Contract Entry No."));*/
    end;

    procedure UpdatePlanned(): Boolean
    begin
        /*CALCFIELDS("Reserved Quantity");
        IF Planned = ("Reserved Quantity" = "Remaining Qty.") THEN
          EXIT(FALSE);
        Planned := NOT Planned;
        EXIT(TRUE);*/
    end;

    procedure ClearValues()
    begin
        /*VALIDATE("Remaining Qty.",0);
        "Remaining Total Cost" := 0;
        "Remaining Total Cost (LCY)" := 0;
        "Remaining Line Amount" := 0;
        "Remaining Line Amount (LCY)" := 0;
        VALIDATE("Qty. Posted",0);
        VALIDATE("Qty. to Transfer to Journal",0);
        "Posted Total Cost" := 0;
        "Posted Total Cost (LCY)" := 0;
        "Posted Line Amount" := 0;
        "Posted Line Amount (LCY)" := 0;
        */
    end;

    procedure InitFromJobPlanningLine(FromJobPlanningLine: Record "Job Planning Line"; NewQuantity: Decimal)
    var
        ToJobPlanningLine: Record "Job Planning Line";
        JobJnlManagement: Codeunit JobJnlManagement;
    begin
        /*ToJobPlanningLine := Rec;

        ToJobPlanningLine.INIT;
        ToJobPlanningLine.TRANSFERFIELDS(FromJobPlanningLine);
        ToJobPlanningLine."Line No." := GetNextJobLineNo(FromJobPlanningLine);
        ToJobPlanningLine.VALIDATE("Line Type","Line Type"::Billable);
        ToJobPlanningLine.ClearValues;
        ToJobPlanningLine."Job Contract Entry No." := JobJnlManagement.GetNextEntryNo;
        IF ToJobPlanningLine.Type <> ToJobPlanningLine.Type::Text THEN BEGIN
          ToJobPlanningLine.VALIDATE(Quantity,NewQuantity);
          ToJobPlanningLine.VALIDATE("Currency Code",FromJobPlanningLine."Currency Code");
          ToJobPlanningLine.VALIDATE("Currency Date",FromJobPlanningLine."Currency Date");
          ToJobPlanningLine.VALIDATE("Currency Factor",FromJobPlanningLine."Currency Factor");
          ToJobPlanningLine.VALIDATE("Unit Cost",FromJobPlanningLine."Unit Cost");
          ToJobPlanningLine.VALIDATE("Unit Price",FromJobPlanningLine."Unit Price");
        END;

        Rec := ToJobPlanningLine;
        */
    end;

    local procedure GetNextJobLineNo(FromJobPlanningLine: Record "Job Planning Line"): Integer
    var
        JobPlanningLine: Record "Job Planning Line";
    begin
        /*JobPlanningLine.SETRANGE("Job No.",FromJobPlanningLine."Job No.");
        JobPlanningLine.SETRANGE("Job Task No.",FromJobPlanningLine."Job Task No.");
        IF JobPlanningLine.FINDLAST THEN;
        EXIT(JobPlanningLine."Line No." + 10000);*/
    end;

    procedure IsNonInventoriableItem(): Boolean
    begin
        /*IF Type <> Type::Item THEN
          EXIT(FALSE);
        IF "No." = '' THEN
          EXIT(FALSE);
        GetItem;
        EXIT(Item.IsNonInventoriableType);/*/
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInitJobPlanningLine(var JobPlanningLine: Record "Job Planning Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterResourceFindCost(var JobPlanningLine: Record "Job Planning Line"; var ResourceCost: Record "Resource Cost")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetupNewLine(var JobPlanningLine: Record "Job Planning Line"; LastJobPlanningLine: Record "Job Planning Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterValidateModification(var JobPlanningLine: Record "Job Planning Line"; FieldChanged: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeRetrieveCostPrice(var JobPlanningLine: Record "Job Planning Line"; xJobPlanningLine: Record "Job Planning Line"; var ShouldRetrieveCostPrice: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdateAllAmounts(var JobPlanningLine: Record "Job Planning Line")
    begin
    end;

    trigger OnInsert()
    begin
        LOCKTABLE;
        GetJob;
        IF Job.Blocked = Job.Blocked::All THEN
          Job.TestBlocked;
        JobTask.GET("Job No.","Job Task No.");
        JobTask.TESTFIELD("Job Task Type",JobTask."Job Task Type"::Posting);
        InitJobPlanningLine;
        IF Quantity <> 0 THEN
          UpdateReservation(0);

        IF "Schedule Line" THEN
          Job.UpdateOverBudgetValue("Job No.",FALSE,"Total Cost (LCY)");
    end;

    trigger OnModify()
    begin
        "Last Date Modified" := TODAY;
        "User ID" := USERID;

        IF ((Quantity <> 0) OR (xRec.Quantity <> 0)) AND ItemExists(xRec."No.") THEN
          UpdateReservation(0);

        IF "Schedule Line" THEN
          Job.UpdateOverBudgetValue("Job No.",FALSE,"Total Cost (LCY)");
    end;

    trigger OnDelete()
    var
        JobUsageLink: Record "Job Usage Link";
    begin
        ValidateModification(TRUE);
        CheckRelatedJobPlanningLineInvoice;

        IF "Usage Link" THEN BEGIN
          JobUsageLink.SETRANGE("Job No.","Job No.");
          JobUsageLink.SETRANGE("Job Task No.","Job Task No.");
          JobUsageLink.SETRANGE("Line No.","Line No.");
          IF NOT JobUsageLink.ISEMPTY THEN
            ERROR(JobUsageLinkErr,TABLECAPTION);
        END;

        IF (Quantity <> 0) AND ItemExists("No.") THEN BEGIN
         // JobPlanningLineReserve.DeleteLine(Rec);
          CALCFIELDS("Reserved Qty. (Base)");
          TESTFIELD("Reserved Qty. (Base)",0);
        END;

        IF "Schedule Line" THEN
          Job.UpdateOverBudgetValue("Job No.",FALSE,"Total Cost (LCY)");
    end;

    trigger OnRename()
    begin
        //ERROR(RecordRenameErr,FIELDCAPTION("Job No."),FIELDCAPTION("Job Task No."),TABLECAPTION);
    end;
}

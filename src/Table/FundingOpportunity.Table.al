table 65021 "Funding Opportunity"
{
    LookupPageId = "Funding Opportunity List";
    DrillDownPageId = "Funding Opportunity List";

    fields
    {
        field(1; "Call No."; Code[30])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF "Call No." <> xRec."Call No." THEN BEGIN
                   GrantsSetup.GET;
                  NoSeriesMgt.TestManual( GrantsSetup."Grantor Nos");
                  "No. Series" := '';
                END;
            end;
        }
        field(2; "Organization ID"; Code[30])
        {
            TableRelation = Contact;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Contacts.RESET;
                Contacts.SETRANGE("No.","Organization ID");
                IF Contacts.FIND('-') THEN BEGIN
                  "Issuing Organization":=Contacts.Name;
                  END;
            end;
        }
        field(3; "Issuing Organization"; Code[200])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Call Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Call For Proposals,Call For Application,Call for Concept Notes,Call For Nominations,Expression of Interest';
            OptionMembers = "Call For Proposals","Call For Application","Call for Concept Notes","Call For Nominations","Expression of Interest";
        }
        field(5; "External Announcement No"; Code[150])
        {
            DataClassification = ToBeClassified;
            Description = 'e.g. website';
        }
        field(6; "Release Date"; Date)
        {
            DataClassification = ToBeClassified;
            Description = 'when the call was published';
        }
        field(7; "Opening Date"; Date)
        {
            Enabled = false;
            DataClassification = ToBeClassified;
            Description = 'Earliest submission date';
        }
        field(8; "Application Due Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Application date"; Date)
        {
            DataClassification = ToBeClassified;
            Description = 'changed from Earliest Start Date to  Application date';
        }
        field(10; "Expiration Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Home Page"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(12; Status; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Closed';
            OptionMembers = Open,Closed;
        }
        field(13; "No. Series"; Code[20])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
            Caption = 'No. Series';
            Editable = false;
        }
        field(14; "Document Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Created By"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Opportunity Amount"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                GetCurrency;
                IF "Currency Code" = '' THEN
                  "Opportunity Amount(LCY)" := "Opportunity Amount"
                ELSE
                   "Opportunity Amount(LCY)" := ROUND(
                      CurrExchRate.ExchangeAmtFCYToLCY(
                        "Posting Date","Currency Code",
                        "Opportunity Amount","Currency Factor"));
            end;
        }
        field(17; "Opportunity Amount(LCY)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Currency Code"; Code[100])
        {
            TableRelation = Currency;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF NOT (CurrFieldNo IN [0,FIELDNO("Posting Date")]) OR ("Currency Code" <> xRec."Currency Code") THEN
                  TESTFIELD(Status,Status::Open);
                IF (CurrFieldNo <> FIELDNO("Currency Code")) AND ("Currency Code" = xRec."Currency Code") THEN
                  UpdateCurrencyFactor
                ELSE
                  IF "Currency Code" <> xRec."Currency Code" THEN
                    UpdateCurrencyFactor
                  ELSE
                    IF "Currency Code" <> '' THEN BEGIN
                      UpdateCurrencyFactor;
                      IF "Currency Factor" <> xRec."Currency Factor" THEN
                        ConfirmUpdateCurrencyFactor;
                    END;
            end;
        }
        field(19; "Title Details"; Blob)
        {
            DataClassification = ToBeClassified;
        }
        field(20; Title; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(21; "Grantor No"; Code[50])
        {
            TableRelation = Customer where("Funding Class" = const(Grant));
            DataClassification = ToBeClassified;
        }
        field(22; "Posting Date"; Date)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                VALIDATE("Currency Code");
            end;
        }
        field(23; "Currency Factor"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF "Currency Factor" <> xRec."Currency Factor" THEN
                  UpdateSalesLinesByFieldNo(FIELDNO("Currency Factor"),FALSE);
            end;
        }
        field(24; "Opportunity Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Submitted,Received';
            OptionMembers = Open,Submitted,Received;
        }
        field(25; "Donor Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'External,Internal';
            OptionMembers = External,"Internal";
        }
        field(26; "Grant Type"; Code[10])
        {
            TableRelation = "Grant Types".Code;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF GrantTypes.GET("Grant Type") THEN BEGIN
                  IF (GrantTypes.Type=GrantTypes.Type::External) THEN BEGIN
                      "Grant Class":="Grant Class"::External;
                    END;

                    IF (GrantTypes.Type=GrantTypes.Type::"Internal") THEN BEGIN
                       "Grant Class":="Grant Class"::"Internal";
                    END;
                  END;
            end;
        }
        field(27; "Grant Class"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'External,Internal';
            OptionMembers = External,"Internal";
        }
        field(28; "Project Duration"; DateFormula)
        {
            DataClassification = ToBeClassified;
        }
        field(95; "Additional-Currency Posting"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Additional-Currency Posting';
            OptionCaption = 'None,Amount Only,Additional-Currency Amount Only';
            OptionMembers = None,"Amount Only","Additional-Currency Amount Only";
            Editable = false;
        }
        field(98; "FA Add.-Currency Factor"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'FA Add.-Currency Factor';
            DecimalPlaces = 0 : 15;
            MinValue = 0;
        }
    }
    keys
    {
        key(Key1; "Call No.")
        {
            Clustered = true;
        }
    }

    var
        GrantsSetup: Record "Grants Setup";
        NoSeriesMgt: Codeunit "No. Series";
        Contacts: Record Contact;
        CurrencyDate: Date;
        CurrExchRate: Record "Currency Exchange Rate";
        Confirmed: Boolean;
        HideValidationDialog: Boolean;
        MissingExchangeRatesQst: Label 'There are no exchange rates for currency %1 and date %2. Do you want to add them now? Otherwise, the last change you made will be reverted.';
        Text021: Label 'Do you want to update the exchange rate?';
        GrantTypes: Record "Grant Types";
        GLSetup: Record "General Ledger Setup";
        CurrencyCode: Code[10];
        Currency: Record Currency;
        GLSetupRead: Boolean;

    procedure SetWorkDescription(NewWorkDescription: Text)
    var
        TempBlob: Record "Missing Table 99008535" temporary;
    begin
        CLEAR("Title Details");
        IF NewWorkDescription = '' THEN
          EXIT;
        TempBlob.Blob := "Title Details";
        TempBlob.WriteAsText(NewWorkDescription,TEXTENCODING::Windows);
        "Title Details" := TempBlob.Blob;
        MODIFY;
    end;

    procedure GetWorkDescription(): Text
    var
        TempBlob: Record "Missing Table 99008535" temporary;
        CR: Text[1];
    begin
        CALCFIELDS("Title Details");
        IF NOT "Title Details".HASVALUE THEN
          EXIT('');
        CR[1] := 10;
        TempBlob.Blob := "Title Details";
        EXIT(TempBlob.ReadAsText(CR,TEXTENCODING::Windows));
    end;

    local procedure UpdateCurrencyFactor()
    var
        UpdateCurrencyExchangeRates: Codeunit "Update Currency Exchange Rates";
        Updated: Boolean;
    begin
        OnBeforeUpdateCurrencyFactor(Rec,Updated);
        IF Updated THEN
          EXIT;

        IF "Currency Code" <> '' THEN BEGIN
          IF "Posting Date" <> 0D THEN
            CurrencyDate := "Posting Date"
          ELSE
            CurrencyDate := WORKDATE;

          IF UpdateCurrencyExchangeRates.ExchangeRatesForCurrencyExist(CurrencyDate,"Currency Code") THEN BEGIN
            "Currency Factor" := CurrExchRate.ExchangeRate(CurrencyDate,"Currency Code");
            IF "Currency Code" <> xRec."Currency Code" THEN
              RecreateSalesLines(FIELDCAPTION("Currency Code"));
          END ELSE BEGIN
            IF CONFIRM(STRSUBSTNO(MissingExchangeRatesQst,"Currency Code",CurrencyDate)) THEN BEGIN
              COMMIT;
              UpdateCurrencyExchangeRates.OpenExchangeRatesPage("Currency Code");
              UpdateCurrencyFactor;
            END ELSE
              RevertCurrencyCodeAndPostingDate;
          END;
        END ELSE
          "Currency Factor" := 0;
    end;

    local procedure ConfirmUpdateCurrencyFactor()
    begin
        IF GetHideValidationDialog THEN
          Confirmed := TRUE
        ELSE
          Confirmed := CONFIRM(Text021,FALSE);
        IF Confirmed THEN
          VALIDATE("Currency Factor")
        ELSE
          "Currency Factor" := xRec."Currency Factor";
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdateCurrencyFactor(var SalesHeader: Record "Funding Opportunity"; var Updated: Boolean)
    begin
    end;

    local procedure RecreateSalesLines(ChangedFieldName: Text[100])
    var
        TempSalesLine: Record "Sales Line" temporary;
        ItemChargeAssgntSales: Record "Item Charge Assignment (Sales)";
        TempItemChargeAssgntSales: Record "Item Charge Assignment (Sales)" temporary;
        TempInteger: Record Integer temporary;
        TempATOLink: Record "Assemble-to-Order Link" temporary;
        ATOLink: Record "Assemble-to-Order Link";
        TransferExtendedText: Codeunit "Transfer Extended Text";
        ExtendedTextAdded: Boolean;
        ConfirmText: Text;
    begin
        /*IF SalesLinesExist THEN BEGIN
          IF GetHideValidationDialog OR NOT GUIALLOWED THEN
            Confirmed := TRUE
          ELSE BEGIN
            IF HasItemChargeAssignment THEN
              ConfirmText := ResetItemChargeAssignMsg
            ELSE
              ConfirmText := RecreateSalesLinesMsg;
            Confirmed := CONFIRM(ConfirmText,FALSE,ChangedFieldName);
          END;

          IF Confirmed THEN BEGIN
            SalesLine.LOCKTABLE;
            ItemChargeAssgntSales.LOCKTABLE;
            ReservEntry.LOCKTABLE;
            MODIFY;
            OnBeforeRecreateSalesLines(Rec);
            SalesLine.RESET;
            SalesLine.SETRANGE("Document Type","Document Type");
            SalesLine.SETRANGE("Document No.","No.");
            IF SalesLine.FINDSET THEN BEGIN
              TempReservEntry.DELETEALL;
              RecreateReservEntryReqLine(TempSalesLine,TempATOLink,ATOLink);
              TransferItemChargeAssgntSalesToTemp(ItemChargeAssgntSales,TempItemChargeAssgntSales);
              SalesLine.DELETEALL(TRUE);
              SalesLine.INIT;
              SalesLine."Line No." := 0;
              TempSalesLine.FINDSET;
              ExtendedTextAdded := FALSE;
              SalesLine.BlockDynamicTracking(TRUE);
              REPEAT
                IF TempSalesLine."Attached to Line No." = 0 THEN BEGIN
                  CreateSalesLine(TempSalesLine);
                  ExtendedTextAdded := FALSE;
                  OnAfterRecreateSalesLine(SalesLine,TempSalesLine);

                  IF SalesLine.Type = SalesLine.Type::Item THEN BEGIN
                    ClearItemAssgntSalesFilter(TempItemChargeAssgntSales);
                    TempItemChargeAssgntSales.SETRANGE("Applies-to Doc. Type",TempSalesLine."Document Type");
                    TempItemChargeAssgntSales.SETRANGE("Applies-to Doc. No.",TempSalesLine."Document No.");
                    TempItemChargeAssgntSales.SETRANGE("Applies-to Doc. Line No.",TempSalesLine."Line No.");
                    IF TempItemChargeAssgntSales.FINDSET THEN
                      REPEAT
                        IF NOT TempItemChargeAssgntSales.MARK THEN BEGIN
                          TempItemChargeAssgntSales."Applies-to Doc. Line No." := SalesLine."Line No.";
                          TempItemChargeAssgntSales.Description := SalesLine.Description;
                          TempItemChargeAssgntSales.MODIFY;
                          TempItemChargeAssgntSales.MARK(TRUE);
                        END;
                      UNTIL TempItemChargeAssgntSales.NEXT = 0;
                  END;
                  IF SalesLine.Type = SalesLine.Type::"Charge (Item)" THEN BEGIN
                    TempInteger.INIT;
                    TempInteger.Number := SalesLine."Line No.";
                    TempInteger.INSERT;
                  END;
                END ELSE
                  IF NOT ExtendedTextAdded THEN BEGIN
                    TransferExtendedText.SalesCheckIfAnyExtText(SalesLine,TRUE);
                    TransferExtendedText.InsertSalesExtText(SalesLine);
                    OnAfterTransferExtendedTextForSalesLineRecreation(SalesLine);

                    SalesLine.FINDLAST;
                    ExtendedTextAdded := TRUE;
                  END;
                CopyReservEntryFromTemp(TempSalesLine,SalesLine."Line No.");
                RecreateReqLine(TempSalesLine,SalesLine."Line No.",FALSE);
                SynchronizeForReservations(SalesLine,TempSalesLine);

                IF TempATOLink.AsmExistsForSalesLine(TempSalesLine) THEN BEGIN
                  ATOLink := TempATOLink;
                  ATOLink."Document Line No." := SalesLine."Line No.";
                  ATOLink.INSERT;
                  ATOLink.UpdateAsmFromSalesLineATOExist(SalesLine);
                  TempATOLink.DELETE;
                END;
              UNTIL TempSalesLine.NEXT = 0;

              ClearItemAssgntSalesFilter(TempItemChargeAssgntSales);
              TempSalesLine.SETRANGE(Type,SalesLine.Type::"Charge (Item)");
              CreateItemChargeAssgntSales(ItemChargeAssgntSales,TempItemChargeAssgntSales,TempSalesLine,TempInteger);
              TempSalesLine.SETRANGE(Type);
              TempSalesLine.DELETEALL;
              OnAfterDeleteAllTempSalesLines;
              ClearItemAssgntSalesFilter(TempItemChargeAssgntSales);
              TempItemChargeAssgntSales.DELETEALL;
            END;
          END ELSE
            ERROR(
              Text017,ChangedFieldName);
        END;

        SalesLine.BlockDynamicTracking(FALSE);
        */
    end;

    local procedure RevertCurrencyCodeAndPostingDate()
    begin
        "Currency Code" := xRec."Currency Code";
        "Posting Date" := xRec."Posting Date";
    end;

    procedure GetHideValidationDialog(): Boolean
    var
        IdentityManagement: Codeunit "Identity Management";
    begin
        EXIT(HideValidationDialog OR IdentityManagement.IsInvAppId);
    end;

    procedure UpdateSalesLinesByFieldNo(ChangedFieldNo: Integer; AskQuestion: Boolean)
    var
        "Field": Record "Field";
        JobTransferLine: Codeunit "Job Transfer Line";
        PermissionManager: Codeunit "Permission Manager";
        Question: Text[250];
        NotRunningOnSaaS: Boolean;
        IsHandled: Boolean;
    begin
        /*IF NOT SalesLinesExist THEN
          EXIT;

        IF NOT Field.GET(DATABASE::"Sales Header",ChangedFieldNo) THEN
          Field.GET(DATABASE::"Sales Line",ChangedFieldNo);

        NotRunningOnSaaS := TRUE;
        CASE ChangedFieldNo OF
          FIELDNO("Shipping Agent Code"),
          FIELDNO("Shipping Agent Service Code"):
            NotRunningOnSaaS := NOT PermissionManager.SoftwareAsAService;
        END;
        IF AskQuestion THEN BEGIN
          Question := STRSUBSTNO(Text031,Field."Field Caption");
          IF GUIALLOWED THEN
            IF NotRunningOnSaaS THEN
              IF DIALOG.CONFIRM(Question,TRUE) THEN
                CASE ChangedFieldNo OF
                  FIELDNO("Shipment Date"),
                  FIELDNO("Shipping Agent Code"),
                  FIELDNO("Shipping Agent Service Code"),
                  FIELDNO("Shipping Time"),
                  FIELDNO("Requested Delivery Date"),
                  FIELDNO("Promised Delivery Date"),
                  FIELDNO("Outbound Whse. Handling Time"):
                    ConfirmResvDateConflict;
                END
              ELSE
                EXIT
            ELSE
              ConfirmResvDateConflict;
        END;

        SalesLine.LOCKTABLE;
        MODIFY;

        SalesLine.RESET;
        SalesLine.SETRANGE("Document Type","Document Type");
        SalesLine.SETRANGE("Document No.","No.");
        IF SalesLine.FINDSET THEN
          REPEAT
            OnBeforeSalesLineByChangedFieldNo(SalesHeader,SalesLine,ChangedFieldNo,IsHandled);
            IF NOT IsHandled THEN
              CASE ChangedFieldNo OF
                FIELDNO("Shipment Date"):
                  IF SalesLine."No." <> '' THEN
                    SalesLine.VALIDATE("Shipment Date","Shipment Date");
                FIELDNO("Currency Factor"):
                  IF SalesLine.Type <> SalesLine.Type::" " THEN BEGIN
                    SalesLine.VALIDATE("Unit Price");
                    SalesLine.VALIDATE("Unit Cost (LCY)");
                    IF SalesLine."Job No." <> '' THEN
                      JobTransferLine.FromSalesHeaderToPlanningLine(SalesLine,"Currency Factor");
                  END;
                FIELDNO("Transaction Type"):
                  SalesLine.VALIDATE("Transaction Type","Transaction Type");
                FIELDNO("Transport Method"):
                  SalesLine.VALIDATE("Transport Method","Transport Method");
                FIELDNO("Exit Point"):
                  SalesLine.VALIDATE("Exit Point","Exit Point");
                FIELDNO(Area):
                  SalesLine.VALIDATE(Area,Area);
                FIELDNO("Transaction Specification"):
                  SalesLine.VALIDATE("Transaction Specification","Transaction Specification");
                FIELDNO("Shipping Agent Code"):
                  SalesLine.VALIDATE("Shipping Agent Code","Shipping Agent Code");
                FIELDNO("Shipping Agent Service Code"):
                  IF SalesLine."No." <> '' THEN
                    SalesLine.VALIDATE("Shipping Agent Service Code","Shipping Agent Service Code");
                FIELDNO("Shipping Time"):
                  IF SalesLine."No." <> '' THEN
                    SalesLine.VALIDATE("Shipping Time","Shipping Time");
                FIELDNO("Prepayment %"):
                  IF SalesLine."No." <> '' THEN
                    SalesLine.VALIDATE("Prepayment %","Prepayment %");
                FIELDNO("Requested Delivery Date"):
                  IF SalesLine."No." <> '' THEN
                    SalesLine.VALIDATE("Requested Delivery Date","Requested Delivery Date");
                FIELDNO("Promised Delivery Date"):
                  IF SalesLine."No." <> '' THEN
                    SalesLine.VALIDATE("Promised Delivery Date","Promised Delivery Date");
                FIELDNO("Outbound Whse. Handling Time"):
                  IF SalesLine."No." <> '' THEN
                    SalesLine.VALIDATE("Outbound Whse. Handling Time","Outbound Whse. Handling Time");
                SalesLine.FIELDNO("Deferral Code"):
                  IF SalesLine."No." <> '' THEN
                    SalesLine.VALIDATE("Deferral Code");
                ELSE
                  OnUpdateSalesLineByChangedFieldName(Rec,SalesLine,Field."Field Caption");
              END;
            SalesLineReserve.AssignForPlanning(SalesLine);
            SalesLine.MODIFY(TRUE);
          UNTIL SalesLine.NEXT = 0;
          */
    end;

    local procedure GetCurrency()
    begin
        IF "Additional-Currency Posting" =
           "Additional-Currency Posting"::"Additional-Currency Amount Only"
        THEN BEGIN
          IF GLSetup."Additional Reporting Currency" = '' THEN
            ReadGLSetup;
          CurrencyCode := GLSetup."Additional Reporting Currency";
        END ELSE
          CurrencyCode := "Currency Code";

        IF CurrencyCode = '' THEN BEGIN
          CLEAR(Currency);
          Currency.InitRoundingPrecision
        END ELSE
          IF CurrencyCode <> Currency.Code THEN BEGIN
            Currency.GET(CurrencyCode);
            Currency.TESTFIELD("Amount Rounding Precision");
          END;
    end;

    local procedure ReadGLSetup()
    begin
        IF NOT GLSetupRead THEN BEGIN
          GLSetup.GET;
          GLSetupRead := TRUE;
        END;
    end;

    trigger OnInsert()
    begin
        IF "Call No." = '' THEN BEGIN
          GrantsSetup.GET;
          GrantsSetup.TESTFIELD("Grantor Nos");
          if "Call No." = '' then begin
              "No. Series" := GrantsSetup."Grantor Nos";
              if NoSeriesMgt.AreRelated(GrantsSetup."Grantor Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "Call No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(GrantsSetup."Grantor Nos");
        END;

        "Document Date":=TODAY;
        "Created By":=USERID;
    end;
}

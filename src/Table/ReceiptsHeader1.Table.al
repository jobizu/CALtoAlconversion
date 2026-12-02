table 56007 "Receipts Header1"
{

    fields
    {
        field(1; "No."; Code[20])
        {

            trigger OnValidate()
            begin
                //GLSetup.GET;
                /*
                IF "No."<>xRec."No." THEN BEGIN
                  NoSeriesMgt.TestManual(GLSetup."Receipt Nos");
                  END;

                */

                IF "No."<>xRec."No." THEN
                NoSeriesMgt.TestManual(CashMgt."Receipt Nos");
            end;
        }
        field(2; Date; Date)
        {
        }
        field(3; "Pay Mode"; Code[20])
        {
            TableRelation = "Pay Mode";
        }
        field(4; "Cheque No"; Code[20])
        {
        }
        field(5; "Cheque Date"; Date)
        {
        }
        field(6; Amount; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Receipt Lines1".Amount where("Receipt No." = field("No.")));
        }
        field(7; "Amount(LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Receipt Lines1"."Amount LCY" where("Receipt No." = field("No.")));
            Editable = false;

            trigger OnValidate()
            begin
                IF Amount <> 0 THEN
                "Amount(LCY)":=Amount/"Conversion Rate";
            end;
        }
        field(8; "Bank Code"; Code[20])
        {
            TableRelation = "Bank Account";
        }
        field(9; "Received From"; Text[70])
        {
        }
        field(10; "On Behalf Of"; Text[70])
        {
        }
        field(11; Cashier; Code[50])
        {
        }
        field(12; Posted; Boolean)
        {
        }
        field(13; "Posted Date"; Date)
        {
        }
        field(14; "Posted Time"; Time)
        {
        }
        field(15; "Posted By"; Code[30])
        {
        }
        field(16; "No. Series"; Code[20])
        {
            TableRelation = "No. Series";
        }
        field(17; "Currency Code"; Code[20])
        {
            TableRelation = Currency;

            trigger OnValidate()
            begin
                IF "Currency Code"<>'' THEN BEGIN
                IF NOT (CurrFieldNo IN [0,FIELDNO("Posting Date")]) OR ("Currency Code" <> xRec."Currency Code") THEN
                  //TestStatusOpen;
                IF (CurrFieldNo <> FIELDNO("Currency Code")) AND ("Currency Code" = xRec."Currency Code") THEN
                  UpdateCurrencyFactor
                ELSE
                  IF "Currency Code" <> xRec."Currency Code" THEN
                    UpdateCurrencyFactor
                  ELSE
                    IF "Currency Code" <> '' THEN BEGIN
                      UpdateCurrencyFactor;
                      IF "Conversion Rate" <> xRec."Conversion Rate" THEN
                        ConfirmUpdateCurrencyFactor;
                    END;
                VALIDATE("Amount(LCY)");
                END;
            end;
        }
        field(18; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            CaptionClass = '1,1,1';
        }
        field(19; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            CaptionClass = '1,1,2';
        }
        field(20; Status; Option)
        {
            OptionCaption = 'Open,Pending Approval,Pending Prepayment,Released,,,Closed';
            OptionMembers = Open,"Pending Approval","Pending Prepayment",Released," ","  ",Closed;
        }
        field(21; "Fully Allocated"; Boolean)
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Petty Cash Lines"."Fully Allocated" where("Receipt No." = field("No.")));
        }
        field(22; "Allocated Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Petty Cash Lines"."Cash Receipt Amount" where("Receipt No." = field("No.")));
        }
        field(23; "Fully Allocated Imprest"; Boolean)
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Imprest Lines"."Fully Allocated" where("Receipt No." = field("No.")));
        }
        field(24; "Depot Name"; Text[150])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(25; "Department Name"; Text[100])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(26; "Being Payment of"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(27; "Payment Reference"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(28; ID; Code[15])
        {
            DataClassification = ToBeClassified;
        }
        field(29; "Tel No"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(80; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = "Payment Voucher","Petty Cash",Imprest,"Imprest Surrender","Bank Transfer",Surrender,"Staff Claims";
        }
        field(480; "Dimension Set ID"; Integer)
        {
            TableRelation = "Dimension Set Entry";
            DataClassification = ToBeClassified;
            Caption = 'Dimension Set ID';
            Editable = false;
        }
        field(481; "Posting Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(482; "Reason for Reversing"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(483; Reversed; Boolean)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(484; "Reversed By"; Code[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(485; "Date Reversed"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(486; "Time Reversed"; Time)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(487; "Shortcut Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1), Blocked = const(false));
            DataClassification = ToBeClassified;
            Caption = 'Shortcut Dimension 1 Code';
            CaptionClass = '1,2,1';

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(1,"Shortcut Dimension 1 Code");
            end;
        }
        field(488; "Shortcut Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2), Blocked = const(false));
            DataClassification = ToBeClassified;
            Caption = 'Shortcut Dimension 2 Code';
            CaptionClass = '1,2,2';

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(2,"Shortcut Dimension 2 Code");
            end;
        }
        field(489; "Direct Income Voucher"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(490; "Expense Account"; Code[20])
        {
            TableRelation = "G/L Account"."No.";
            DataClassification = ToBeClassified;
        }
        field(491; "Conversion Rate"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(492; Select; Boolean)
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
    }

    var
        NoSeriesMgt: Codeunit "No. Series";
        GLSetup: Record "General Ledger Setup";
        CashMgt: Record "Cash Management Setup";
        DimMgt: Codeunit DimensionManagement;
        Text051: Label 'You may have changed a dimension.\\Do you want to update the lines?';
        PurchLine: Record "Receipt Lines1";
        CurrencyDate: Date;
        CurrExchRate: Record "Currency Exchange Rate";
        MissingExchangeRatesQst: Label 'There are no exchange rates for currency %1 and date %2. Do you want to add them now? Otherwise, the last change you made will be reverted.';
        Confirmed: Boolean;
        Text022: Label 'Are you sure you want to update the currency';

    procedure CreateDim(Type1: Integer; No1: Code[20]; Type2: Integer; No2: Code[20]; Type3: Integer; No3: Code[20]; Type4: Integer; No4: Code[20])
    var
        SourceCodeSetup: Record "Source Code Setup";
        TableID: array[10] of Integer;
        No: array[10] of Code[20];
        OldDimSetID: Integer;
        DefaultDimSource: List of [Dictionary of [Integer, Code[20]]];
        i: Integer;
    begin
        SourceCodeSetup.GET;
        TableID[1] := Type1;
        No[1] := No1;
        TableID[2] := Type2;
        No[2] := No2;
        TableID[3] := Type3;
        No[3] := No3;
        TableID[4] := Type4;
        No[4] := No4;
        OnAfterCreateDimTableIDs(Rec,CurrFieldNo,TableID,No);

        FOR i := 1 TO 4 DO
          DimMgt.AddDimSource(DefaultDimSource,TableID[i],No[i]);
        "Shortcut Dimension 1 Code" := '';
        "Shortcut Dimension 2 Code" := '';
        OldDimSetID := "Dimension Set ID";
        "Dimension Set ID" :=
          DimMgt.GetRecDefaultDimID(
            Rec,CurrFieldNo,DefaultDimSource,SourceCodeSetup.Purchases,"Shortcut Dimension 1 Code","Shortcut Dimension 2 Code",0,0);

        IF (OldDimSetID <> "Dimension Set ID") AND PurchLinesExist THEN BEGIN
          MODIFY;
          UpdateAllLineDim("Dimension Set ID",OldDimSetID);
        END;
    end;

    procedure ValidateShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    var
        OldDimSetID: Integer;
    begin
        OldDimSetID := "Dimension Set ID";
        DimMgt.ValidateShortcutDimValues(FieldNumber,ShortcutDimCode,"Dimension Set ID");
        IF "No." <> '' THEN
          MODIFY;

        IF OldDimSetID <> "Dimension Set ID" THEN BEGIN
          MODIFY;
          IF PurchLinesExist THEN
            UpdateAllLineDim("Dimension Set ID",OldDimSetID);
        END;
    end;

    procedure ShowDocDim()
    var
        OldDimSetID: Integer;
    begin
        OldDimSetID := "Dimension Set ID";
        "Dimension Set ID" :=
          DimMgt.EditDimensionSet(
            "Dimension Set ID",STRSUBSTNO('%1 %2',"Document Type","No."),
            "Shortcut Dimension 1 Code","Shortcut Dimension 2 Code");

        IF OldDimSetID <> "Dimension Set ID" THEN BEGIN
          MODIFY;
          IF PurchLinesExist THEN
            UpdateAllLineDim("Dimension Set ID",OldDimSetID);
        END;
    end;

    local procedure UpdateAllLineDim(NewParentDimSetID: Integer; OldParentDimSetID: Integer)
    var
        NewDimSetID: Integer;
        ReceivedShippedItemLineDimChangeConfirmed: Boolean;
    begin
        // Update all lines with changed dimensions.

        IF NewParentDimSetID = OldParentDimSetID THEN
          EXIT;
        IF NOT CONFIRM(Text051) THEN
          EXIT;

        PurchLine.RESET;
        //PurchLine.SETRANGE("Document Type","Document Type");
        PurchLine.SETRANGE("Receipt No.","No.");
        PurchLine.LOCKTABLE;
        IF PurchLine.FIND('-') THEN
          REPEAT
            NewDimSetID := DimMgt.GetDeltaDimSetID(PurchLine."Dimension Set ID",NewParentDimSetID,OldParentDimSetID);
            IF PurchLine."Dimension Set ID" <> NewDimSetID THEN BEGIN
              PurchLine."Dimension Set ID" := NewDimSetID;


              DimMgt.UpdateGlobalDimFromDimSetID(
                PurchLine."Dimension Set ID",PurchLine."Shortcut Dimension 1 Code",PurchLine."Shortcut Dimension 2 Code");
              PurchLine.MODIFY;
            END;
          UNTIL PurchLine.NEXT = 0;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateDimTableIDs(var ReceiptHeader: Record "Receipts Header1"; FieldNo: Integer; var TableID: array[10] of Integer; var No: array[10] of Code[20])
    begin
    end;

    procedure PurchLinesExist(): Boolean
    begin
        PurchLine.RESET;
        //PurchLine.SETRANGE("Document Type","Document Type");
        PurchLine.SETRANGE("Receipt No.","No.");
        EXIT(PurchLine.FINDFIRST);
    end;

    procedure UpdateCurrencyFactor()
    var
        UpdateCurrencyExchangeRates: Codeunit "Update Currency Exchange Rates";
        ConfirmManagement: Codeunit "Confirm Management";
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
            "Conversion Rate" := CurrExchRate.ExchangeRate(CurrencyDate,"Currency Code");

          END ELSE BEGIN
            IF ConfirmManagement.GetResponseOrDefault(
                 STRSUBSTNO(MissingExchangeRatesQst,"Currency Code",CurrencyDate),TRUE)
            THEN BEGIN
              UpdateCurrencyExchangeRates.OpenExchangeRatesPage("Currency Code");
              UpdateCurrencyFactor;
            END ELSE
              RevertCurrencyCodeAndPostingDate;
          END;
        END ELSE
          "Conversion Rate" := 0;

        OnAfterUpdateCurrencyFactor(Rec,GetHideValidationDialog);
    end;

    local procedure ConfirmUpdateCurrencyFactor(): Boolean
    begin
        IF GetHideValidationDialog OR NOT GUIALLOWED THEN
          Confirmed := TRUE
        ELSE
          Confirmed := CONFIRM(Text022,FALSE);
        IF Confirmed THEN
          VALIDATE("Conversion Rate")
        ELSE
          "Conversion Rate" := xRec."Conversion Rate";
        EXIT(Confirmed);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdateCurrencyFactor(var ReceiptHeader: Record "Receipts Header1"; var Updated: Boolean)
    begin
    end;

    local procedure RevertCurrencyCodeAndPostingDate()
    begin
        "Currency Code" := xRec."Currency Code";
        "Posting Date" := xRec."Posting Date";
        MODIFY;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterUpdateCurrencyFactor(var ReceiptHeader: Record "Receipts Header1"; HideValidationDialog: Boolean)
    begin
    end;

    procedure GetHideValidationDialog(): Boolean
    begin
        //EXIT(HideValidationDialog);
    end;

    procedure SetHideValidationDialog(NewHideValidationDialog: Boolean)
    begin
        //HideValidationDialog := NewHideValidationDialog;
    end;

    trigger OnInsert()
    begin

        //No. series
        IF "No." = '' THEN BEGIN
          CashMgt.GET;
          CashMgt.TESTFIELD(CashMgt."Receipt Nos");
          if "No." = '' then begin
              "No. Series" := CashMgt."Receipt Nos";
              if NoSeriesMgt.AreRelated(CashMgt."Receipt Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(CashMgt."Receipt Nos");
        END;
        //insert today's date as default
        Date:=TODAY;
        Cashier:=USERID;
    end;
}

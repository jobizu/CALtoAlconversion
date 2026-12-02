table 56000 Payments1
{
    // BC29: Page 'Missing Page 56000' is missing
    // LookupPageId = "Missing Page 56000";
    // BC29: Page 'Missing Page 56000' is missing
    // DrillDownPageId = "Missing Page 56000";

    fields
    {
        field(1; "No."; Code[20])
        {
            NotBlank = false;

            trigger OnValidate()
            begin

                IF "Payment Type"="Payment Type"::"Payment Voucher" THEN BEGIN
                  IF "No."<>xRec."No." THEN
                      NoSeriesMgt.TestManual(GLSetup."PV Nos");
                  END;

                IF "Payment Type"="Payment Type"::"Imprest Requisitioning" THEN BEGIN
                  IF "No."<>xRec."No." THEN
                      NoSeriesMgt.TestManual(GLSetup."Imprest Nos");

                 END;

                IF "Payment Type"="Payment Type"::"Petty Cash" THEN BEGIN
                  IF "No."<>xRec."No." THEN
                      NoSeriesMgt.TestManual(GLSetup."Petty Cash Nos");
                 END;
            end;
        }
        field(2; Date; Date)
        {

            trigger OnValidate()
            begin

                CASE "Payment Type" OF
                 "Payment Type"::"Imprest Requisitioning":
                   BEGIN
                    //Get the Imprest Deadline Date
                    IF NOT CashMgt.GET THEN
                     ERROR(Text000);
                     CashMgt.TESTFIELD("Imprest Due Date");
                      IF Date<>0D THEN
                       "Imprest Deadline":=CALCDATE(CashMgt."Imprest Due Date",Date);
                   END;
                END;
            end;
        }
        field(3; Type; Code[20])
        {
        }
        field(4; "Pay Mode"; Code[20])
        {
            TableRelation = "Pay Mode1";
        }
        field(5; "Cheque No"; Code[20])
        {

            trigger OnValidate()
            begin
                IF "Cheque No"<>'' THEN BEGIN
                PV.RESET;
                PV.SETRANGE(PV."Cheque No","Cheque No");
                IF PV.FIND('-') THEN BEGIN
                IF PV."No." <> "No." THEN
                   ERROR('Cheque No. already exists');
                END;
                END;
            end;
        }
        field(6; "Cheque Date"; Date)
        {
        }
        field(7; "Bank Code"; Code[20])
        {
        }
        field(8; Payee; Text[100])
        {
        }
        field(9; "On behalf of"; Text[100])
        {
        }
        field(10; Cashier; Code[20])
        {
        }
        field(11; Posted; Boolean)
        {
        }
        field(12; "Posted By"; Code[20])
        {
        }
        field(13; "Posted Date"; Date)
        {
        }
        field(14; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            CaptionClass = '1,1,1';
        }
        field(15; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            CaptionClass = '1,1,2';
        }
        field(16; "Time Posted"; Time)
        {
        }
        field(17; "Total Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("PV Lines1"."Net Amount" where(No = field("No.")));
            Editable = false;
        }
        field(18; "Paying Bank Account"; Code[20])
        {
            TableRelation = if ("Payment Type" = const("Payment Voucher")) "Bank Account" where(Test = const('0')) else if ("Payment Type" = const(Imprest)) "Bank Account" where(Test = filter('0' | '1')) else if ("Payment Type" = const("Petty Cash")) "Bank Account" where(Test = const('1'));
        }
        field(19; Status; Option)
        {
            OptionCaption = 'Open,Pending Approval,Pending Prepayment,Released,Rejected,,Closed';
            OptionMembers = Open,"Pending Approval","Pending Prepayment",Released,Rejected," ",Closed;
            Editable = false;
        }
        field(20; "Payment Type"; Option)
        {
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order,None,Payment Voucher,Imprest,Staff Claim,Imprest Surrender,Petty Cash,Imprest Requisitioning';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",None,"Payment Voucher",Imprest,"Staff Claim","Imprest Surrender","Petty Cash","Imprest Requisitioning";
        }
        field(21; Currency; Code[20])
        {
            TableRelation = Currency.Code;
        }
        field(22; "No. Series"; Code[20])
        {
        }
        field(23; "Account Type"; Option)
        {
            OptionCaption = 'G/L Account,Customer,Vendor,Bank Account,Fixed Asset';
            OptionMembers = "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset";
            Editable = false;
        }
        field(24; "Account No."; Code[20])
        {

            trigger OnLookup()
            begin

                CASE "Account Type" OF
                 "Account Type"::"G/L Account":
                  BEGIN
                   IF PAGE.RUNMODAL(18,GLAccount)=ACTION::LookupOK THEN BEGIN
                     "Account No.":=GLAccount."No.";
                     "Account Name":=GLAccount.Name;
                   END;
                  END;
                 "Account Type"::Customer:
                  BEGIN
                   IF PAGE.RUNMODAL(22,Customer)=ACTION::LookupOK THEN BEGIN
                     "Account No.":=Customer."No.";
                     "Account Name":=Customer.Name;
                      Payee:=Customer.Name;
                   END;
                  END;
                  "Account Type"::Vendor:
                  BEGIN
                   IF PAGE.RUNMODAL(27,Vendor)=ACTION::LookupOK THEN BEGIN
                    "Account No.":=Vendor."No.";
                    "Account Name":=Vendor.Name;
                     Payee:=Vendor.Name;
                   END;
                  END;
                  "Account Type"::"Bank Account":
                  BEGIN
                   IF "Payment Type"="Payment Type"::"Petty Cash" THEN BEGIN
                   Bank.SETRANGE(Bank.Type,Bank.Type::"Petty Cash");
                   IF PAGE.RUNMODAL(371,Bank)=ACTION::LookupOK THEN BEGIN
                     "Account No.":=Bank."No.";
                     "Account Name":=Bank.Name;
                   END;
                  END ELSE BEGIN
                   IF PAGE.RUNMODAL(371,Bank)=ACTION::LookupOK THEN BEGIN
                     "Account No.":=Bank."No.";
                     "Account Name":=Bank.Name;
                   END;
                   END;
                   END;
                  "Account Type"::"Fixed Asset":
                  BEGIN
                   IF PAGE.RUNMODAL(5601,FixedAsset)=ACTION::LookupOK THEN BEGIN
                     "Account No.":=FixedAsset."No.";
                     "Account Name":=FixedAsset.Description;
                   END;
                  END;
                 END;
            end;
        }
        field(25; "Account Name"; Text[70])
        {
        }
        field(26; "Imprest Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Imprest Lines1".Amount where(No = field("No.")));
            Editable = false;
        }
        field(27; Surrendered; Boolean)
        {
        }
        field(28; "Applies- To Doc No."; Code[20])
        {

            trigger OnLookup()
            begin


                CASE "Account Type" OF
                  "Account Type"::Customer:

                   BEGIN
                        CustLedger.RESET;
                        CustLedger.SETCURRENTKEY(CustLedger."Customer No.",Open,"Document No.");
                        CustLedger.SETRANGE(CustLedger."Customer No.","Account No.");
                        CustLedger.SETRANGE(Open,TRUE);
                        CustLedger.CALCFIELDS(CustLedger.Amount);
                       IF PAGE.RUNMODAL(25,CustLedger) = ACTION::LookupOK THEN BEGIN

                        "Applies- To Doc No.":=CustLedger."Document No.";

                       END;

                      END;
                   END;
            end;
        }
        field(29; "Petty Cash Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Petty Cash Lines1".Amount where(No = field("No.")));
            Editable = false;
        }
        field(30; "Original Document"; Option)
        {
            OptionCaption = ',Imprest,Staff Claim';
            OptionMembers = " ",Imprest,"Staff Claim";
        }
        field(31; "PV Creation DateTime"; DateTime)
        {
        }
        field(32; "PV Creator ID"; Code[20])
        {
        }
        field(33; "Remaining Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Imprest Lines1"."Remaining Amount" where(No = field("No.")));
        }
        field(34; "Receipt Created"; Boolean)
        {
        }
        field(35; "Imprest Deadline"; Date)
        {
            Editable = false;
        }
        field(36; "Imprest Surrender Date"; Date)
        {
            Editable = false;
        }
        field(37; "Date Filter"; Date)
        {
            FieldClass = FlowFilter;
            Caption = 'Date Filter';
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
        GLSetup: Record "Cash Management  Setup";
        NoSeriesMgt: Codeunit "No. Series";
        GLAccount: Record "G/L Account";
        Customer: Record Customer;
        Vendor: Record Vendor;
        Bank: Record "Bank Account";
        FixedAsset: Record "Fixed Asset";
        Amt: Integer;
        CustLedger: Record "Cust. Ledger Entry";
        CustLedger1: Record "Cust. Ledger Entry";
        UserSetup: Record "User Setup";
        PV: Record Payments1;
        CashMgt: Record "Cash Management  Setup";
        Text000: Label 'Cash management setup does not exist';

    trigger OnInsert()
    begin
        GLSetup.GET();
        IF "Payment Type"="Payment Type"::"Payment Voucher" THEN BEGIN
          GLSetup.TESTFIELD(GLSetup."PV Nos");
          IF "No."='' THEN
          if "No." = '' then begin
              "No. Series" := GLSetup."PV Nos";
              if NoSeriesMgt.AreRelated(GLSetup."PV Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(GLSetup."PV Nos");
        END;
        IF "Payment Type"="Payment Type"::"Imprest Requisitioning" THEN BEGIN
          GLSetup.TESTFIELD(GLSetup."Imprest Nos");
          IF "No."='' THEN
          if "No." = '' then begin
              "No. Series" := GLSetup."Imprest Nos";
              if NoSeriesMgt.AreRelated(GLSetup."Imprest Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(GLSetup."Imprest Nos");
           //Assign Customer Account
            IF UserSetup.GET(USERID) THEN BEGIN
               UserSetup.TESTFIELD("Shortcut Dimension 3 Code");
             IF Customer.GET(UserSetup."Shortcut Dimension 3 Code") THEN BEGIN
                "Account No.":=Customer."No.";
                "Account Name":=Customer.Name;
                END
                ELSE
                ERROR('Create an Imprest A/C for Employee No. %1 under the Employee Card\Please contact system Administrator',
                        UserSetup."Shortcut Dimension 3 Code");
               END;
        END;
        IF "Payment Type"="Payment Type"::"Petty Cash" THEN BEGIN
            GLSetup.TESTFIELD(GLSetup."Petty Cash Nos");
            IF "No."='' THEN
            if "No." = '' then begin
                "No. Series" := GLSetup."Petty Cash Nos";
                if NoSeriesMgt.AreRelated(GLSetup."Petty Cash Nos", xRec."No. Series") then
                    "No. Series" := xRec."No. Series";
                "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
            end else
                NoSeriesMgt.TestManual(GLSetup."Petty Cash Nos");
        END;
    end;

    trigger OnDelete()
    begin
        TESTFIELD(Posted,FALSE);
    end;

    trigger OnRename()
    begin
        TESTFIELD(Posted,FALSE);
    end;
}

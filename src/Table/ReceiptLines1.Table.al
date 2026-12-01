table 56008 "Receipt Lines1"
{

    fields
    {
        field(1; "Line No"; Integer)
        {
            AutoIncrement = true;
        }
        field(2; "Receipt No."; Code[30])
        {
            TableRelation = "Receipts Header1"."No.";
        }
        field(3; "Account Type"; Option)
        {
            OptionCaption = 'G/L Account,Customer,Vendor,Bank Account,Fixed Asset,IC Partner,Employee';
            OptionMembers = "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Employee;
        }
        field(4; "Account No."; Code[30])
        {
            TableRelation = if ("Account Type" = const("G/L Account")) "G/L Account" else if ("Account Type" = const(Customer)) Customer else if ("Account Type" = const(Vendor)) Vendor else if ("Account Type" = const("Fixed Asset")) "Fixed Asset" else if ("Account Type" = const("Bank Account")) "Bank Account" else if ("Account Type" = const(Employee)) Employee;

            trigger OnValidate()
            begin

                CASE "Account Type" OF
                 "Account Type"::"G/L Account":
                  BEGIN
                   IF GLAccount.GET("Account No.") THEN
                      "Account Name":=GLAccount.Name;
                  END;
                  "Account Type"::Customer:
                  BEGIN
                  IF Cust.GET("Account No.") THEN
                     "Account Name":=Cust.Name;
                  //based on the customer posting group,update the Income account
                  PostingGroup:=Cust."Customer Posting Group";
                  DirectVoucherSetup.RESET;
                  DirectVoucherSetup.SETRANGE("Customer Posting Group",PostingGroup);
                      IF DirectVoucherSetup.FINDSET THEN BEGIN
                          ReceiptHeader.RESET;
                          ReceiptHeader.SETRANGE("No.","Receipt No.");
                          IF ReceiptHeader.FINDSET THEN BEGIN
                              ReceiptHeader."Expense Account":=DirectVoucherSetup."Income Account";
                              ReceiptHeader.MODIFY();
                          END;
                      END ELSE BEGIN
                        ReceiptHeader.RESET;
                         ReceiptHeader.SETRANGE("No.","Receipt No.");
                          IF ReceiptHeader.FINDSET THEN BEGIN
                              ReceiptHeader."Expense Account":='';
                              ReceiptHeader.MODIFY();
                              END;
                          END;

                 END;
                  "Account Type"::Vendor:
                  BEGIN
                   IF Vendor.GET("Account No.") THEN
                      "Account Name":=Vendor.Name;
                   END;
                   "Account Type"::Employee:
                  BEGIN
                   IF Emp.GET("Account No.") THEN
                      "Account Name":=Emp.FullName;
                   END;
                 END;
            end;
        }
        field(5; "Account Name"; Text[70])
        {
        }
        field(6; Description; Text[70])
        {
        }
        field(7; "VAT Code"; Code[30])
        {
            TableRelation = "VAT Product Posting Group";
        }
        field(8; "W/Tax Code"; Code[30])
        {
            TableRelation = "VAT Product Posting Group";
        }
        field(9; "VAT Amount"; Decimal)
        {
        }
        field(10; "W/Tax Amount"; Decimal)
        {
        }
        field(11; Amount; Decimal)
        {

            trigger OnValidate()
            begin
                VALIDATE("Currency Code");
            end;
        }
        field(12; "Net Amount"; Decimal)
        {
        }
        field(13; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            CaptionClass = '1,1,1';
        }
        field(14; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            CaptionClass = '1,1,2';
        }
        field(15; "Amount LCY"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Net Amount LCY"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(17; "Conversion Rate"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Currency Code"; Code[10])
        {
            TableRelation = Currency;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                ReceiptHeader.RESET;
                ReceiptHeader.SETRANGE("No.","Receipt No.");
                IF ReceiptHeader.FINDSET THEN BEGIN
                IF "Currency Code"<>'' THEN BEGIN
                    CurrExchRate.RESET;
                    CurrExchRate.SETRANGE("Currency Code",ReceiptHeader."Currency Code");
                    CurrExchRate.SETRANGE("Starting Date",0D,TODAY);
                    IF CurrExchRate.FIND('+') THEN BEGIN
                     "Conversion Rate":=CurrExchRate."Relational Exch. Rate Amount";
                      END;
                     END;
                     END;
                IF "Conversion Rate" <> 0 THEN
                "Amount LCY":=Amount*"Conversion Rate"
                ELSE
                  "Amount LCY":=Amount;
            end;
        }
        field(25; "Dimension Set ID"; Integer)
        {
            Enabled = false;
            TableRelation = "Dimension Set Entry";
            DataClassification = ToBeClassified;
            Caption = 'Dimension Set ID';
            Editable = false;
        }
        field(94; "Shortcut Dimension 3 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3));
            CaptionClass = '1,2,3';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(3,"Shortcut Dimension 3 Code");
            end;
        }
        field(95; "Applies to ID"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(482; "Applies to Doc. No"; Code[20])
        {
            DataClassification = ToBeClassified;

            trigger OnLookup()
            begin
                TESTFIELD(Description);
                "Applies to Doc. No":='';
                  Amt:=0;
                 // VATAmount:=0;
                 //"W/TAmount":=0;

                CASE "Account Type" OF
                "Account Type"::Customer:
                BEGIN
                 CustLedger.RESET;
                 CustLedger.SETCURRENTKEY(CustLedger."Customer No.",Open,"Document No.");
                 CustLedger.SETRANGE(CustLedger."Customer No.","Account No.");
                 CustLedger.SETRANGE(Open,TRUE);
                 CustLedger.CALCFIELDS(CustLedger.Amount);//25
                 IF PAGE.RUNMODAL(25,CustLedger) = ACTION::LookupOK THEN BEGIN

                IF CustLedger."Applies-to ID"<>'' THEN BEGIN
                 CustLedger1.RESET;
                 CustLedger1.SETCURRENTKEY(CustLedger1."Customer No.",Open,"Applies-to ID");
                 CustLedger1.SETRANGE(CustLedger1."Customer No.","Account No.");
                 CustLedger1.SETRANGE(Open,TRUE);
                 CustLedger1.SETRANGE("Applies-to ID",CustLedger."Applies-to ID");
                 IF CustLedger1.FIND('-') THEN
                 BEGIN
                   REPEAT
                     CustLedger1.CALCFIELDS(CustLedger1.Amount);
                     Amt:=Amt+ABS(CustLedger1.Amount);
                   UNTIL CustLedger1.NEXT=0;
                 END;

                IF Amt<>Amt THEN
                 //ERROR('Amount is not equal to the amount applied on the application PAGE');
                 IF "Gross Amount"=0 THEN
                 "Gross Amount":=Amt;
                 VALIDATE("Gross Amount");
                 "Applies to Doc. No":=CustLedger."Document No.";
                 //Insert VAT where applicable
                VATEntry.RESET;
                VATEntry.SETRANGE("Transaction No.",VendLedger."Transaction No.");
                 IF VATEntry.FIND('-') THEN
                   "VAT Code":=VATEntry."VAT Prod. Posting Group";
                //

                END ELSE BEGIN
                IF "Gross Amount"<>ABS(CustLedger.Amount) THEN
                CustLedger.CALCFIELDS(CustLedger."Remaining Amount");
                 IF "Gross Amount"=0 THEN
                "Gross Amount":=ABS(CustLedger."Remaining Amount");
                VALIDATE("Gross Amount");
                "Applies to Doc. No":=CustLedger."Document No.";
                //"External Document No.":=CustLedger."External Document No.";
                 //Insert VAT where applicable
                VATEntry.RESET;
                VATEntry.SETRANGE("Transaction No.",VendLedger."Transaction No.");
                 IF VATEntry.FIND('-') THEN
                   "VAT Code":=VATEntry."VAT Prod. Posting Group";
                //

                END;
                END;
                VALIDATE("Gross Amount");
                END;
                END;

                //end
                /*
                //employees
                CASE "Account Type" OF
                "Account Type"::Employee:
                BEGIN

                 Employee1.RESET;
                 Employee1.SETCURRENTKEY("Employee No.",Open,"Document No.");
                 Employee1.SETRANGE("Employee No.","Account No.");
                 Employee1.SETRANGE(Open,TRUE);
                 Employee1.CALCFIELDS(Employee1.Amount);
                 IF PAGE.RUNMODAL(5237,Employee1) = ACTION::LookupOK THEN BEGIN

                IF Employee1."Applies-to ID"<>'' THEN BEGIN

                 EmployeeDet.RESET;
                 EmployeeDet.SETCURRENTKEY("Employee No.","Applies-to ID",Open,Positive);
                 EmployeeDet.SETRANGE("Employee No.","Account No.");
                 EmployeeDet.SETRANGE(Open,TRUE);
                 EmployeeDet.SETRANGE("Applies-to ID",Employee1."Applies-to ID");
                 IF CustLedger1.FIND('-') THEN
                 BEGIN
                   REPEAT
                     EmployeeDet.CALCFIELDS(EmployeeDet.Amount);
                     Amt:=Amt+ABS(EmployeeDet.Amount);
                   UNTIL EmployeeDet.NEXT=0;
                 END;

                IF Amt<>Amt THEN
                 //ERROR('Amount is not equal to the amount applied on the application PAGE');
                 IF "Gross Amount"=0 THEN
                 "Gross Amount":=Amt;
                 VALIDATE("Gross Amount");
                 "Applies to Doc. No":=EmployeeDet."Document No.";

                END ELSE BEGIN
                IF "Gross Amount"<>ABS(EmployeeDet.Amount) THEN
                EmployeeDet.CALCFIELDS(EmployeeDet."Remaining Amount");
                 IF "Gross Amount"=0 THEN
                "Gross Amount":=ABS(EmployeeDet."Remaining Amount");
                //VALIDATE("Gross Amount");
                "Applies to Doc. No":=EmployeeDet."Document No.";
                //"External Document No.":=CustLedger."External Document No.";

                END;
                END;
                //VALIDATE("Gross Amount");
                END;
                END;
                */

                //employees
                CASE "Account Type" OF
                "Account Type"::Employee:
                BEGIN
                 Employee1.RESET;
                 Employee1.SETCURRENTKEY("Employee No.",Open,"Document No.");
                 Employee1.SETRANGE("Employee No.","Account No.");
                 Employee1.SETRANGE(Open,TRUE);
                 Employee1.CALCFIELDS(Employee1.Amount);
                 IF PAGE.RUNMODAL(5237,Employee1) = ACTION::LookupOK THEN BEGIN

                IF Employee1."Employee No." <> '' THEN BEGIN
                  //MESSAGE('in2');
                 EmployeeDet.RESET;
                 EmployeeDet.SETCURRENTKEY("Employee No.","Applies-to ID",Open,Positive);
                 EmployeeDet.SETRANGE("Employee No.","Account No.");
                 EmployeeDet.SETRANGE(Open,TRUE);
                 EmployeeDet.SETRANGE("Document No.",Employee1."Document No.");
                 IF EmployeeDet.FINDSET THEN
                 BEGIN
                   //REPEAT
                     EmployeeDet.CALCFIELDS(EmployeeDet."Remaining Amount");

                     //Amt:=ABS(EmployeeDet.Amount);
                     //Amount:=EmployeeDet."Remaining Amount";
                     //Amount := EmployeeDet."Remaining Amount";
                     "Gross Amount":=ABS(EmployeeDet."Remaining Amount");
                     Amount := ABS(EmployeeDet."Remaining Amount");
                     VALIDATE(Amount);
                     "Applies to Doc. No":=EmployeeDet."Document No.";
                     "Posting Group" := EmployeeDet."Employee Posting Group";
                   //UNTIL EmployeeDet.NEXT=0;
                 END;
                 /*
                IF Amt<>Amt THEN
                 //ERROR('Amount is not equal to the amount applied on the application PAGE');
                  //MESSAGE('in4');
                 IF "Gross Amount"=0 THEN
                 "Gross Amount":=Amt;
                 Amount := "Gross Amount";
                 //VALIDATE("Gross Amount");
                 "Applies to Doc. No":=EmployeeDet."Document No.";
                 */
                END ELSE BEGIN
                /*IF "Gross Amount"<>ABS(EmployeeDet.Amount) THEN
                EmployeeDet.CALCFIELDS(EmployeeDet."Remaining Amount");
                 IF "Gross Amount"=0 THEN
                 EmployeeDet.CALCFIELDS(EmployeeDet.Amount);
                "Gross Amount":=Amt;//ABS(EmployeeDet."Remaining Amount");
                Amount := "Gross Amount";
                //VALIDATE("Gross Amount");
                "Applies to Doc. No":=EmployeeDet."Document No.";
                //"External Document No.":=CustLedger."External Document No.";
                //MESSAGE('in5%1 no%2',"Gross Amount","Applies to Doc. No");*/
                END;
                END;
                //VALIDATE("Gross Amount");
                END;
                END;
            end;
        }
        field(483; "Gross Amount"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                TESTFIELD(Description);
                VATAmount:=0;
                "W/Tax Amount":=0;

                "VAT Amount":=0;
                "W/Tax Amount":=0;

                /*
                CSetup.GET;
                CSetup.TESTFIELD("Rounding Precision");
                IF CSetup."Rounding Type"=CSetup."Rounding Type"::Up THEN
                   Direction:='>'
                 ELSE IF CSetup."Rounding Type"=CSetup."Rounding Type"::Nearest THEN
                   Direction:='='
                 ELSE IF CSetup."Rounding Type"=CSetup."Rounding Type"::Down THEN
                   Direction:='<';
                */

                CASE "Account Type" OF

                "Account Type"::Customer:
                 BEGIN
                  IF "VAT Code"<>'' THEN BEGIN
                    IF Customer.GET("Account No.") THEN
                      IF VATSetup.GET(Customer."VAT Bus. Posting Group","VAT Code") THEN BEGIN
                         VATAmount:=ROUND(("Gross Amount"/(1+VATSetup."VAT %"/100)*VATSetup."VAT %"/100),CSetup."Rounding Precision",Direction);
                        IF VATSetup."VAT %"<>0 THEN BEGIN
                           NetAmount:="Gross Amount"-VATAmount;
                           "VAT Amount":=VATAmount;
                           IF CSetup."Post VAT" THEN//Check IF VAT is to be posted
                              Amount:="Gross Amount"-VATAmount
                              ELSE
                              Amount:="Gross Amount";
                          IF "W/Tax Code"<>'' THEN BEGIN
                           IF Customer.GET("Account No.") THEN
                            IF VATSetup.GET(Customer."VAT Bus. Posting Group","W/Tax Code") THEN BEGIN
                               "W/TAmount":=ROUND(NetAmount*VATSetup."VAT %"/100,CSetup."Rounding Precision",Direction);
                                "W/Tax Amount":="W/TAmount";
                                NetAmount:=NetAmount-"W/TAmount";
                             IF CSetup."Post VAT" THEN//Check IF VAT is to be posted
                                Amount:=NetAmount
                                ELSE
                                Amount:="Gross Amount"-"W/TAmount";
                             END;
                           END;
                           END ELSE BEGIN
                           Amount:="Gross Amount";
                           NetAmount:=Amount;
                          IF "W/Tax Code"<>'' THEN BEGIN
                           IF Customer.GET("Account No.") THEN
                            IF VATSetup.GET(Customer."VAT Bus. Posting Group","W/Tax Code") THEN BEGIN
                               "W/TAmount":=ROUND(NetAmount*VATSetup."VAT %"/100,CSetup."Rounding Precision",Direction);
                                "W/Tax Amount":="W/TAmount";
                                NetAmount:=NetAmount-"W/TAmount";
                              Amount:="Gross Amount"-"W/TAmount";
                             END;
                           END;
                         END;
                       END;
                    END
                  ELSE BEGIN
                  Amount:="Gross Amount";
                  NetAmount:=Amount;
                   IF "W/Tax Code"<>'' THEN BEGIN
                     IF Customer.GET("Account No.") THEN
                      IF VATSetup.GET(Customer."VAT Bus. Posting Group","W/Tax Code") THEN BEGIN
                          "W/TAmount":=ROUND(NetAmount*VATSetup."VAT %"/100,CSetup."Rounding Precision",Direction);
                          "W/Tax Amount":="W/TAmount";
                           NetAmount:=NetAmount-"W/TAmount";
                          Amount:="Gross Amount"-"W/TAmount";
                      END;
                    END;
                  END;
                END;
                END;

                VALIDATE(Amount);

                //ADD THE DIMENSIONS FROM THE POSTED INVOICES 29/11/2016
                PostedInvLines.RESET;
                PostedInvLines.SETRANGE(PostedInvLines."Document No.","Applies to Doc. No");
                //MESSAGE('in%1 Doc %2',"Applies-to ID","Applies to Doc. No");
                IF PostedInvLines.FIND('-') THEN
                BEGIN
                  "Dimension Set ID" := PostedInvLines."Dimension Set ID";

                  ReceiptHeader.RESET;
                  ReceiptHeader.SETRANGE(ReceiptHeader."No.","Receipt No.");
                  IF ReceiptHeader.FIND('-') THEN
                  BEGIN
                    ReceiptHeader."Dimension Set ID" := "Dimension Set ID";
                    //ReceiptHeader."Bal Account No." := "Account No.";
                    //ReceiptHeader."Bal Account Type" := "Account Type";
                    ReceiptHeader."Received From" := "Account Name";
                    ReceiptHeader."On Behalf Of" := "Account Name";
                    ReceiptHeader.MODIFY;
                  END;
                END;

                //ADD THE APPLIED TO IN IN THE TABLE 21 29/11/2016
                /*
                CustLedger1.RESET;
                CustLedger1.SETRANGE(CustLedger1."Document No.","Applies to Doc. No");
                IF CustLedger1.FIND('-') THEN
                BEGIN
                  CustLedger1."Applies-to ID" := "Receipt No.";
                  CustLedger1."Applies-to Doc. Type" :=CustLedger1."Applies-to Doc. Type"::Invoice;
                  CustLedger1.MODIFY;
                END;
                */
            end;
        }
        field(69000; "Shortcut Dimension 1 Code"; Code[20])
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
        field(69001; "Shortcut Dimension 2 Code"; Code[20])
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
        field(69022; "Posting Group"; Code[20])
        {
            TableRelation = if ("Account Type" = const(Customer)) "Customer Posting Group" else if ("Account Type" = const(Vendor)) "Vendor Posting Group" else if ("Account Type" = const("Fixed Asset")) "FA Posting Group" else if ("Account Type" = const(Employee)) "Employee Posting Group";
            DataClassification = ToBeClassified;
            Caption = 'Posting Group';
        }
    }
    keys
    {
        key(Key1; "Receipt No.", "Line No")
        {
            Clustered = true;
        }
    }

    var
        GLAccount: Record "G/L Account";
        Cust: Record Customer;
        Vendor: Record Vendor;
        FixedAsset: Record "Fixed Asset";
        BankAccount: Record "Bank Account";
        Amt: Decimal;
        CustLedger: Record "Cust. Ledger Entry";
        CustLedger1: Record "Cust. Ledger Entry";
        VATAmount: Decimal;
        "W/TAmount": Decimal;
        VATSetup: Record "VAT Posting Setup";
        NetAmount: Decimal;
        VATEntry: Record "VAT Entry";
        CSetup: Record "Cash Management  Setup";
        Direction: Text[30];
        Customer: Record Customer;
        ApplyCustEntries: Page "Apply Customer Entries";
        PostedInvLines: Record "Sales Invoice Line";
        ReceiptHeader: Record "Receipts Header1";
        Currency: Record Currency;
        CurrExchRate: Record "Currency Exchange Rate";
        DimMgt: Codeunit DimensionManagement;
        DimValue: Record "Dimension Value";
        VendLedger: Record "Vendor Ledger Entry";
        VendLedger1: Record "Vendor Ledger Entry";
        Employee: Record Employee;
        Employee1: Record "Employee Ledger Entry";
        EmployeeDet: Record "Employee Ledger Entry";
        Emp: Record Employee;
        PostingGroup: Text;
        DirectVoucherSetup: Record "Direct Voucher Setup";

    procedure ValidateShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    begin
        DimMgt.ValidateShortcutDimValues(FieldNumber,ShortcutDimCode,"Dimension Set ID");
        //VerifyItemLineDim;
    end;

    procedure LookupShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    begin
        DimMgt.LookupDimValueCode(FieldNumber,ShortcutDimCode);
        ValidateShortcutDimCode(FieldNumber,ShortcutDimCode);
    end;

    procedure ShowShortcutDimCode(var ShortcutDimCode: array[8] of Code[20])
    begin
        DimMgt.GetShortcutDimensions("Dimension Set ID",ShortcutDimCode);
    end;
}

table 57006 "PV Lines"
{

    fields
    {
        field(1; No; Code[20])
        {
            TableRelation = Payments;
        }
        field(2; "Line No"; Integer)
        {
            AutoIncrement = true;
        }
        field(3; Date; Date)
        {
        }
        field(4; "Account Type"; Option)
        {
            OptionCaption = 'G/L Account,Customer,Vendor,Bank Account,Fixed Asset,IC Partner,Employee';
            OptionMembers = "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Employee;
        }
        field(5; "Account No"; Code[20])
        {
            TableRelation = if ("Account Type" = const("G/L Account")) "G/L Account" else if ("Account Type" = const("Fixed Asset")) "Fixed Asset" else if ("Account Type" = const(Customer)) Customer else if ("Account Type" = const("Bank Account")) "Bank Account" else if ("Account Type" = const(Vendor)) Vendor else if ("Account Type" = const(Employee)) Employee;
            Editable = true;

            trigger OnValidate()
            begin

                CASE "Account Type" OF
                 "Account Type"::"G/L Account":
                    BEGIN
                     GLAccount.GET("Account No");
                     GLAccount.TESTFIELD("Direct Posting",TRUE);
                     "Account Name":=GLAccount.Name;
                    END;
                 "Account Type"::Vendor:
                   BEGIN
                   IF Vendor.GET("Account No") THEN;
                    "Account Name":=Vendor.Name;
                   END;
                  "Account Type"::Customer:
                    BEGIN
                    IF Customer.GET("Account No") THEN;
                     "Account Name":=Customer.Name;
                    END;
                  "Account Type"::"Bank Account":
                     BEGIN
                       Bank.GET("Account No");
                       "Account Name":=Bank.Name;
                     END;
                  "Account Type"::"Fixed Asset":
                    BEGIN
                      FixedAsset.GET("Account No");
                      "Account Name":=FixedAsset.Description;
                    END;

                  "Account Type"::Employee:
                    BEGIN
                      Employee.GET("Account No");
                      "Account Name":=Employee."First Name"+' '+Employee."Middle Name"+' '+Employee."Last Name";
                    END;
                END;
                VALIDATE(Amount);

                //added on 23/05/17
                //add the payee and on behalf of to be the account name
                PVHeader.RESET;
                PVHeader.SETRANGE(PVHeader."No.",No);
                IF PVHeader.FIND('-') THEN
                BEGIN
                  PVHeader.Payee := "Account Name";
                  PVHeader."On behalf of" := "Account Name";
                  PVHeader.MODIFY;
                END;
            end;
        }
        field(6; "Account Name"; Text[100])
        {
        }
        field(7; Description; Text[150])
        {
        }
        field(8; Amount; Decimal)
        {
            Editable = true;

            trigger OnValidate()
            var
                GLAccount: Record "G/L Account";
                GenLedSetup: Record "General Ledger Setup";
                BudgetAmount: Decimal;
                Expenses: Decimal;
                BudgetAvailable: Decimal;
                Committments: Record "Committment Entries";
                CommittedAmount: Decimal;
                CommitmentEntries: Record "Committment Entries";
                PVHeader: Record Payments;
                TotalCommittedAmount: Decimal;
                EmployeePGroups: Record "Employee PGroups";
            begin
                GetPaymentHeader;

                PVHeader.RESET;
                PVHeader.SETRANGE(PVHeader."No.",No);
                IF PVHeader.FINDSET THEN BEGIN

                IF PVHeader."Currency Code" <> '' THEN BEGIN
                  PVHeader.TESTFIELD("Currency Factor");
                  GenLedSetup.GET;
                  CashMgt.GET;
                  "Amount (LCY)":=
                    ROUND(
                      CurrExchRate.ExchangeAmtFCYToLCY(
                        GetDate,PVHeader."Currency Code",
                        Amount,PVHeader."Currency Factor"),
                      GenLedSetup."Inv. Rounding Precision (LCY)");
                END ELSE
                "Amount (LCY)" :=PaymentRounding(Amount);
                END;
                CalculateTax();

                //get the committments
                IF "Applies to Doc. No" = '' THEN BEGIN
                   "Net Amount":=0;
                   //Amount:=0;
                //   "Vote Item" := '';
                "Available Funds":=0;
                 Commitments:=0;
                 "Actual to Date":=0;
                 "Vote Amount." := 0;
                END;
                VendorLedgerEntry.RESET;
                VendorLedgerEntry.SETRANGE("Document No.","Applies to Doc. No");
                VendorLedgerEntry.SETRANGE("Vendor No.","Account No");
                IF VendorLedgerEntry.FINDSET THEN BEGIN
                  IF VendorLedgerEntry."Document Type" = VendorLedgerEntry."Document Type"::" " THEN BEGIN

                             //get committments

                              bcommitments.SETRANGE("Account No.","Vote Item");
                              bcommitments.SETRANGE("Budget Name",CashMgt."Current Budget");
                              IF bcommitments.FINDSET THEN
                                BEGIN
                                bcommitments.CALCFIELDS("Commited Amount Orders","Commited Amount PRN","Commited Amount Imprest");
                                Commitments:=(bcommitments."Committment Amount"+bcommitments."Commited Amount Orders"+bcommitments."Commited Amount PRN"+bcommitments."Commited Amount Imprest");
                                END;
                            //get the budget
                            IF CSetups.GET THEN BEGIN
                              GLBudgetEntry.RESET;
                            GLBudgetEntry.SETRANGE("G/L Account No.","Vote Item");
                            GLBudgetEntry.SETRANGE("Budget Name",CSetups."Current Budget");
                            GLBudgetEntry.CALCSUMS(GLBudgetEntry.Amount);
                            "Vote Amount." := GLBudgetEntry.Amount;
                            "Vote Amount":=GLBudgetEntry.Amount;
                             END;
                           //get the actual
                            CSetups.GET;
                            gEntry.SETRANGE("G/L Account No.","Vote Item");
                            gEntry.SETFILTER(gEntry."Posting Date",'%1..%2',CSetups."Current Budget Start Date",CSetups."Current Budget End Date");
                             IF gEntry.FINDSET THEN
                               BEGIN
                                 REPEAT
                                 actualAmount:=actualAmount+ABS(gEntry.Amount);
                                 UNTIL gEntry.NEXT=0;
                               END;
                               "Actual to Date":=actualAmount;
                           Commitments:=Amount;
                           "Available Funds":="Vote Amount."-"Actual to Date";

                          END;
                          //when document type is defined
                          IF VendorLedgerEntry."Document Type" = VendorLedgerEntry."Document Type"::Invoice THEN BEGIN
                                  pInvoice.SETRANGE("Document No.","Applies to Doc. No");
                                  pInvoice.SETRANGE("Buy-from Vendor No.","Account No");
                                  IF pInvoice.FINDSET THEN
                                  BEGIN
                                  IF pInvoice.Type=pInvoice.Type::"G/L Account" THEN  BEGIN
                                    "Vote Item":=pInvoice."No.";
                                  END;
                                  IF pInvoice.Type=pInvoice.Type::"Fixed Asset" THEN  BEGIN
                                    FixedAsset.GET(pInvoice."No.");
                                    FixedAsset.RESET;
                                    FixedAsset.SETRANGE("No.",pInvoice."No.");
                                    IF FixedAsset.FINDSET THEN BEGIN
                                    FixedAsset.CALCFIELDS(FixedAsset."Vote Item");
                                    "Vote Item":=FixedAsset."Vote Item";
                                    END;
                                  END;
                                  IF pInvoice.Type=pInvoice.Type::Item THEN  BEGIN
                                    IF Item.GET(pInvoice."No.") THEN BEGIN
                                      GeneralPostingSetup.RESET;
                                      GeneralPostingSetup.SETRANGE("Gen. Prod. Posting Group",Item."Gen. Prod. Posting Group");
                                      IF GeneralPostingSetup.FINDFIRST THEN BEGIN
                                        "Vote Item":=GeneralPostingSetup."Purch. Account";
                                        END ;
                                        END;

                                  END;
                                  END;
                             //get committments

                              bcommitments.SETRANGE("Account No.","Vote Item");
                              bcommitments.SETRANGE("Budget Name",CashMgt."Current Budget");
                              IF bcommitments.FINDSET THEN
                                BEGIN
                                bcommitments.CALCFIELDS("Commited Amount Orders","Commited Amount PRN","Commited Amount Imprest");
                                CommitAmnt:=(bcommitments."Committment Amount"+bcommitments."Commited Amount Orders"+bcommitments."Commited Amount PRN"+bcommitments."Commited Amount Imprest");
                                END;
                            //get the budget
                            IF CSetups.GET THEN BEGIN
                              GLBudgetEntry.RESET;
                            GLBudgetEntry.SETRANGE("G/L Account No.","Vote Item");
                            GLBudgetEntry.SETRANGE("Budget Name",CSetups."Current Budget");
                            GLBudgetEntry.CALCSUMS(GLBudgetEntry.Amount);
                            "Vote Amount." := GLBudgetEntry.Amount;
                             END;
                           //get the actual
                            CSetups.GET;
                            gEntry.SETRANGE("G/L Account No.","Vote Item");
                            gEntry.SETFILTER(gEntry."Posting Date",'%1..%2',CSetups."Current Budget Start Date",CSetups."Current Budget End Date");
                             IF gEntry.FINDSET THEN
                               BEGIN
                                 REPEAT
                                 actualAmount:=actualAmount+ABS(gEntry.Amount);
                                 UNTIL gEntry.NEXT=0;
                               END;
                               "Actual to Date":=actualAmount;
                           Commitments:=Amount;
                           "Available Funds":="Vote Amount."-"Actual to Date";

                          END;
                      END;

                 /*CASE "Account Type" OF
                  "Account Type"::Employee:
                    BEGIN
                  Commitments:=0;
                bcommitments.RESET;
                bcommitments.SETRANGE("Account No.","Vote Item");
                IF bcommitments.FINDSET THEN
                BEGIN
                bcommitments.CALCFIELDS("Commited Amount Orders","Commited Amount PRN","Commited Amount Imprest");
                Commitments:=(bcommitments."Commited Amount Orders"+bcommitments."Commited Amount PRN"+bcommitments."Commited Amount Imprest"+bcommitments."Committment Amount"+Amount);

                END;
                MESSAGE('Commitements %1',FORMAT(Commitments));

                //Get The Vote Amount

                  CSetups.GET();
                  VoteAmount:=0;
                  GLBudgetEntry.RESET;
                  GLBudgetEntry.SETCURRENTKEY("G/L Account No.","Budget Name");
                  GLBudgetEntry.SETRANGE(GLBudgetEntry."G/L Account No.","Vote Item");
                  GLBudgetEntry.SETRANGE(GLBudgetEntry."Budget Name",CSetups."Current Budget");
                  IF GLBudgetEntry.FINDSET THEN BEGIN
                  REPEAT
                    VoteAmount := VoteAmount+GLBudgetEntry.Amount;
                  UNTIL GLBudgetEntry.NEXT=0;

                  MESSAGE('Vote Amount %1',FORMAT(VoteAmount));
                  END;
                  "Vote Amount":=VoteAmount;



                  actualAmount:=0;
                  cSetup.GET;
                  gEntry.RESET;
                  gEntry.SETRANGE(gEntry."G/L Account No.","Vote Item");
                  gEntry.SETFILTER(gEntry."Posting Date",'%1..%2',CashMgt."Current Budget Start Date",CashMgt."Current Budget End Date");
                  IF gEntry.FINDSET THEN
                  BEGIN
                    REPEAT
                      actualAmount:=actualAmount+ABS(gEntry.Amount);
                    UNTIL gEntry.NEXT=0;
                   END;
                  MESSAGE('Actual Amount %1',FORMAT(actualAmount));
                  "Actual to Date":=actualAmount;
                  Commitments := Commitments + Amount;
                  // "Available Funds":="Vote Amount"-actualAmount-Commitments;
                  "Available Funds":="Vote Amount"-ABS("Actual to Date");

                END;
                  */
            end;
        }
        field(9; Posted; Boolean)
        {
            Editable = false;
        }
        field(10; "Posted Date"; Date)
        {
        }
        field(11; "Posted Time"; Time)
        {
        }
        field(12; "Shortcut Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            CaptionClass = '1,1,1';

            trigger OnValidate()
            begin

                ValidateShortcutDimCode(1,"Shortcut Dimension 1 Code");
            end;
        }
        field(13; "Shortcut Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            CaptionClass = '1,1,2';

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(2,"Shortcut Dimension 2 Code");
            end;
        }
        field(14; "Applies to Doc. No"; Code[20])
        {

            trigger OnValidate()
            begin
                VALIDATE(Amount);
            end;

            trigger OnLookup()
            var
                Vendor: Record Vendor;
                EmployeePGroups: Record "Employee PGroups";
            begin
                //Machira
                "Applies to Doc. No" :='';
                 // VATAmount:=0;
                 //"W/TAmount":=0;
                 Amnt:=0;
                CASE "Account Type" OF
                "Account Type"::Customer:
                BEGIN
                 CustLedger.RESET;
                 CustLedger.SETCURRENTKEY(CustLedger."Customer No.",Open,"Document No.");
                 CustLedger.SETRANGE(CustLedger."Customer No.","Account No");
                 CustLedger.SETRANGE(Open,TRUE);
                 CustLedger.CALCFIELDS(CustLedger.Amount);
                IF PAGE.RUNMODAL(25,CustLedger) = ACTION::LookupOK THEN BEGIN

                IF CustLedger."Applies-to ID"<>'' THEN BEGIN
                 CustLedger1.RESET;
                 CustLedger1.SETCURRENTKEY(CustLedger1."Customer No.",Open,"Applies-to ID");
                 CustLedger1.SETRANGE(CustLedger1."Customer No.","Account No");
                 CustLedger1.SETRANGE(Open,TRUE);
                 CustLedger1.SETRANGE("Applies-to ID",CustLedger."Applies-to ID");
                 IF CustLedger1.FIND('-') THEN BEGIN
                   REPEAT
                     CustLedger1.CALCFIELDS(CustLedger1.Amount);
                     Amnt:=Amnt+ABS(CustLedger1.Amount);
                   UNTIL CustLedger1.NEXT=0;
                  END;

                IF Amnt<>Amnt THEN
                 //ERROR('Amount is not equal to the amount applied on the application PAGE');
                 IF Amount =0 THEN
                 Amount:=Amnt;
                 VALIDATE(Amount);
                 "Applies to Doc. No":=CustLedger."Document No.";
                 //Insert VAT where applicable
                //VATEntry.RESET;
                //VATEntry.SETRANGE("Transaction No.",VendLedger."Transaction No.");
                 //IF VATEntry.FIND('-') THEN
                   //"VAT Code":=VATEntry."VAT Prod. Posting Group";
                //

                END ELSE BEGIN
                IF Amount<>ABS(CustLedger.Amount) THEN
                CustLedger.CALCFIELDS(CustLedger."Remaining Amount");
                 IF Amount=0 THEN
                Amount:=ABS(CustLedger."Remaining Amount");
                VALIDATE(Amount);
                "Applies to Doc. No":=CustLedger."Document No.";
                //"External Document No.":=CustLedger."External Document No.";
                 //Insert VAT where applicable
                /*
                VATEntry.RESET;
                VATEntry.SETRANGE("Transaction No.",VendLedger."Transaction No.");
                 IF VATEntry.FIND('-') THEN
                   "VAT Code":=VATEntry."VAT Prod. Posting Group";
                */

                END;
                END;
                VALIDATE(Amount);
                END;

                "Account Type"::Vendor:
                BEGIN
                 //CHECK IF VENDOR PAYROLL
                 CSetups.GET;
                  Vendor.RESET;
                  Vendor.SETRANGE("No.","Account No");
                  IF Vendor.FINDFIRST THEN BEGIN
                    IF Vendor."Vendor Type"=Vendor."Vendor Type"::Payroll THEN
                      BEGIN
                        EmployeePGroups.RESET;
                        EmployeePGroups.SETRANGE("G/L Account",Vendor."No.");
                        IF EmployeePGroups.FINDFIRST THEN  BEGIN

                        "Vote Item":=EmployeePGroups."Vote Item";
                        VALIDATE("Vote Item");
                      END;
                      END;END;
                 VendLedger.RESET;
                 VendLedger.SETCURRENTKEY(VendLedger."Vendor No.",Open,"Document No.");
                 VendLedger.SETRANGE(VendLedger."Vendor No.","Account No");
                 VendLedger.SETRANGE(Open,TRUE);
                 VendLedger.CALCFIELDS("Remaining Amount");
                 VendLedger.CALCFIELDS("Remaining Amt. (LCY)");
                IF PAGE.RUNMODAL(29,VendLedger) = ACTION::LookupOK THEN BEGIN

                IF VendLedger."Applies-to ID"<>'' THEN BEGIN
                 VendLedger1.RESET;
                 VendLedger1.SETCURRENTKEY(VendLedger1."Vendor No.",Open,"Applies-to ID");
                 VendLedger1.SETRANGE(VendLedger1."Vendor No.","Account No");
                 VendLedger1.SETRANGE(Open,TRUE);
                 VendLedger1.SETRANGE(VendLedger1."Applies-to ID",VendLedger."Applies-to ID");
                 IF VendLedger1.FIND('-') THEN BEGIN
                   REPEAT
                     VendLedger1.CALCFIELDS(VendLedger1."Remaining Amount");
                     VendLedger1.CALCFIELDS("Remaining Amt. (LCY)");
                     //NetAmount:=NetAmount+ABS(VendLedger1."Remaining Amount");

                   UNTIL VendLedger1.NEXT=0;
                  END;



                IF Amount<>Amount THEN
                 //ERROR('Amount is not equal to the amount applied on the application form');
                  IF Amount=0 THEN
                 "Amount (LCY)":="Amount (LCY)";

                 VALIDATE(Amount);
                "Applies to Doc. No":=VendLedger."Document No.";
                 //"External Document No.":=VendLedger."External Document No.";

                 //Insert VAT where applicable
                 /*
                VATEntry.RESET;
                VATEntry.SETRANGE("Transaction No.",VendLedger."Transaction No.");
                 IF VATEntry.FIND('-') THEN
                   "VAT Code":=VATEntry."VAT Prod. Posting Group";
                //
                */
                END ELSE BEGIN
                IF Amount<>ABS(VendLedger."Remaining Amount") THEN
                VendLedger.CALCFIELDS(VendLedger."Remaining Amount");
                VendLedger.CALCFIELDS(VendLedger."Remaining Amt. (LCY)");
                 IF Amount=0 THEN
                 BEGIN
                   IF "Currency Code" = '' THEN
                   BEGIN
                    Amount:=ABS(VendLedger."Remaining Amt. (LCY)");
                   END ELSE
                   BEGIN
                    Amount:=ABS(VendLedger."Remaining Amount");
                   END;
                  END;

                VALIDATE(Amount);
                "Applies to Doc. No":=VendLedger."Document No.";
                 //"External Document No.":=VendLedger."External Document No.";
                 "Dimension Set ID" := VendLedger."Dimension Set ID";//added 13/02/2017
                 VALIDATE("Dimension Set ID");
                 //MESSAGE('%1',"Dimension Set ID");

                 //Insert VAT where applicable
                 /*
                VATEntry.RESET;
                VATEntry.SETRANGE("Transaction No.",VendLedger."Transaction No.");
                 IF VATEntry.FIND('-') THEN
                   "VAT Code":=VATEntry."VAT Prod. Posting Group";
                //
                */
                END;
                END;
                //"Total Amount":=ABS(VendLedger."Remaining Amount");
                IF "Currency Code" = '' THEN
                BEGIN
                Amount:=ABS(VendLedger."Remaining Amt. (LCY)");
                END ELSE
                BEGIN
                Amount:=ABS(VendLedger."Remaining Amount");
                END;
                 //Insert VAT where applicable
                 /*
                VATEntry.RESET;
                VATEntry.SETRANGE("Transaction No.",VendLedger."Transaction No.");
                 IF VATEntry.FIND('-') THEN
                   "VAT Code":=VATEntry."VAT Prod. Posting Group";
                //
                */
                VALIDATE(Amount);
                END;
                END;
                //end Machira

                CASE "Account Type" OF
                "Account Type"::Employee:
                BEGIN
                CSetups.GET;
                  Employee.RESET;
                  Employee.SETRANGE(Employee."No.","Account No");
                  IF Employee.FINDFIRST THEN BEGIN
                        EmployeePGroups.RESET;
                        EmployeePGroups.SETRANGE(EmployeePGroups."Posting Group",Employee."Employee Posting Group");
                        IF EmployeePGroups.FINDFIRST THEN  BEGIN
                         "Vote Item":=EmployeePGroups."Vote Item";
                         VALIDATE("Vote Item");
                      END;
                      END;
                      END;
                      END;
            end;
        }
        field(15; "VAT Code"; Code[20])
        {
            TableRelation = "Tariff Codes1".Code where(Type = const(VAT));

            trigger OnValidate()
            begin
                //VALIDATE(Amount);
                 CalculateTax();
            end;
        }
        field(16; "W/Tax Code"; Code[20])
        {
            TableRelation = if ("Account Type" = const(Vendor)) "Tariff Codes1".Code where(Type = const("W/Tax"));

            trigger OnValidate()
            begin
                //VALIDATE(Amount);


                      CalculateTax();
            end;
        }
        field(17; "Retention Code1"; Code[20])
        {
            TableRelation = "VAT Product Posting Group";

            trigger OnValidate()
            begin

                CalculateTax();
            end;
        }
        field(18; "VAT Amount"; Decimal)
        {
        }
        field(19; "W/Tax Amount"; Decimal)
        {
            DecimalPlaces = 0 : 2;
        }
        field(20; "Retention Amount1"; Decimal)
        {

            trigger OnValidate()
            begin
                //VALIDATE(Amount)

                  // VALIDATE("Net Amount");
            end;
        }
        field(21; "Net Amount"; Decimal)
        {
            DecimalPlaces = 5 : 5;

            trigger OnValidate()
            begin
                "Net Amount":=ROUND(Amount-"W/Tax Amount"-"Proc. Levy 0.03% Amount"-"VAT Withheld Amount"-"Retention  Amount"-"Advance Recovery",0.1,'=');
                //"Net Amount":=(Amount-"W/Tax Amount"-"VAT Withheld Amount"-"Retention  Amount"-"Advance Recovery");
                "Remaining Amount":="Net Amount";
                "Amount Paid":=0.0;
            end;
        }
        field(22; "W/T VAT Code"; Code[20])
        {
            TableRelation = if ("Account Type" = const(Vendor)) "Tariff Codes1".Code where(Type = const("W/Tax"));

            trigger OnValidate()
            begin
                //VALIDATE(Amount);
            end;
        }
        field(23; "W/T VAT Amount"; Decimal)
        {
        }
        field(24; Type; Code[20])
        {
            TableRelation = "Receipts and Payment Types1".Code where(Type = filter(Payment));
            NotBlank = true;

            trigger OnValidate()
            var
                TarrifCode: Record "Tariff Codes1";
            begin
                "Account No":='';
                "Account Name":='';
                //Remarks:='';
                RecPayTypes.RESET;
                RecPayTypes.SETRANGE(RecPayTypes.Code,Type);
                RecPayTypes.SETRANGE(RecPayTypes.Type,RecPayTypes.Type::Payment);

                IF RecPayTypes.FIND('-') THEN
                  BEGIN
                    Grouping:=RecPayTypes."Default Grouping";
                //    "Require Surrender":=RecPayTypes."Pending Voucher";
                //    "Payment Reference":=RecPayTypes."Payment Reference";
                     "Budgetary Control A/C":=RecPayTypes."Direct Expense";

                    IF RecPayTypes."VAT Chargeable"=RecPayTypes."VAT Chargeable"::Yes THEN
                      BEGIN
                        "VAT Code":=RecPayTypes."VAT Code";
                        IF TarrifCode.GET("VAT Code") THEN
                          "VAT Rate":=TarrifCode.Percentage;
                      END;
                    IF RecPayTypes."Withholding Tax Chargeable"=RecPayTypes."Withholding Tax Chargeable"::Yes THEN
                      BEGIN
                       "W/Tax Code":=RecPayTypes."Withholding Tax Code";
                        IF TarrifCode.GET("W/Tax Code") THEN
                          "W/Tax Rate":=TarrifCode.Percentage;

                      END;

                     ////
                    IF RecPayTypes."VAT Chargeable"=RecPayTypes."VAT Chargeable"::Yes THEN
                      BEGIN
                       "VAT Withheld Code":=RecPayTypes."VAT Withheld Code";
                        IF TarrifCode.GET("VAT Withheld Code") THEN
                          "VAT Six % Rate":=TarrifCode.Percentage;
                      END;

                     ////


                    IF  RecPayTypes."Calculate Retention"=RecPayTypes."Calculate Retention"::Yes THEN
                      BEGIN
                        "Retention Code":=RecPayTypes."Retention Code";
                        IF TarrifCode.GET("Retention Code") THEN
                           "Retention Rate":=TarrifCode.Percentage;

                      END;

                  END;

                IF RecPayTypes.FIND('-') THEN
                  BEGIN
                    "Account Type":=RecPayTypes."Account Type";
                    VALIDATE("Account Type");
                    "Transaction Name":=RecPayTypes.Description;
                     "Budgetary Control A/C":=RecPayTypes."Direct Expense";
                      IF RecPayTypes."Account Type"=RecPayTypes."Account Type"::"G/L Account" THEN
                        BEGIN
                          RecPayTypes.TESTFIELD(RecPayTypes."G/L Account");
                          "Account No":=RecPayTypes."G/L Account";
                          VALIDATE("Account No");
                        END;

                //Banks
                IF RecPayTypes."Account Type"=RecPayTypes."Account Type"::"Bank Account" THEN
                  BEGIN
                    //"Account No":=RecPayTypes."Bank Account";
                     VALIDATE("Account No");
                  END;

                IF RecPayTypes."Account Type"=RecPayTypes."Account Type"::Customer THEN
                  BEGIN
                    "Account No":=RecPayTypes."Account no";
                    VALIDATE("Account No");
                    END;
                    END;
                PHead.RESET;
                PHead.SETRANGE(PHead."No.",No);
                IF PHead.FINDFIRST THEN
                  BEGIN
                    Date:=PHead.Date;
                  //  PHead.TESTFIELD("Responsibility Center");
                    /*
                    "Shortcut Dimension 1 Code":=PHead."Shortcut Dimension 1 Code";
                     VALIDATE("Shortcut Dimension 1 Code");
                    "Shortcut Dimension 2 Code":=PHead."Shortcut Dimension 2 Code";
                    VALIDATE("Shortcut Dimension 2 Code");
                    */
                    "Dimension Set ID":=PHead."Dimension Set ID";
                    //currency "Currency Code":=PHead."Currency Code";
                    //"Currency Factor":=PHead."Currency Factor";
                    "Payment Type":=PHead."Payment Type";
                  END;


                IF TransType.GET(Type) THEN BEGIN
                   "Account Type":=TransType."Account Type";
                   "Account No":=TransType."G/L Account";
                   VALIDATE("Account No");
                   "Account Name":=TransType."Transation Remarks";
                   END;
                VALIDATE(Amount);
            end;
        }
        field(25; "Transaction Name"; Text[100])
        {
        }
        field(37; Grouping; Code[20])
        {
            TableRelation = "Vendor Posting Group".Code;
        }
        field(38; "Payment Type"; Option)
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Payments."Payment Type" where("No." = field(No)));
            OptionCaption = 'Payment Voucher,Imprest,Staff Claim,Imprest Surrender,Petty Cash,Bank Transfer,Petty Cash Surrender,Surrender';
            OptionMembers = "Payment Voucher",Imprest,"Staff Claim","Imprest Surrender","Petty Cash","Bank Transfer","Petty Cash Surrender",Surrender;
        }
        field(39; "Bank Type"; Option)
        {
            OptionMembers = Normal,"Petty Cash";
        }
        field(40; "PV Type"; Option)
        {
            OptionMembers = Normal,Other;
        }
        field(73; "VAT Rate"; Decimal)
        {

            trigger OnValidate()
            begin
                /*"VAT Amount":=(Amount * 100);
                "VAT Amount":=Amount-("VAT Amount"/(100 + "VAT Rate"));*/
            end;
        }
        field(74; "Amount With VAT"; Decimal)
        {
        }
        field(79; "Budgetary Control A/C"; Boolean)
        {
        }
        field(83; Committed; Boolean)
        {
        }
        field(85; "NetAmount LCY"; Decimal)
        {
        }
        field(86; "Applies-to Doc. Type"; Option)
        {
            Caption = 'Applies-to Doc. Type';
            OptionCaption = ' ,Payment,Invoice,Credit Memo,Finance Charge Memo,Reminder,Refund';
            OptionMembers = " ",Payment,Invoice,"Credit Memo","Finance Charge Memo",Reminder,Refund;
        }
        field(87; "Applies-to Doc. No."; Code[20])
        {
            Caption = 'Applies-to Doc. No.';

            trigger OnValidate()
            begin
                VALIDATE(Amount);
            end;

            trigger OnLookup()
            var
                VendLedgEntry: Record "Vendor Ledger Entry";
                ApplyVendEntries: Page "Apply Vendor Entries";
                PayToVendorNo: Code[20];
                OK: Boolean;
                Text000: Label 'You must specify %1 or %2.';
            begin
                //CODEUNIT.RUN(CODEUNIT::"Payment Voucher Apply",Rec);
                /*
                IF (Rec."Account Type"<>Rec."Account Type"::Customer) AND (Rec."Account Type"<>Rec."Account Type"::Vendor) THEN
                    ERROR('You cannot apply to %1',"Account Type");

                WITH Rec DO BEGIN
                  Amount:=0;
                  VALIDATE(Amount);
                  PayToVendorNo := "Account No." ;
                  VendLedgEntry.SETCURRENTKEY("Vendor No.",Open);
                  VendLedgEntry.SETRANGE("Vendor No.",PayToVendorNo);
                  VendLedgEntry.SETRANGE(Open,TRUE);
                  IF "Applies-to ID" = '' THEN
                    "Applies-to ID" := No;
                  IF "Applies-to ID" = '' THEN
                    ERROR(
                      Text000,
                      FIELDCAPTION(No),FIELDCAPTION("Applies-to ID"));
                  //ApplyVendEntries."SetPVLine-Delete"(PVLine,PVLine.FIELDNO("Applies-to ID"));
                  ApplyVendEntries.SetPVLine(Rec,VendLedgEntry,Rec.FIELDNO("Applies-to ID"));
                  ApplyVendEntries.SETRECORD(VendLedgEntry);
                  ApplyVendEntries.SETTABLEVIEW(VendLedgEntry);
                  ApplyVendEntries.LOOKUPMODE(TRUE);
                  OK := ApplyVendEntries.RUNMODAL = ACTION::LookupOK;
                  CLEAR(ApplyVendEntries);
                  IF NOT OK THEN
                    EXIT;
                  VendLedgEntry.RESET;
                  VendLedgEntry.SETCURRENTKEY("Vendor No.",Open);
                  VendLedgEntry.SETRANGE("Vendor No.",PayToVendorNo);
                  VendLedgEntry.SETRANGE(Open,TRUE);
                  VendLedgEntry.SETRANGE("Applies-to ID","Applies-to ID");
                  IF VendLedgEntry.FIND('-') THEN BEGIN
                    "Applies-to Doc. Type" := 0;
                    "Applies-to Doc. No." := '';
                  END ELSE
                    "Applies-to ID" := '';
                END;

                //Calculate  Total To Apply
                  VendLedgEntry.RESET;
                  VendLedgEntry.SETCURRENTKEY("Vendor No.",Open,"Applies-to ID");
                  VendLedgEntry.SETRANGE("Vendor No.",PayToVendorNo);
                  VendLedgEntry.SETRANGE(Open,TRUE);
                  VendLedgEntry.SETRANGE("Applies-to ID","Applies-to ID");
                  IF VendLedgEntry.FIND('-') THEN BEGIN
                        VendLedgEntry.CALCSUMS("Amount to Apply");
                        Amount:=ABS(VendLedgEntry."Amount to Apply");
                        VALIDATE(Amount);
                  END;

                */
            end;
        }
        field(88; "Applies-to ID"; Code[20])
        {
            Caption = 'Applies-to ID';

            trigger OnValidate()
            var
                TempVendLedgEntry: Record "Vendor Ledger Entry";
            begin
                /*
                //IF "Applies-to ID" <> '' THEN
                //  TESTFIELD("Bal. Account No.",'');
                IF ("Applies-to ID" <> xRec."Applies-to ID") AND (xRec."Applies-to ID" <> '') THEN BEGIN
                  VendLedgEntry.SETCURRENTKEY("Vendor No.",Open);
                  VendLedgEntry.SETRANGE("Vendor No.","Account No.");
                  VendLedgEntry.SETRANGE(Open,TRUE);
                  VendLedgEntry.SETRANGE("Applies-to ID",xRec."Applies-to ID");
                  IF VendLedgEntry.FINDFIRST THEN
                    VendEntrySetApplID.SetApplId(VendLedgEntry,TempVendLedgEntry,0,0,'');
                  VendLedgEntry.RESET;
                END;
                */
            end;
        }
        field(90; "Retention Code"; Code[20])
        {
            TableRelation = "Tariff Codes1".Code where(Type = const(Retention));

            trigger OnValidate()
            begin
                //CalculateTax();
            end;
        }
        field(91; "Retention  Amount"; Decimal)
        {

            trigger OnValidate()
            begin
                "Net Amount":=Amount-"W/Tax Amount"-"VAT Withheld Amount"-"Retention  Amount"-"Advance Recovery";
            end;
        }
        field(92; "Retention Rate"; Decimal)
        {
        }
        field(93; "W/Tax Rate"; Decimal)
        {
        }
        field(95; "Currency Code"; Code[20])
        {
            TableRelation = Currency.Code;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                //IF NOT (CurrFieldNo IN [0,FIELDNO("Posting Date")]) OR ("Currency Code" <> xRec."Currency Code") THEN
                  //TestStatusOpen;
                /*IF (CurrFieldNo <> FIELDNO("Currency Code")) AND ("Currency Code" = xRec."Currency Code") THEN
                  UpdateCurrencyFactor
                ELSE
                  IF "Currency Code" <> xRec."Currency Code" THEN
                    UpdateCurrencyFactor
                  ELSE
                    IF "Currency Code" <> '' THEN BEGIN
                      UpdateCurrencyFactor;
                      IF "Currency Factor" <> xRec."Currency Factor" THEN
                        ConfirmUpdateCurrencyFactor;
                    END;*/
            end;
        }
        field(480; "Dimension Set ID"; Integer)
        {
            TableRelation = "Dimension Set Entry";
            Caption = 'Dimension Set ID';
            Editable = false;

            trigger OnLookup()
            begin
                ShowDimensions;
            end;
        }
        field(50000; "Gl Balance"; Decimal)
        {
            FieldClass = Normal;
        }
        field(50003; "VAT Withheld Amount"; Decimal)
        {

            trigger OnValidate()
            begin
                //"VAT Withheld Amount":="VAT Amount"*0.06;
            end;
        }
        field(50004; "VAT Withheld Code"; Code[20])
        {
            TableRelation = "Tariff Codes1".Code where(Type = const(VAT));
        }
        field(50005; "VAT Six % Rate"; Decimal)
        {
        }
        field(50006; "Advance Recovery"; Decimal)
        {

            trigger OnValidate()
            begin
                "Net Amount":=Amount-"W/Tax Amount"-"VAT Withheld Amount"-"Retention  Amount"-"Advance Recovery";
            end;
        }
        field(50007; "Total Net Pay"; Decimal)
        {
        }
        field(50008; "Job Task No."; Code[20])
        {
            TableRelation = "Job Task"."Job Task No." where("Job No." = field("Shortcut Dimension 2 Code"));
        }
        field(50009; "Project Description"; Text[250])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Job.Description where("No." = field("Shortcut Dimension 2 Code")));
        }
        field(50010; "Claim Doc No."; Code[20])
        {
            TableRelation = Payments."No." where("Payment Type" = filter("Staff Claim"), "Account No." = field("Account No"), Status = const(Released), Posted = const(true));

            trigger OnValidate()
            begin
                sclaims.RESET;
                sclaims.SETRANGE(sclaims."No.","Claim Doc No.");
                 IF sclaims.FINDFIRST THEN
                 sclaims.CALCFIELDS(sclaims."Total Amount");
                 Amount:=sclaims."Total Amount";
                 VALIDATE(Amount);
                 sclaims."Used Claim":=TRUE;
                 sclaims.MODIFY;
            end;
        }
        field(50011; "Amount Paid"; Decimal)
        {
            Description = 'Fields Added By David To cater for part payment of the Payment Vouchers';

            trigger OnValidate()
            begin
                TESTFIELD(Status,Status::Released);
                IF "Amount Paid">"Net Amount" THEN
                  ERROR(Text001,No);
                IF "Remaining Amount"=0 THEN
                BEGIN
                "Remaining Amount":="Net Amount"-"Amount Paid";
                END
                ELSE
                BEGIN
                "Remaining Amount":="Remaining Amount"-"Amount Paid";
                 IF "Remaining Amount"<0 THEN
                   ERROR(Text002,No);
                 END;
            end;
        }
        field(50012; "Remaining Amount"; Decimal)
        {
        }
        field(50013; "Part Payment"; Boolean)
        {
        }
        field(50014; Status; Option)
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Payments.Status where("No." = field(No)));
            OptionCaption = 'Open,Pending Approval,Pending Prepayment,Released,Rejected,,Closed';
            OptionMembers = Open,"Pending Approval","Pending Prepayment",Released,Rejected," ",Closed;
        }
        field(50015; "Date Paid"; Date)
        {
            Description = 'End of Field Added';
        }
        field(50016; "No. Posted"; Integer)
        {
        }
        field(50017; "Paying Bank Account"; Code[20])
        {
            TableRelation = "Bank Account";
        }
        field(50018; "Bank Name"; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Bank Account".Name where("No." = field("Paying Bank Account")));
            Editable = false;
        }
        field(50019; "Document Type"; Option)
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Payments."Document Type" where("No." = field(No)));
            OptionCaption = 'Payment Voucher,Petty Cash,Imprest,Imprest Surrender,Bank Transfer,Surrender';
            OptionMembers = "Payment Voucher","Petty Cash",Imprest,"Imprest Surrender","Bank Transfer",Surrender;
        }
        field(50020; "Vote Item"; Code[20])
        {
            TableRelation = "G/L Account"."No.";

            trigger OnValidate()
            begin
                //Get Committed Amount
                CSetups.GET();
                CASE "Account Type" OF
                  "Account Type"::Employee:
                    BEGIN
                  Commitments:=0;
                bcommitments.RESET;
                bcommitments.SETRANGE("Account No.","Vote Item");
                bcommitments.SETRANGE("Budget Name",CSetups."Current Budget");
                bcommitments.SETRANGE("Budget Start Date",CSetups."Current Budget Start Date");
                IF bcommitments.FINDSET THEN
                BEGIN
                bcommitments.CALCFIELDS("Commited Amount Orders","Commited Amount PRN","Commited Amount Imprest");
                Commitments:=(bcommitments."Commited Amount Orders"+bcommitments."Commited Amount PRN"+bcommitments."Commited Amount Imprest"+bcommitments."Committment Amount"+Amount);

                END;
                //MESSAGE('Commitements %1',FORMAT(Commitments));

                //Get The Vote Amount

                  CSetups.GET();
                 VoteAmount:=0;
                  GLBudgetEntry.RESET;
                  GLBudgetEntry.SETRANGE(GLBudgetEntry."G/L Account No.","Vote Item");
                  GLBudgetEntry.SETRANGE(GLBudgetEntry."Budget Name",CSetups."Current Budget");
                  GLBudgetEntry.SETFILTER(GLBudgetEntry."Date Filter",'%1..%2',CSetups."Current Budget Start Date",CSetups."Current Budget End Date");
                  IF GLBudgetEntry.FINDSET THEN
                  BEGIN
                      REPEAT
                       VoteAmount+=ABS(GLBudgetEntry.Amount);
                      UNTIL GLBudgetEntry.NEXT=0;
                      "Vote Amount":=VoteAmount;
                      "Vote Amount.":=VoteAmount;
                     // MESSAGE('Vote Amount %1',VoteAmount);
                 END;



                  actualAmount:=0;
                  cSetup.GET;
                  gEntry.RESET;
                  gEntry.SETRANGE(gEntry."G/L Account No.","Vote Item");
                  gEntry.SETFILTER(gEntry."Posting Date",'%1..%2',CashMgt."Current Budget Start Date",CashMgt."Current Budget End Date");
                  IF gEntry.FINDSET THEN
                  BEGIN
                    REPEAT
                      actualAmount:=actualAmount+ABS(gEntry.Amount);
                    UNTIL gEntry.NEXT=0;
                      //MESSAGE('Actual Amount %1',FORMAT(actualAmount));

                   END;


                END;
                  END;
                  //"Vote Amount":=VoteAmount;
                  //"Vote Amount.":=VoteAmount;
                  "Actual to Date":=actualAmount;
                   Commitments := Commitments + Amount;
                  "Available Funds":="Vote Amount"-ABS("Actual to Date");


                VendorLedgerEntry.RESET;
                VendorLedgerEntry.SETRANGE("Document No.","Applies to Doc. No");
                VendorLedgerEntry.SETRANGE("Vendor No.","Account No");
                IF VendorLedgerEntry.FINDSET THEN BEGIN
                  IF VendorLedgerEntry."Document Type" = VendorLedgerEntry."Document Type"::Invoice THEN BEGIN
                  pInvoice.SETRANGE("Document No.","Applies to Doc. No");
                  pInvoice.SETRANGE("Buy-from Vendor No.","Account No");
                  IF pInvoice.FINDSET THEN
                    BEGIN
                    IF pInvoice.Type=pInvoice.Type::"G/L Account" THEN
                      BEGIN
                     // "Vote Item":=pInvoice."No.";
                      bcommitments.SETRANGE("Account No.", "Vote Item");
                      IF bcommitments.FINDSET THEN
                        BEGIN
                        bcommitments.CALCFIELDS("Commited Amount Orders","Commited Amount PRN","Commited Amount Imprest");
                        Commitments:=(bcommitments."Commited Amount Orders"+bcommitments."Commited Amount PRN"+bcommitments."Commited Amount Imprest");
                        //MESSAGE('%1',Commitments)
                        //"Vote Amount":=bcommitments."Budgeted Amount";

                        END;
                          IF CSetups.GET() THEN BEGIN
                            GLBudgetEntry.RESET;
                            GLBudgetEntry.SETRANGE("G/L Account No.","Vote Item");
                            GLBudgetEntry.SETRANGE("Budget Name",CSetups."Current Budget");
                            GLBudgetEntry.CALCSUMS(GLBudgetEntry.Amount);
                            "Vote Amount." := GLBudgetEntry.Amount;

                            "Vote Amount" := GLBudgetEntry.Amount;
                          END;
                        //2.0 Get Actual Amounts from g/l entries
                            gEntry.RESET;
                            actualAmount:=0;
                            cSetup.GET;
                            gEntry.SETRANGE("G/L Account No.","Vote Item");
                            gEntry.SETFILTER(gEntry."Posting Date",'%1..%2',CashMgt."Current Budget Start Date",CashMgt."Current Budget End Date");
                             IF gEntry.FINDSET THEN
                               BEGIN
                                 REPEAT
                                 actualAmount:=actualAmount+ABS(gEntry.Amount);
                                 UNTIL gEntry.NEXT=0;
                               END;
                               "Actual to Date":=actualAmount;
                               Commitments := Commitments + Amount;
                               //"Available Funds":="Vote Amount"-actualAmount-Commitments;
                               //Testing
                               "Available Funds":="Vote Amount"-"Actual to Date";

                      END
                      ELSE
                      IF pInvoice.Type=pInvoice.Type::Item THEN
                        BEGIN
                          IF Item.GET("Vote Item") THEN BEGIN
                            GeneralPostingSetup.RESET;
                            GeneralPostingSetup.SETRANGE("Gen. Prod. Posting Group",Item."Gen. Prod. Posting Group");
                            IF GeneralPostingSetup.FINDFIRST THEN BEGIN
                              //"Vote Item":=GeneralPostingSetup."Purch. Account";
                               IF CSetups.GET() THEN BEGIN
                                  GLBudgetEntry.RESET;
                                  GLBudgetEntry.SETRANGE("G/L Account No.","Vote Item");
                                  GLBudgetEntry.SETRANGE("Budget Name",CSetups."Current Budget");
                                  GLBudgetEntry.CALCSUMS(GLBudgetEntry.Amount);
                                  "Vote Amount." := GLBudgetEntry.Amount;
                                  "Vote Amount" := GLBudgetEntry.Amount;
                                  // MESSAGE('%1',"Vote Amount.")
                                END;
                            END;
                          END;
                          /*
                          IF Vendor.GET(VendorLedgerEntry."Vendor No.") THEN BEGIN
                            IF VendorPGroup.GET(Vendor."Vendor Posting Group") THEN BEGIN
                              // "Vote Item" := VendorPGroup."Payables Account";
                                  IF CSetups.GET() THEN BEGIN
                                    GLBudgetEntry.RESET;
                                    GLBudgetEntry.SETRANGE("G/L Account No.","Vote Item");
                                    GLBudgetEntry.SETRANGE("Budget Name",CSetups."Current Budget");
                                    GLBudgetEntry.CALCSUMS(GLBudgetEntry.Amount);
                                    "Vote Amount." := GLBudgetEntry.Amount;
                                    "Vote Amount" := GLBudgetEntry.Amount;
                                    MESSAGE('%1',"Vote Amount.")
                                  END;
                            END;
                          END;
                          */
                          bcommitments.SETRANGE("Account No.","Vote Item");
                          IF bcommitments.FINDSET THEN
                            BEGIN
                            bcommitments.CALCFIELDS("Commited Amount Orders","Commited Amount PRN","Commited Amount Imprest");
                            Commitments:=(bcommitments."Commited Amount Orders"+bcommitments."Commited Amount PRN"+bcommitments."Commited Amount Imprest");

                            END;

                            //2.0 Get Actual Amounts from g/l entries
                                gEntry.RESET;
                                actualAmount:=0;
                                cSetup.GET;
                                gEntry.SETRANGE("G/L Account No.","Vote Item");
                                gEntry.SETFILTER(gEntry."Posting Date",'%1..%2',CashMgt."Current Budget Start Date",CashMgt."Current Budget End Date");
                                 IF gEntry.FINDSET THEN
                                   BEGIN
                                     REPEAT
                                     actualAmount:=actualAmount+ABS(gEntry.Amount);
                                     UNTIL gEntry.NEXT=0;
                                   END;
                               "Actual to Date":=actualAmount;
                               Commitments := Commitments + Amount;
                              // "Available Funds":="Vote Amount"-actualAmount-Commitments;
                              "Available Funds":="Vote Amount"-"Actual to Date";

                    END
                    ELSE IF pInvoice.Type=pInvoice.Type::"Fixed Asset" THEN
                      BEGIN
                        FixedAsset.GET(pInvoice."No.");
                        FixedAsset.RESET;
                        FixedAsset.SETRANGE("No.","Vote Item");
                        IF FixedAsset.FINDSET THEN BEGIN
                          FixedAsset.CALCFIELDS(FixedAsset."Vote Item");
                        //"Vote Item":=FixedAsset."Vote Item";
                          END;

                        bcommitments.SETRANGE("Account No.","Vote Item");
                        IF bcommitments.FINDSET THEN
                        BEGIN
                        bcommitments.CALCFIELDS("Commited Amount Orders","Commited Amount PRN","Commited Amount Imprest");
                        Commitments:=(bcommitments."Commited Amount Orders"+bcommitments."Commited Amount PRN"+bcommitments."Commited Amount Imprest");
                        //MESSAGE('%1',Commitments)
                        END;
                         IF CSetups.GET() THEN BEGIN
                            GLBudgetEntry.RESET;
                            GLBudgetEntry.SETRANGE("G/L Account No.","Vote Item");
                            GLBudgetEntry.SETRANGE("Budget Name",CSetups."Current Budget");
                            GLBudgetEntry.CALCSUMS(GLBudgetEntry.Amount);
                            "Vote Amount." := GLBudgetEntry.Amount;
                            "Vote Amount" := GLBudgetEntry.Amount;
                          END;
                        //2.0 Get Actual Amounts from g/l entries
                        //actualAmount:=0;

                            gEntry.RESET;
                            actualAmount:=0;
                            cSetup.GET;
                            gEntry.SETRANGE("G/L Account No.",FixedAsset."Vote Item");
                            gEntry.SETFILTER(gEntry."Posting Date",'%1..%2',cSetup."Leave Posting Period[FROM]",cSetup."Leave Posting Period[TO]");
                             IF gEntry.FINDSET THEN
                               BEGIN
                                 REPEAT
                                 actualAmount:=actualAmount+ABS(gEntry.Amount);
                                   MESSAGE('%1',actualAmount);
                                 UNTIL gEntry.NEXT=0;
                               END;
                             "Actual to Date":=actualAmount;
                               Commitments := Commitments + Amount;
                              // "Available Funds":="Vote Amount"-actualAmount-Commitments;
                               "Available Funds":="Vote Amount"-"Actual to Date";
                        END;
                  END;
                  END ELSE IF VendorLedgerEntry."Document Type" = VendorLedgerEntry."Document Type"::" " THEN BEGIN
                    //Add Budget information -KLM
                    IF Vendor.GET(VendorLedgerEntry."Vendor No.") THEN BEGIN
                      IF VendorPGroup.GET(Vendor."Vendor Posting Group") THEN BEGIN

                         bcommitments.SETRANGE("Account No.",VendorPGroup."Payables Account");
                         IF bcommitments.FINDSET THEN BEGIN

                            bcommitments.CALCFIELDS("Commited Amount Orders","Commited Amount PRN","Commited Amount Imprest");
                            Commitments:=(bcommitments."Commited Amount Orders"+bcommitments."Commited Amount PRN"+bcommitments."Commited Amount Imprest");
                          //MESSAGE('%1',Commitments)
                         END;
                       IF CSetups.GET() THEN BEGIN
                            GLBudgetEntry.RESET;
                            GLBudgetEntry.SETRANGE("G/L Account No.","Vote Item");
                            GLBudgetEntry.SETRANGE("Budget Name",CSetups."Current Budget");
                            GLBudgetEntry.CALCSUMS(GLBudgetEntry.Amount);
                            "Vote Amount." := GLBudgetEntry.Amount;

                          END;
                        //2.0 Get Actual Amounts from g/l entries
                         gEntry.RESET;
                         actualAmount:=0;
                         cSetup.GET;
                         gEntry.SETRANGE("G/L Account No.",VendorPGroup."Payables Account");
                         gEntry.SETFILTER(gEntry."Posting Date",'%1..%2',CashMgt."Current Budget Start Date",CashMgt."Current Budget End Date");
                         IF gEntry.FINDSET THEN
                         BEGIN
                            REPEAT
                              actualAmount:=actualAmount+ABS(gEntry.Amount);
                            UNTIL gEntry.NEXT=0;
                         END;
                         "Actual to Date":=actualAmount;
                          Commitments := Commitments + Amount;
                         // "Available Funds":="Vote Amount"-actualAmount-Commitments;
                          "Available Funds":="Vote Amount"-"Actual to Date";
                      END;
                    END;
                    END;
                    END;

                //Get Committed Amount
                //bcommitments.RESET;
                /*Commitments:=0;
                bcommitments.SETRANGE("Account No.","Vote Item");
                IF bcommitments.FINDSET THEN
                BEGIN
                bcommitments.CALCFIELDS("Commited Amount Orders","Commited Amount PRN","Commited Amount Imprest");
                Commitments:=(bcommitments."Commited Amount Orders"+bcommitments."Commited Amount PRN"+bcommitments."Commited Amount Imprest"+bcommitments."Committment Amount"+Amount);
                END;
                MESSAGE('Commitements %1',FORMAT(Commitments));

                //Get The Vote Amount

                  CSetups.GET();
                 "Vote Amount":=0;
                  GLBudgetEntry.RESET;
                  GLBudgetEntry.SETCURRENTKEY("G/L Account No.","Budget Name");
                  GLBudgetEntry.SETRANGE("G/L Account No.","Vote Item");
                  GLBudgetEntry.SETRANGE("Budget Name",CSetups."Current Budget");
                  GLBudgetEntry.CALCSUMS(GLBudgetEntry.Amount);
                  "Vote Amount." := GLBudgetEntry.Amount;
                  MODIFY();
                  MESSAGE('Vote Amount %1',FORMAT("Vote Amount"));



                  actualAmount:=0;
                  cSetup.GET;
                  gEntry.RESET;
                  gEntry.SETRANGE("G/L Account No.","Vote Item");
                  gEntry.SETFILTER(gEntry."Posting Date",'%1..%2',CashMgt."Current Budget Start Date",CashMgt."Current Budget End Date");
                  IF gEntry.FINDSET THEN
                  BEGIN
                    REPEAT
                      actualAmount:=actualAmount+ABS(gEntry.Amount);
                    UNTIL gEntry.NEXT=0;
                    MESSAGE('Actual Amount %1',FORMAT(actualAmount));
                  END;
                  MESSAGE('Actual Amount %1',FORMAT(actualAmount));
                  "Actual to Date":=actualAmount;
                  Commitments := Commitments + Amount;
                  // "Available Funds":="Vote Amount"-actualAmount-Commitments;
                  "Available Funds":="Vote Amount"-ABS("Actual to Date");
                  MODIFY();*/
            end;
        }
        field(50021; "Vote Amount"; Decimal)
        {
            FieldClass = Normal;
            Editable = false;
        }
        field(50022; "Actual to Date"; Decimal)
        {
            Editable = false;
        }
        field(50023; Commitments; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50024; "Vote Item Desc."; Text[200])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("G/L Account".Name where("No." = field("Vote Item")));
            Editable = false;
        }
        field(50025; "Available Funds"; Decimal)
        {
            Editable = false;
        }
        field(50026; "Type of Expense"; Code[50])
        {
            TableRelation = "Receipts and Payment Types1" where("Appear on Imprest?" = filter(true));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                tExpense.RESET;
                tExpense.SETRANGE(Code,"Type of Expense");
                IF tExpense.FINDSET THEN
                  BEGIN
                    "Account Type":="Account Type"::"G/L Account";
                    "Vote Item":=tExpense."G/L Account";
                    "Account No":=tExpense."G/L Account";
                    VALIDATE("Account No");

                    gEntry.RESET;
                          actualAmount:=0;
                          cSetup.GET;
                          bcommitments.RESET;
                          gEntry.SETRANGE("G/L Account No.",tExpense."G/L Account");
                          gEntry.SETFILTER(gEntry."Posting Date",'%1..%2',cSetup."Leave Posting Period[FROM]",cSetup."Leave Posting Period[TO]");
                           IF gEntry.FINDSET THEN
                             BEGIN
                               REPEAT
                               actualAmount:=actualAmount+ABS(gEntry.Amount);
                               UNTIL gEntry.NEXT=0;
                             END;

                             "Actual to Date":=actualAmount;

                             bcommitments.SETRANGE("Account No.","Vote Item");
                             IF bcommitments.FINDSET THEN
                               BEGIN
                              "Vote Amount":=bcommitments."Budgeted Amount";
                               //"Vote Amount.":=bcommitments."Budgeted Amount";
                              bcommitments.CALCFIELDS("Commited Amount Imprest","Commited Amount Orders","Commited Amount PRN");
                              Commitments:=(bcommitments."Commited Amount Imprest"+bcommitments."Commited Amount Orders"+bcommitments."Commited Amount PRN");
                              "Available Funds":="Vote Amount"-actualAmount-(bcommitments."Commited Amount Imprest"+bcommitments."Commited Amount Orders"+bcommitments."Commited Amount PRN");
                              END;
                            END ;
            end;
        }
        field(50027; "Reference No"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50028; "Vote Amount."; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50029; "Amount (LCY)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50030; Amount1; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("PV Lines"."Amount (LCY)" where(No = field(No)));
        }
        field(70036; "Proc. Levy 0.03% Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(70037; "Proc. Levy 0.03%  Code"; Code[10])
        {
            TableRelation = if ("Account Type" = const(Vendor)) "Tariff Codes1".Code where(Type = const("W/Tax"));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                VALIDATE(Amount);
            end;
        }
    }
    keys
    {
        key(Key1; No, "Line No")
        {
            Clustered = true;
        }
    }

    var
        GLAccount: Record "G/L Account";
        Customer: Record Customer;
        Vendor: Record Vendor;
        Bank: Record "Bank Account";
        FixedAsset: Record "Fixed Asset";
        VATAmount: Decimal;
        "W/TAmount": Decimal;
        RetAmount: Decimal;
        NetAmount: Decimal;
        VATSetup: Record "VAT Posting Setup";
        CustLedger: Record "Cust. Ledger Entry";
        CustLedger1: Record "Cust. Ledger Entry";
        VendLedger: Record "Vendor Ledger Entry";
        VendLedger1: Record "Vendor Ledger Entry";
        Amt: Decimal;
        CSetups: Record "Cash Management Setup";
        Direction: Text[30];
        WTVATAmount: Decimal;
        VATSetup2: Record "VAT Posting Setup";
        VATEntry: Record "VAT Entry";
        DimMgt: Codeunit DimensionManagement;
        DimValue: Record "Dimension Value";
        RecPayTypes: Record "Receipts and Payment Types1";
        PHead: Record Payments;
        TransType: Record "Receipts and Payment Types1";
        sclaims: Record Payments;
        CashMgt: Record "Cash Management Setup";
        Text001: Label 'Amount Paid For document No. %1 Cannot be more than The Net Amount. Kindly Check.';
        Text002: Label 'Remaining Amount in document No. %1 Cannot be less than 0. Please verify that you have correctly specified the Amount paid.';
        PVHeader: Record Payments;
        pInvoice: Record "Purch. Inv. Line";
        bcommitments: Record "Budget Commitment";
        Item: Record Item;
        cSetup: Record "Human Resources Setup";
        gEntry: Record "G/L Entry";
        actualAmount: Decimal;
        tExpense: Record "Receipts and Payment Types1";
        fAsset: Record "Fixed Asset";
        PVLines: Record "PV Lines";
        VendorPGroup: Record "Vendor Posting Group";
        VendorLedgerEntry: Record "Vendor Ledger Entry";
        GLBudgetEntry: Record "G/L Budget Entry";
        GeneralPostingSetup: Record "General Posting Setup";
        Currency: Record Currency;
        CurrExchRate: Record "Currency Exchange Rate";
        EmployeePGroups: Record "Employee PGroups";
        Amnt: Decimal;
        CommitAmnt: Decimal;
        Employee: Record Employee;
        EmployeePostingGroupX: Record "Employee Posting GroupX";
        VoteAmount: Decimal;
        ProcLevyAmount: Decimal;

    procedure ValidateShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    var
        OldDimSetID: Integer;
    begin


        OldDimSetID := "Dimension Set ID";
        DimMgt.ValidateShortcutDimValues(FieldNumber,ShortcutDimCode,"Dimension Set ID");
        IF No<> '' THEN
          MODIFY;

        IF OldDimSetID <> "Dimension Set ID" THEN BEGIN
          MODIFY;
          //IF SalesLinesExist THEN
            //UpdateAllLineDim("Dimension Set ID",OldDimSetID);
        END;
    end;

    procedure GetCurrency()
    begin
    end;

    procedure ShowDimensions()
    begin
        /*
        "Dimension Set ID" :=
          DimMgt.EditDimensionSet("Dimension Set ID",STRSUBSTNO('%1 %2 %3',"Payment Type","No.","Line No."));
        //VerifyItemLineDim;
        DimMgt.UpdateGlobalDimFromDimSetID("Dimension Set ID","Shortcut Dimension 1 Code","Shortcut Dimension 2 Code");
        */
    end;

    procedure CalculateTax()
    var
        CalculationType: Option VAT,"W/Tax",Retention;
        TotalTax: Decimal;
        TaxCalc: Codeunit "Tax Calculation";
    begin
          "Proc. Levy 0.03% Amount":=0; "VAT Amount":=0;"W/Tax Amount":=0; "Retention  Amount":=0;TotalTax:=0; "Net Amount":=0;ProcLevyAmount:=0;
        IF Amount <>0 THEN BEGIN
          IF "VAT Rate"<>0 THEN BEGIN
            "VAT Amount":=ROUND(TaxCalc.CalculateTax(Rec,CalculationType::VAT),0.1, '=');
            //"VAT Amount":=(TaxCalc.CalculateTax(Rec,CalculationType::VAT));
           //TotalTax:=(TotalTax+"VAT Amount");//...commented to allow rounding-Fred
           TotalTax:=ROUND(TotalTax+"VAT Amount",0.1, '=');
                 ProcLevyAmount:=Rec.Amount-((Rec.Amount*16)/116);
             IF "Proc. Levy 0.03%  Code"='PROC. LEVY' THEN BEGIN
          "Proc. Levy 0.03% Amount":=ROUND(((ProcLevyAmount*0.03)/100),0.1,'=');;
            END;
          END;

          IF "VAT Rate"=0 THEN BEGIN
             IF "Proc. Levy 0.03%  Code"='PROC. LEVY' THEN BEGIN
               "Proc. Levy 0.03% Amount":=ROUND(((Rec.Amount*0.03)/100),0.1,'=');
            END;
            END;

          IF "W/Tax Rate"<>0 THEN BEGIN
          "W/Tax Amount":=TaxCalc.CalculateTax(Rec,CalculationType::"W/Tax");
           TotalTax:=TotalTax+ "W/Tax Amount"
          END;


          IF "Retention Rate"<>0 THEN BEGIN
           "Retention  Amount":=TaxCalc.CalculateTax(Rec,CalculationType::Retention);
           TotalTax:=TotalTax+"Retention  Amount"
          END;
        END;




            "VAT Withheld Amount":=0;
         IF "VAT Six % Rate"<>0 THEN BEGIN
           //"VAT Withheld Amount":=(Amount-"VAT Amount")*("VAT Six % Rate")/100;
           "VAT Withheld Amount":=ROUND((Amount-"VAT Amount")*("VAT Six % Rate")/100, 0.1, '=');

           /// "VAT Withheld Amount":=0;

          /*IF Amount <>0 THEN BEGIN
          IF "VAT Rate"<>0 THEN BEGIN
           "VAT Withheld Amount":=(Amount-"VAT Amount")*0.06;
          END;
          END;*/
          END;

        // "Net Amount":= Amount-"W/Tax Amount"-"VAT Withheld Amount"-"Retention  Amount"-"Advance Recovery";
        // VALIDATE("Net Amount");
         "Net Amount":= ROUND(Amount-"W/Tax Amount"-"Proc. Levy 0.03% Amount"-"VAT Withheld Amount"-"Retention  Amount"-"Advance Recovery",0.1,'=');
         VALIDATE("Net Amount");
    end;

    local procedure GetPaymentHeader()
    begin
        TESTFIELD(No);
          PVHeader.GET(No);
          IF PVHeader."Currency Code" = '' THEN
            Currency.InitRoundingPrecision
          ELSE BEGIN
            PVHeader.TESTFIELD("Currency Factor");
            Currency.GET(PVHeader."Currency Code");
            Currency.TESTFIELD("Amount Rounding Precision");
          END;


        OnAfterGetPaymentsHeader(Rec,PVHeader);
    end;

    local procedure OnAfterGetPaymentsHeader(PVLines: Record "PV Lines"; PaymentHeader: Record Payments)
    begin
    end;

    local procedure GetDate(): Date
    begin
        GetPaymentHeader;

        IF PVHeader.Date <> 0D THEN
         EXIT(PVHeader.Date);
        EXIT(WORKDATE);
    end;

    local procedure PaymentRounding(var Amount: Decimal) AmountRounding: Decimal
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
    begin
        GeneralLedgerSetup.GET;
            IF GeneralLedgerSetup."Amount Rounding Precision"=0 THEN
               ERROR('You must specify the rounding precision under HR setup');

          IF GeneralLedgerSetup."Inv. Rounding Type (LCY)"=GeneralLedgerSetup."Inv. Rounding Type (LCY)"::Nearest THEN
            AmountRounding:=ROUND(Amount,GeneralLedgerSetup."Amount Rounding Precision",'=');

          IF GeneralLedgerSetup."Inv. Rounding Type (LCY)"=GeneralLedgerSetup."Inv. Rounding Type (LCY)"::Up THEN
            AmountRounding:=ROUND(Amount,GeneralLedgerSetup."Amount Rounding Precision",'>');

          IF GeneralLedgerSetup."Inv. Rounding Type (LCY)"=GeneralLedgerSetup."Inv. Rounding Type (LCY)"::Down THEN
            AmountRounding:=ROUND(Amount,GeneralLedgerSetup."Amount Rounding Precision",'<');
            /*AmountRounding:=ROUND(Amount,1,'=');*/
    end;

    procedure FnGetVoteItem(): Code[20]
    var
        RPTypes: Record "Receipts and Payment Types1";
    begin
        RPTypes.RESET;
        RPTypes.SETRANGE(RPTypes.Code,"Type of Expense");
        IF RPTypes.FINDFIRST THEN
          EXIT(RPTypes."G/L Account");
    end;

    trigger OnInsert()
    begin
        /*PVHeader.RESET;
        PVHeader.SETRANGE(PVHeader."Payment Type","Standing Imprest Type");
          "Account Type":="Account Type"::"Bank Account";*/
          //IF PVHeader:=PVHeader."Payment Type":}

    end;
}

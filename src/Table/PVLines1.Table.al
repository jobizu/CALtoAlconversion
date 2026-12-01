table 56001 "PV Lines1"
{

    fields
    {
        field(1; No; Code[20])
        {
            TableRelation = Payments1;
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
            OptionCaption = 'G/L Account,Customer,Vendor,Bank Account,Fixed Asset';
            OptionMembers = "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset";
        }
        field(5; "Account No"; Code[20])
        {
            Editable = true;

            trigger OnValidate()
            begin
                VALIDATE(Amount);
            end;

            trigger OnLookup()
            begin

                IF "Account Type"="Account Type"::"G/L Account" THEN BEGIN
                 IF PAGE.RUNMODAL(18,GLAccount)=ACTION::LookupOK THEN BEGIN
                    GLAccount.TESTFIELD("Direct Posting",TRUE);
                    "Account No":=GLAccount."No.";
                    "Account Name":=GLAccount.Name;
                  END;
                 END
                ELSE IF "Account Type"="Account Type"::Customer THEN BEGIN
                 IF PAGE.RUNMODAL(22,Customer)=ACTION::LookupOK THEN BEGIN
                  "Account No":=Customer."No.";
                  "Account Name":=Customer.Name;
                  END;
                 END
                ELSE IF "Account Type"="Account Type"::Vendor THEN BEGIN
                 IF PAGE.RUNMODAL(27,Vendor)=ACTION::LookupOK THEN BEGIN
                 "Account No":=Vendor."No.";
                 "Account Name":=Vendor.Name;
                 END;
                 END
                 ELSE IF "Account Type"="Account Type"::"Bank Account" THEN BEGIN
                 IF PAGE.RUNMODAL(371,Bank)=ACTION::LookupOK THEN BEGIN
                  "Account No":=Bank."No.";
                  "Account Name":=Bank.Name;
                 END;
                END
                ELSE IF "Account Type"="Account Type"::"Fixed Asset" THEN BEGIN
                 IF PAGE.RUNMODAL(5601,FixedAsset)=ACTION::LookupOK THEN BEGIN
                  "Account No":=FixedAsset."No.";
                  "Account Name":=FixedAsset.Description;
                 END;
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
            begin

                VATAmount:=0;
                "W/Tax Amount":=0;
                WTVATAmount:=0;

                "VAT Amount":=0;
                "W/Tax Amount":=0;
                "Retention Amount":=0;
                "W/T VAT Amount":=0;


                CSetup.GET;
                CSetup.TESTFIELD("Rounding Precision");
                IF CSetup."Rounding Type"=CSetup."Rounding Type"::Up THEN
                   Direction:='>'
                 ELSE IF CSetup."Rounding Type"=CSetup."Rounding Type"::Nearest THEN
                   Direction:='='
                 ELSE IF CSetup."Rounding Type"=CSetup."Rounding Type"::Down THEN
                   Direction:='<';
                CASE "Account Type" OF
                "Account Type"::"G/L Account":
                 BEGIN
                  IF "VAT Code"<>'' THEN BEGIN
                    IF GLAccount.GET("Account No") THEN
                      IF VATSetup.GET(GLAccount."VAT Bus. Posting Group","VAT Code") THEN BEGIN
                        IF VATSetup."VAT %"<>0 THEN BEGIN
                           VATAmount:=ROUND((Amount/(1+VATSetup."VAT %"/100)*VATSetup."VAT %"/100),CSetup."Rounding Precision",Direction);
                           NetAmount:=Amount-VATAmount;
                           "VAT Amount":=VATAmount;
                           IF CSetup."Post VAT" THEN//Check IF VAT is to be posted
                           "Net Amount":=Amount-VATAmount
                           ELSE
                           "Net Amount":=Amount;
                          IF "W/Tax Code"<>'' THEN BEGIN
                           IF GLAccount.GET("Account No") THEN
                            IF VATSetup.GET(GLAccount."Gen. Bus. Posting Group","W/Tax Code") THEN BEGIN
                               "W/TAmount":=ROUND(NetAmount*VATSetup."VAT %"/100,CSetup."Rounding Precision",Direction);
                                "W/Tax Amount":="W/TAmount";
                                NetAmount:=NetAmount-"W/TAmount";
                                IF CSetup."Post VAT" THEN//Check IF VAT is to be posted
                                "Net Amount":=NetAmount
                                ELSE
                                "Net Amount":=Amount-"W/TAmount";
                             END;
                           END;

                          IF "W/T VAT Code"<>'' THEN BEGIN//Compute W/T VAT
                           IF GLAccount.GET("Account No") THEN;
                            IF VATSetup.GET(GLAccount."Gen. Bus. Posting Group","W/T VAT Code") THEN BEGIN
                               IF VATSetup2.GET(GLAccount."Gen. Bus. Posting Group","VAT Code") THEN;
                               WTVATAmount:=ROUND((VATAmount*VATSetup."VAT %"/100/(VATSetup2."VAT %"/100)),
                               CSetup."Rounding Precision",Direction);
                                "W/T VAT Amount":=WTVATAmount;
                                NetAmount:=NetAmount-WTVATAmount;
                                "Net Amount":="Net Amount"-WTVATAmount;
                             END;
                           END;

                         END ELSE BEGIN
                          "Net Amount":=Amount;
                           NetAmount:=Amount;
                          IF "W/Tax Code"<>'' THEN BEGIN
                           IF GLAccount.GET("Account No") THEN
                            IF VATSetup.GET(GLAccount."Gen. Bus. Posting Group","W/Tax Code") THEN BEGIN
                               "W/TAmount":=ROUND(NetAmount*VATSetup."VAT %"/100,CSetup."Rounding Precision",Direction);
                                "W/Tax Amount":="W/TAmount";
                                NetAmount:=NetAmount-"W/TAmount";
                              "Net Amount":=Amount-"W/TAmount";
                             END;
                           END;
                         END;
                       END;
                    END
                  ELSE BEGIN
                  "Net Amount":=Amount;
                  NetAmount:=Amount;
                   IF "W/Tax Code"<>'' THEN BEGIN
                     IF GLAccount.GET("Account No") THEN
                      IF VATSetup.GET(GLAccount."Gen. Bus. Posting Group","W/Tax Code") THEN BEGIN
                          "W/TAmount":=ROUND(NetAmount*VATSetup."VAT %"/100,CSetup."Rounding Precision",Direction);
                          "W/Tax Amount":="W/TAmount";
                           NetAmount:=NetAmount-"W/TAmount";
                          "Net Amount":=Amount-"W/TAmount";
                      END;
                    END;
                  END;
                END;
                 "Account Type"::Customer:
                 BEGIN
                  IF "VAT Code"<>'' THEN BEGIN
                    IF Customer.GET("Account No") THEN
                      IF VATSetup.GET(Customer."VAT Bus. Posting Group","VAT Code") THEN BEGIN
                         VATAmount:=ROUND((Amount/(1+VATSetup."VAT %"/100)*VATSetup."VAT %"/100),CSetup."Rounding Precision",Direction);
                        IF VATSetup."VAT %"<>0 THEN BEGIN
                           NetAmount:=Amount-VATAmount;
                           "VAT Amount":=VATAmount;
                           IF CSetup."Post VAT" THEN//Check IF VAT is to be posted
                              "Net Amount":=Amount-VATAmount
                              ELSE
                              "Net Amount":=Amount;
                          IF "W/Tax Code"<>'' THEN BEGIN
                           IF Customer.GET("Account No") THEN
                            IF VATSetup.GET(Customer."VAT Bus. Posting Group","W/Tax Code") THEN BEGIN
                               "W/TAmount":=ROUND(NetAmount*VATSetup."VAT %"/100,CSetup."Rounding Precision",Direction);
                                "W/Tax Amount":="W/TAmount";
                                NetAmount:=NetAmount-"W/TAmount";
                             IF CSetup."Post VAT" THEN//Check IF VAT is to be posted
                                "Net Amount":=NetAmount
                                ELSE
                                "Net Amount":=Amount-"W/TAmount";
                             END;
                           END;
                          IF "W/T VAT Code"<>'' THEN BEGIN//Compute W/T VAT
                           IF GLAccount.GET("Account No") THEN;
                            IF VATSetup.GET(GLAccount."Gen. Bus. Posting Group","W/T VAT Code") THEN BEGIN
                               IF VATSetup2.GET(GLAccount."Gen. Bus. Posting Group","VAT Code") THEN;
                               WTVATAmount:=ROUND((VATAmount*VATSetup."VAT %"/100/(VATSetup2."VAT %"/100)),
                               CSetup."Rounding Precision",Direction);
                                "W/T VAT Amount":=WTVATAmount;
                                NetAmount:=NetAmount-WTVATAmount;
                                "Net Amount":="Net Amount"-WTVATAmount;

                             END;
                           END;
                         END ELSE BEGIN
                           "Net Amount":=Amount;
                           NetAmount:=Amount;
                          IF "W/Tax Code"<>'' THEN BEGIN
                           IF Customer.GET("Account No") THEN
                            IF VATSetup.GET(Customer."VAT Bus. Posting Group","W/Tax Code") THEN BEGIN
                               "W/TAmount":=ROUND(NetAmount*VATSetup."VAT %"/100,CSetup."Rounding Precision",Direction);
                                "W/Tax Amount":="W/TAmount";
                                NetAmount:=NetAmount-"W/TAmount";
                              "Net Amount":=Amount-"W/TAmount";
                             END;
                           END;
                         END;
                       END;
                    END
                  ELSE BEGIN
                  "Net Amount":=Amount;
                  NetAmount:=Amount;
                   IF "W/Tax Code"<>'' THEN BEGIN
                     IF Customer.GET("Account No") THEN
                      IF VATSetup.GET(Customer."VAT Bus. Posting Group","W/Tax Code") THEN BEGIN
                          "W/TAmount":=ROUND(NetAmount*VATSetup."VAT %"/100,CSetup."Rounding Precision",Direction);
                          "W/Tax Amount":="W/TAmount";
                           NetAmount:=NetAmount-"W/TAmount";
                          "Net Amount":=Amount-"W/TAmount";
                      END;
                    END;
                  END;
                END;
                 "Account Type"::Vendor:
                 BEGIN
                  IF "VAT Code"<>'' THEN BEGIN
                    IF Vendor.GET("Account No") THEN
                      IF VATSetup.GET(Vendor."VAT Bus. Posting Group","VAT Code") THEN BEGIN
                        IF VATSetup."VAT %"<>0 THEN BEGIN
                           VATAmount:=ROUND((Amount/(1+VATSetup."VAT %"/100)*VATSetup."VAT %"/100),CSetup."Rounding Precision",Direction);
                           NetAmount:=Amount-VATAmount;
                           "VAT Amount":=VATAmount;
                           IF CSetup."Post VAT" THEN//Check IF VAT is to be posted
                           "Net Amount":=Amount-VATAmount
                           ELSE
                           "Net Amount":=Amount;
                          IF "W/Tax Code"<>'' THEN BEGIN
                           IF Vendor.GET("Account No") THEN
                            IF VATSetup.GET(Vendor."VAT Bus. Posting Group","W/Tax Code") THEN BEGIN
                               "W/TAmount":=ROUND(NetAmount*VATSetup."VAT %"/100,CSetup."Rounding Precision",Direction);
                                "W/Tax Amount":="W/TAmount";
                                NetAmount:=NetAmount-"W/TAmount";
                              IF CSetup."Post VAT" THEN//Check IF VAT is to be posted
                                "Net Amount":=NetAmount
                                ELSE
                                "Net Amount":=Amount-"W/TAmount";
                             END;
                           END;
                          IF "W/T VAT Code"<>'' THEN BEGIN//Compute W/T VAT
                           IF GLAccount.GET("Account No") THEN;
                            IF VATSetup.GET(GLAccount."Gen. Bus. Posting Group","W/T VAT Code") THEN BEGIN
                               IF VATSetup2.GET(GLAccount."Gen. Bus. Posting Group","VAT Code") THEN;
                               WTVATAmount:=ROUND((VATAmount*VATSetup."VAT %"/100/(VATSetup2."VAT %"/100)),
                               CSetup."Rounding Precision",Direction);
                                "W/T VAT Amount":=WTVATAmount;
                                NetAmount:=NetAmount-WTVATAmount;
                                "Net Amount":="Net Amount"-WTVATAmount;
                             END;
                           END;
                         END ELSE BEGIN
                         "Net Amount":=Amount;
                           NetAmount:=Amount;
                          IF "W/Tax Code"<>'' THEN BEGIN
                           IF Vendor.GET("Account No") THEN
                            IF VATSetup.GET(Vendor."VAT Bus. Posting Group","W/Tax Code") THEN BEGIN
                               "W/TAmount":=ROUND(NetAmount*VATSetup."VAT %"/100,CSetup."Rounding Precision",Direction);
                                "W/Tax Amount":="W/TAmount";
                                NetAmount:=NetAmount-"W/TAmount";
                              "Net Amount":=Amount-"W/TAmount";
                             END;
                           END;
                         END;
                       END;
                    END
                  ELSE BEGIN
                  "Net Amount":=Amount;
                  NetAmount:=Amount;
                   IF "W/Tax Code"<>'' THEN BEGIN
                     IF Vendor.GET("Account No") THEN
                      IF VATSetup.GET(Vendor."VAT Bus. Posting Group","W/Tax Code") THEN BEGIN
                          "W/TAmount":=ROUND(NetAmount*VATSetup."VAT %"/100,CSetup."Rounding Precision",Direction);
                          "W/Tax Amount":="W/TAmount";
                           NetAmount:=NetAmount-"W/TAmount";
                          "Net Amount":=Amount-"W/TAmount";
                      END;
                    END;
                  END;
                 END;
                "Account Type"::"Bank Account":
                 "Net Amount":=Amount;
                END;

                /*///
                       //Confirm the Amount to be issued does not exceed the budget and amount Committed
                        //Get Budget for the G/L
                        GenLedSetup.GET;
                        GLAccount.SETFILTER(GLAccount."Budget Filter",GenLedSetup."Current Budget");
                        GLAccount.SETRANGE(GLAccount."No.","Account No");
                       //Get budget amount avaliable
                       GLAccount.SETRANGE(GLAccount."Date Filter",GenLedSetup."Current Budget Start Date",GenLedSetup."Current Budget End Date");
                        IF GLAccount.FIND('-') THEN BEGIN
                         GLAccount.CALCFIELDS(GLAccount."Budgeted Amount",GLAccount."Net Change");
                         BudgetAmount:=GLAccount."Budgeted Amount";
                         Expenses:=GLAccount."Net Change";
                         BudgetAvailable:=GLAccount."Budgeted Amount"-GLAccount."Net Change";
                        END;
                     //Get committed Amount
                     CommittedAmount:=0;
                     CommitmentEntries.RESET;
                     CommitmentEntries.SETCURRENTKEY(CommitmentEntries.Account);
                     CommitmentEntries.SETRANGE(CommitmentEntries.Account,"Account No");

                      PVHeader.RESET;
                      PVHeader.SETRANGE(PVHeader."No.",No);
                      IF PVHeader.FIND('-')THEN BEGIN
                       IF PVHeader.Date=0D THEN
                        ERROR('Please insert the Payment Voucher date');
                        CommitmentEntries.SETRANGE(CommitmentEntries."Commitment Date",GenLedSetup."Current Budget Start Date",
                                                  PVHeader.Date);
                        CommitmentEntries.CALCSUMS(CommitmentEntries."Committed Amount");
                        CommittedAmount:=CommitmentEntries."Committed Amount";

                        {IF LineBudget(No,"Account No.","Line No")THEN
                           MESSAGE('Line No %1 has been included in the Budget',"Line No")
                        ELSE}

                        IF Rec."Account Type" = "Account Type"::"G/L Account" THEN
                          IF CommittedAmount + Amount>BudgetAvailable THEN
                             ERROR('You have Exceeded Budget for G/L Account No %1 By %2 Budget Available %3 CommittedAmount %4'
                            ,"Account No",
                             ABS(BudgetAvailable - (CommittedAmount+Amount)),BudgetAvailable,CommittedAmount);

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
        field(12; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            CaptionClass = '1,1,1';
        }
        field(13; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            CaptionClass = '1,1,2';
        }
        field(14; "Applies to Doc. No"; Code[20])
        {

            trigger OnLookup()
            begin

                "Applies to Doc. No":='';
                  Amt:=0;
                  VATAmount:=0;
                 "W/TAmount":=0;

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
                     Amt:=Amt+ABS(CustLedger1.Amount);
                   UNTIL CustLedger1.NEXT=0;
                  END;

                IF Amt<>Amt THEN
                 //ERROR('Amount is not equal to the amount applied on the application PAGE');
                 IF Amount=0 THEN
                 Amount:=Amt;
                 VALIDATE(Amount);
                 "Applies to Doc. No":=CustLedger."Document No.";
                END ELSE BEGIN
                IF Amount<>ABS(CustLedger.Amount) THEN
                CustLedger.CALCFIELDS(CustLedger."Remaining Amount");
                 IF Amount=0 THEN
                Amount:=ABS(CustLedger."Remaining Amount");
                VALIDATE(Amount);
                "Applies to Doc. No":=CustLedger."Document No.";

                END;
                END;
                VALIDATE(Amount);
                END;

                "Account Type"::Vendor:
                BEGIN
                 VendLedger.RESET;
                 VendLedger.SETCURRENTKEY(VendLedger."Vendor No.",Open,"Document No.");
                 VendLedger.SETRANGE(VendLedger."Vendor No.","Account No");
                 VendLedger.SETRANGE(Open,TRUE);
                 VendLedger.CALCFIELDS("Remaining Amount");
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

                     NetAmount:=NetAmount+ABS(VendLedger1."Remaining Amount");

                   UNTIL VendLedger1.NEXT=0;
                  END;

                IF Amount<>Amount THEN
                 //ERROR('Amount is not equal to the amount applied on the application form');
                  IF Amount=0 THEN
                 Amount:=Amount;

                 VALIDATE(Amount);
                 "Applies to Doc. No":=VendLedger."Document No.";

                END ELSE BEGIN
                IF Amount<>ABS(VendLedger."Remaining Amount") THEN
                VendLedger.CALCFIELDS(VendLedger."Remaining Amount");
                 IF Amount=0 THEN
                Amount:=ABS(VendLedger."Remaining Amount");
                VALIDATE(Amount);
                "Applies to Doc. No":=VendLedger."Document No.";
                END;
                END;
                Amount:=ABS(VendLedger."Remaining Amount");
                VALIDATE(Amount);
                END;
                END;
            end;
        }
        field(15; "VAT Code"; Code[20])
        {
            TableRelation = "VAT Product Posting Group";

            trigger OnValidate()
            begin
                VALIDATE(Amount);
            end;
        }
        field(16; "W/Tax Code"; Code[20])
        {
            TableRelation = "VAT Product Posting Group";

            trigger OnValidate()
            begin
                VALIDATE(Amount);
            end;
        }
        field(17; "Retention Code"; Code[20])
        {
            TableRelation = "VAT Product Posting Group";
        }
        field(18; "VAT Amount"; Decimal)
        {
        }
        field(19; "W/Tax Amount"; Decimal)
        {
        }
        field(20; "Retention Amount"; Decimal)
        {
        }
        field(21; "Net Amount"; Decimal)
        {
        }
        field(22; "W/T VAT Code"; Code[20])
        {
            TableRelation = "VAT Product Posting Group";

            trigger OnValidate()
            begin
                VALIDATE(Amount);
            end;
        }
        field(23; "W/T VAT Amount"; Decimal)
        {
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
        TarriffCodes: Record "Petty Cash Lines1";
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
        CSetup: Record "Cash Management  Setup";
        Direction: Text[30];
        WTVATAmount: Decimal;
        VATSetup2: Record "VAT Posting Setup";
}

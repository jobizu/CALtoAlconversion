table 57002 "Petty Cash Lines"
{

    fields
    {
        field(1; No; Code[20])
        {
        }
        field(2; "Line No"; Integer)
        {
            AutoIncrement = true;
        }
        field(3; "Account Type"; Option)
        {
            OptionCaption = 'G/L Account,Customer,Vendor,Bank Account,Fixed Asset';
            OptionMembers = "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset";
        }
        field(4; "Account No"; Code[20])
        {
            TableRelation = if ("Account Type" = const("G/L Account")) "G/L Account" else if ("Account Type" = const("Fixed Asset")) "Fixed Asset" else if ("Account Type" = const(Customer)) Customer else if ("Account Type" = const("Bank Account")) "Bank Account Ledger Entry" else if ("Account Type" = const(Vendor)) Vendor;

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
                    Vendor.GET("Account No");
                    "Account Name":=Vendor.Name;
                   END;
                  "Account Type"::Customer:
                    BEGIN
                     Customer.GET("Account No");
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
                END;
                VALIDATE(Amount);
            end;
        }
        field(5; "Account Name"; Text[70])
        {
        }
        field(6; Description; Text[150])
        {
        }
        field(7; Amount; Decimal)
        {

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
                PettyCashHeader: Record Payments;
                TotalCommittedAmount: Decimal;
            begin
                /*
                            //Confirm the Amount to be issued does not exceed the budget and amount Committed
                        //Get Budget for the G/L
                   IF GLAccount.GET("Account No") THEN
                    IF GLAccount."Check Budget" THEN BEGIN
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

                      PettyCashHeader.RESET;
                      PettyCashHeader.SETRANGE(PettyCashHeader."No.",No);
                      IF PettyCashHeader.FIND('-')THEN BEGIN
                       IF PettyCashHeader.Date=0D THEN
                        ERROR('Please insert the Petty Cash date');
                        CommitmentEntries.SETRANGE(CommitmentEntries."Commitment Date",GenLedSetup."Current Budget Start Date",
                                                  PettyCashHeader.Date);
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
                   END;
                */
            end;
        }
        field(8; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            CaptionClass = '1,1,1';
        }
        field(9; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            CaptionClass = '1,1,2';
        }
        field(10; Committed; Boolean)
        {
        }
        field(11; "Actual Spent"; Decimal)
        {

            trigger OnValidate()
            begin
                "Remaining Amount":=Amount-"Actual Spent"-"Cash Receipt Amount";
            end;
        }
        field(12; "Cash Receipt Amount"; Decimal)
        {

            trigger OnValidate()
            begin
                //VALIDATE("Actual Spent");
            end;
        }
        field(13; "Remaining Amount"; Decimal)
        {
        }
        field(14; "Receipt No."; Code[20])
        {
            TableRelation = "Receipts Header1" where("Fully Allocated" = const(false), "Fully Allocated Imprest" = const(false), Posted = const(true));

            trigger OnValidate()
            begin
                ReceiptRec.RESET;
                ReceiptRec.SETRANGE("No.","Receipt No.");
                 IF ReceiptRec.FINDFIRST THEN
                   ReceiptRec.CALCFIELDS(Amount);
                "Cash Receipt Amount":=ReceiptRec.Amount;
                "Fully Allocated":=TRUE;
                //VALIDATE("Cash Receipt Amount");
            end;
        }
        field(15; "Fully Allocated"; Boolean)
        {
        }
        field(16; "Job Task No."; Code[20])
        {
        }
        field(17; "Job No."; Code[20])
        {
        }
        field(18; "Job Quantity"; Decimal)
        {
        }
        field(19; "Entry No"; Integer)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; No, "Line No", "Entry No")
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
        CustLedger: Record "Cust. Ledger Entry";
        CustLedger1: Record "Cust. Ledger Entry";
        ReceiptRec: Record "Receipts Header1";
}

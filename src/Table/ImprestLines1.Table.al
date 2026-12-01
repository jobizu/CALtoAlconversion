table 56002 "Imprest Lines1"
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
        field(3; "Account Type"; Option)
        {
            OptionCaption = 'G/L Account,Customer,Vendor,Bank Account,Fixed Asset,IC Partner';
            OptionMembers = "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner";
        }
        field(4; "Account No."; Code[20])
        {

            trigger OnValidate()
            begin
                VALIDATE(Amount);
            end;

            trigger OnLookup()
            begin

                CASE "Account Type" OF
                 "Account Type"::"G/L Account":
                  BEGIN
                   IF PAGE.RUNMODAL(18,GLAccount)=ACTION::LookupOK THEN BEGIN
                      GLAccount.TESTFIELD(GLAccount."Direct Posting",TRUE);
                     "Account No.":=GLAccount."No.";
                     "Account Name":=GLAccount.Name;
                   END;
                  END;
                 "Account Type"::Customer:
                  BEGIN
                   IF PAGE.RUNMODAL(22,Customer)=ACTION::LookupOK THEN BEGIN
                     "Account No.":=Customer."No.";
                     "Account Name":=Customer.Name;
                   END;
                  END;
                  "Account Type"::Vendor:
                  BEGIN
                   IF PAGE.RUNMODAL(27,Vendor)=ACTION::LookupOK THEN BEGIN
                    "Account No.":=Vendor."No.";
                    "Account Name":=Vendor.Name;
                   END;
                  END;
                  "Account Type"::"Bank Account":
                  BEGIN
                   IF PAGE.RUNMODAL(371,Bank)=ACTION::LookupOK THEN BEGIN
                     "Account No.":=Bank."No.";
                     "Account Name":=Bank.Name;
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
        field(5; "Account Name"; Text[100])
        {
        }
        field(6; Description; Text[200])
        {
        }
        field(7; Amount; Decimal)
        {

            trigger OnValidate()
            var
                GLAccount: Record "G/L Account";
                GenLedSetup: Record "Cash Management  Setup";
                BudgetAmount: Decimal;
                Expenses: Decimal;
                BudgetAvailable: Decimal;
                Committments: Record "Commitment Entries";
                CommittedAmount: Decimal;
                CommitmentEntries: Record "Commitment Entries";
                ImprestHeader: Record Payments1;
                TotalCommittedAmount: Decimal;
            begin


                  //Confirm the Amount to be issued does not exceed the budget and amount Committed
                   //Get Budget for the G/L
                   GenLedSetup.GET;
                   GLAccount.SETFILTER(GLAccount."Budget Filter",GenLedSetup."Current Budget");
                   GLAccount.SETRANGE(GLAccount."No.","Account No.");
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
                CommitmentEntries.SETRANGE(CommitmentEntries.Account,"Account No.");

                 ImprestHeader.RESET;
                 ImprestHeader.SETRANGE(ImprestHeader."No.",No);
                 IF ImprestHeader.FIND('-')THEN BEGIN
                  IF ImprestHeader.Date=0D THEN
                   ERROR('Please insert the imprest date');
                   CommitmentEntries.SETRANGE(CommitmentEntries."Commitment Date",GenLedSetup."Current Budget Start Date",
                                             ImprestHeader.Date);
                   CommitmentEntries.CALCSUMS(CommitmentEntries."Committed Amount");
                   CommittedAmount:=CommitmentEntries."Committed Amount";

                   /*IF LineBudget(No,"Account No.","Line No")THEN
                      MESSAGE('Line No %1 has been included in the Budget',"Line No")
                   ELSE*/
                   IF Rec."Account Type" = "Account Type"::"G/L Account" THEN
                     IF CommittedAmount + Amount>BudgetAvailable THEN
                        ERROR('You have Exceeded Budget for G/L Account No %1 By %2 Budget Available %3 CommittedAmount %4'
                       ,"Account No.",
                        ABS(BudgetAvailable - (CommittedAmount+Amount)),BudgetAvailable,CommittedAmount);

                 END;
            end;
        }
        field(8; "Applies- to Doc. No."; Code[20])
        {
        }
        field(9; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            CaptionClass = '1,1,1';
        }
        field(10; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            CaptionClass = '1,1,2';
        }
        field(11; "Actual Spent"; Decimal)
        {

            trigger OnValidate()
            begin
                //"Remaining Amount":=Amount-"Actual Spent";
            end;
        }
        field(12; "Remaining Amount"; Decimal)
        {
        }
        field(13; Committed; Boolean)
        {
        }
        field(14; "Transaction Type"; Code[20])
        {
            TableRelation = "Transaction Type";

            trigger OnValidate()
            begin
                /*
                IF TransType.GET("Transaction Type") THEN BEGIN
                   "Account Type":=TransType."Account Type";
                   "Account No.":=TransType."Account No.";
                   "Account Name":=TransType."Transaction Name";
                   END;
                VALIDATE(Amount);

                */
            end;
        }
        field(15; "Currency Code"; Code[20])
        {
            TableRelation = Currency;
        }
        field(16; "Currency Factor"; Decimal)
        {
        }
        field(17; "Amount LCY"; Decimal)
        {
        }
        field(18; "Expense Type"; Option)
        {
            OptionCaption = 'Accountable Expenses,Non-Accountable Expenses';
            OptionMembers = "Accountable Expenses","Non-Accountable Expenses";
        }
    }
    keys
    {
        key(Key1; No)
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
        Amt: Decimal;
        ImprestHeader: Record Payments1;
        TransType: Record "Transaction Types1";
}

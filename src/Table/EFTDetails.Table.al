table 57019 "EFT Details"
{
    // BC29: Page 'Missing Page 39004337' is missing
    // LookupPageId = "Missing Page 39004337";
    // BC29: Page 'Missing Page 39004337' is missing
    // DrillDownPageId = "Missing Page 39004337";

    fields
    {
        field(1; No; Code[20])
        {

            trigger OnValidate()
            begin
                IF No <> xRec.No THEN BEGIN
                  NoSetup.GET();
                  NoSeriesMgt.TestManual(NoSetup."EFT Details Nos.");
                  "No. Series" := '';
                END;
            end;
        }
        field(2; "Account No"; Code[20])
        {
            TableRelation = Vendor."No.";
            NotBlank = true;

            trigger OnValidate()
            begin
                IF Accounts.GET("Account No") THEN BEGIN
                //Block Payments
                IF (Accounts.Blocked = Accounts.Blocked::Payment) OR
                   (Accounts.Blocked = Accounts.Blocked::All) THEN
                ERROR('This account has been blocked from receiving payments. %1',"Account No");


                "Account Name":=Accounts.Name;
                "Destination Account Name":=COPYSTR(Accounts.Name,1,28);
                //"Account Type":=Accounts."Account Type";
                //"Member No":=Accounts."BOSA Account No";
                //"Staff No":=Accounts."Staff No";
                //Amount:=0;
                //Remarks:='STIMA';
                /*
                IF AccountTypes.GET(Accounts."Account Type") THEN BEGIN
                IF "Destination Account Type" = "Destination Account Type"::External THEN
                Charges:=AccountTypes."External EFT Charges"
                ELSE
                Charges:=AccountTypes."Internal EFT Charges";

                AccountTypes.TESTFIELD(AccountTypes."EFT Charges Account");
                "EFT Charges Account":=AccountTypes."EFT Charges Account";

                IF EFTHeader.GET("Header No") THEN BEGIN
                IF EFTHeader.RTGS = TRUE THEN BEGIN
                Charges:=AccountTypes."RTGS Charges";
                AccountTypes.TESTFIELD(AccountTypes."RTGS Charges Account");
                "EFT Charges Account":=AccountTypes."RTGS Charges Account";
                END;
                END;

                END;
                */
                END;




                VALIDATE("Destination Account Type");
            end;
        }
        field(3; "Account Name"; Code[100])
        {
        }
        field(4; "Account Type"; Code[20])
        {
        }
        field(7; Amount; Decimal)
        {

            trigger OnValidate()
            begin
                AvailableBal:=0;


                /*
                //Available Bal
                IF Accounts.GET("Account No") THEN BEGIN
                Accounts.CALCFIELDS(Accounts.Balance,Accounts."Uncleared Cheques",Accounts."ATM Transactions");
                IF AccountTypes.GET(Accounts."Account Type") THEN BEGIN
                AvailableBal:=Accounts.Balance-(Accounts."Uncleared Cheques"+Accounts."ATM Transactions"+Charges+AccountTypes."Minimum Balance");

                //Other EFT's
                {//PKK
                OtherEFT:=0;
                EFTDetails.RESET;
                EFTDetails.SETRANGE(EFTDetails."Header No","Header No");
                EFTDetails.SETRANGE(EFTDetails."Account No","Account No");
                IF EFTDetails.FIND('-') THEN BEGIN
                REPEAT
                IF EFTDetails.No <> No THEN
                OtherEFT:=OtherEFT+EFTDetails.Amount+EFTDetails.Charges;

                UNTIL EFTDetails.NEXT = 0;
                END;
                }//PKK

                AvailableBal:=AvailableBal-OtherEFT;


                IF Amount > AvailableBal THEN
                ERROR('EFT Amount cannot be more than the availble balance. %1 - %2',AvailableBal,"Account No");
                //Available Bal


                //Make EFT unavailable
                //{//PLEASE UNCOMMENT
                {Transactions.RESET;
                Transactions.SETRANGE(Transactions."Cheque No",No);
                IF Transactions.FIND('-') THEN
                Transactions.DELETEALL;

                Transactions.No:='';
                Transactions."Account No":="Account No";
                Transactions.VALIDATE(Transactions."Account No");
                IF Accounts."Account Type" = 'TWIGA' THEN
                Transactions."Transaction Type":='EFTT'
                ELSE IF Accounts."Account Type" = 'OMEGA' THEN
                Transactions."Transaction Type":='EFTMGA'
                ELSE
                Transactions."Transaction Type":='EFT';
                Transactions.VALIDATE(Transactions."Transaction Type");
                Transactions."Cheque No":=No;
                Transactions.Amount:=Amount;
                Transactions.Posted:=TRUE;
                Transactions.INSERT(TRUE);
                //}//PLEASE UNCOMMENT
                //Make EFT unavailable

                END ELSE
                ERROR('Account type not found.');
                END} ELSE
                ERROR('Account No. not found.');
                */
            end;
        }
        field(8; "No. Series"; Code[10])
        {
            TableRelation = "No. Series";
            Caption = 'No. Series';
            Editable = false;
        }
        field(11; "Destination Account No"; Code[20])
        {
            TableRelation = if ("Destination Account Type" = const("Internal")) Vendor."No.";

            trigger OnValidate()
            begin
                IF AccountHolders.GET("Destination Account No") THEN BEGIN
                "Destination Account Name":=AccountHolders.Name;
                END;
            end;
        }
        field(12; "Destination Account Name"; Text[30])
        {

            trigger OnValidate()
            begin
                IF STRLEN("Destination Account Name") > 28 THEN
                ERROR('Destintion account name cannot be more than 28 characters.');
            end;
        }
        field(13; "Destination Account Type"; Option)
        {
            OptionMembers = External,"Internal";

            trigger OnValidate()
            begin

                IF Accounts.GET("Account No") THEN BEGIN
                /*IF AccountTypes.GET(Accounts."Account Type") THEN BEGIN
                IF "Destination Account Type" = "Destination Account Type"::External THEN
                Charges:=AccountTypes."External EFT Charges"
                ELSE
                Charges:=AccountTypes."Internal EFT Charges";
                AccountTypes.TESTFIELD(AccountTypes."EFT Charges Account");
                "EFT Charges Account":=AccountTypes."EFT Charges Account";


                IF EFTHeader.GET("Header No") THEN BEGIN
                IF EFTHeader.RTGS = TRUE THEN BEGIN
                Charges:=AccountTypes."RTGS Charges";
                AccountTypes.TESTFIELD(AccountTypes."RTGS Charges Account");
                "EFT Charges Account":=AccountTypes."RTGS Charges Account";
                END;
                END;

                END;*/
                END;
            end;
        }
        field(14; Transferred; Boolean)
        {
        }
        field(15; "Date Transferred"; Date)
        {
        }
        field(16; "Time Transferred"; Time)
        {
        }
        field(17; "Transferred By"; Text[20])
        {
        }
        field(18; "Date Entered"; Date)
        {
        }
        field(19; "Time Entered"; Time)
        {
        }
        field(20; "Entered By"; Text[20])
        {
        }
        field(21; Remarks; Text[150])
        {
        }
        field(22; "Payee Bank Name"; Text[200])
        {
        }
        field(23; "Bank No"; Code[20])
        {
            // BC29: Table 'Missing Table 39005998' is missing
            // TableRelation = "Missing Table 39005998".Field1;

            trigger OnValidate()
            begin
                /*BanksList.RESET;
                BanksList.SETRANGE(BanksList.Code,"Bank No");
                IF BanksList.FIND('-') THEN BEGIN
                "Payee Bank Name":=BanksList."Bank Name";
                END;*/
            end;
        }
        field(24; Charges; Decimal)
        {
        }
        field(25; "Header No"; Code[20])
        {
            TableRelation = "EFT Header".No;
        }
        field(26; "Member No"; Code[20])
        {
        }
        field(27; "Amount Text"; Text[20])
        {
        }
        field(28; ExportFormat; Text[78])
        {
        }
        field(29; EAccNo; Text[20])
        {
        }
        field(30; EBankCode; Text[6])
        {
        }
        field(31; EAccName; Text[32])
        {
        }
        field(32; EAmount; Text[10])
        {
        }
        field(33; EReff; Text[5])
        {
        }
        field(34; "Staff No"; Code[20])
        {
        }
        field(35; "Over Drawn"; Boolean)
        {
        }
        field(37; Primary; Decimal)
        {
        }
        field(38; "Standing Order No"; Code[20])
        {
        }
        field(39; "EFT Type"; Option)
        {
            OptionMembers = Normal,"ATM EFT";
        }
        field(40; "EFT Charges Account"; Code[20])
        {
            TableRelation = "G/L Account"."No.";
        }
        field(41; "Standing Order Register No"; Code[20])
        {
        }
        field(42; "Don't Charge"; Boolean)
        {
        }
        field(43; "Phone No."; Text[50])
        {
        }
        field(44; "Not Available"; Boolean)
        {
        }
    }
    keys
    {
        key(Key1; "Header No", "Account No", "Destination Account No", No)
        {
            SumIndexFields = Amount;
            Clustered = true;
        }
        key(Key2; "Header No", No)
        {
        }
        key(Key3; "Staff No")
        {
        }
        key(Key4; "Account No", "Not Available", Transferred)
        {
            SumIndexFields = Amount;
        }
        key(Key5; "Date Entered")
        {
            SumIndexFields = Amount;
        }
    }

    var
        NoSetup: Record "Cash Management Setup";
        NoSeriesMgt: Codeunit "No. Series";
        Accounts: Record Vendor;
        Members: Record Vendor;
        AccountHolders: Record Vendor;
        Banks: Record "Bank Account";
        BanksList: Record "Bank Account";
        StLen: Integer;
        GenAmount: Text[50];
        FundsTransferDetails: Record "EFT Details";
        MinimumAccBal: Decimal;
        EFTCHG: Decimal;
        GenLedgerSetup: Record "General Ledger Setup";
        ATMBalance: Decimal;
        TotalUnprocessed: Decimal;
        AccBal: Decimal;
        AvailableBal: Decimal;
        EFTDetails: Record "EFT Details";
        OtherEFT: Decimal;
        EFTHeader: Record "EFT Header";

    trigger OnInsert()
    begin
        IF No = '' THEN BEGIN
        NoSetup.GET();
        NoSetup.TESTFIELD(NoSetup."EFT Details Nos.");
        if No = '' then begin
            "No. Series" := NoSetup."EFT Details Nos.";
            if NoSeriesMgt.AreRelated(NoSetup."EFT Details Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series";
            No := NoSeriesMgt.GetNextNo("No. Series", 0D);
        end else
            NoSeriesMgt.TestManual(NoSetup."EFT Details Nos.");
        END;

        "Date Entered":=TODAY;
        "Time Entered":=TIME;
        "Entered By":=USERID;
    end;

    trigger OnModify()
    begin
        IF Transferred = TRUE THEN
        ERROR('You cannot modify an already posted record.');
    end;

    trigger OnDelete()
    begin
        IF Transferred = TRUE THEN
        ERROR('You cannot modify an already posted record.');
        /*
        Transactions.RESET;
        Transactions.SETRANGE(Transactions."Cheque No",No);
        //Transactions.SETRANGE(Transactions."Transaction Type",'EFT');
        //Transactions.SETRANGE(Transactions."Account No","Account No");
        IF Transactions.FIND('-') THEN
        Transactions.DELETEALL;

        Transactions.RESET;
        Transactions.SETRANGE(Transactions."Cheque No",No);
        //Transactions.SETRANGE(Transactions."Transaction Type",'EFTT');
        //Transactions.SETRANGE(Transactions."Account No","Account No");
        IF Transactions.FIND('-') THEN
        Transactions.DELETEALL;
        */
    end;
}

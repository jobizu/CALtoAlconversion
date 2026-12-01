codeunit 57000 "Payments-Post"
{

    trigger OnRun()
    begin
    end;

    var
        Batch: Record "Gen. Journal Batch";
        CMSetup: Record "Cash Management Setup";
        Text000: Label 'There is a remaining amount of %1 are you sure you want to create a receipt for this amount?';
        Text001: Label '&Post and Create &Receipt,&Post';
        Text002: Label 'Are you sure you want to post Imprest No %1 ?';
        Text102: Label 'Are you sure you want to Send Imprest No %1?';
        Text003: Label 'The Imprest No %1  has not been fully approved';
        Text004: Label 'The Imprest Lines are empty';
        Text005: Label 'Amount cannot be zero';
        Text006: Label 'Imprest %1 has been posted';
        Text007: Label 'Are u sure u want to post Imprest Surrender No. %1 ?';
        Text008: Label 'The Imprest Surrender No. %1 has not been fully approved';
        Text009: Label 'The Imprest Surrender Lines are empty';
        Text010: Label 'Imprest %1 has been surrendered';
        Text011: Label 'Are you sure tou want to post Imprest Memo %1 ?';
        Text012: Label 'The Imprest Memo amount is zero';
        Text013: Label 'The Imprest Memo has already been posted';
        Tariffs: Record "Tariff Codes1";
        OnesText: array[20] of Text[30];
        TensText: array[10] of Text[30];
        ExponentText: array[5] of Text[30];
        NumberText: array[2] of Text[80];
        CurrencyCodeText: Code[10];
        Text014: Label 'Are you sure you want to post petty cash surrender No %1 ?';
        Text015: Label 'Petty Cash %1 has been surrendered';
        Text016: Label 'Actual amount spent cannot be zero';
        Text017: Label 'Are you sure you want to post receipt no. %1 ?';
        Text018: Label 'The receipt is already posted';
        WText001: Label 'Last Check No. must be filled in.';
        WText002: Label 'Filters on %1 and %2 are not allowed.';
        WText003: Label 'XXXXXXXXXXXXXXXX';
        WText004: Label 'must be entered.';
        WText005: Label 'The Bank Account and the General Journal Line must have the same currency.';
        WText006: Label 'Salesperson';
        WText007: Label 'Purchaser';
        WText008: Label 'Both Bank Accounts must have the same currency.';
        WText009: Label 'Our Contact';
        WText010: Label 'XXXXXXXXXX';
        WText011: Label 'XXXX';
        WText012: Label 'XX.XXXXXXXXXX.XXXX';
        WText013: Label '%1 already exists.';
        WText014: Label 'Check for %1 %2';
        WText015: Label 'Payment';
        WText016: Label 'In the Check report, One Check per Vendor and Document No.\';
        WText017: Label 'must not be activated when Applies-to ID is specified in the journal lines.';
        WText018: Label 'XXX';
        WText019: Label 'Total';
        WText020: Label 'The total amount of check %1 is %2. The amount must be positive.';
        WText021: Label 'VOID VOID VOID VOID VOID VOID VOID VOID VOID VOID VOID VOID VOID VOID VOID VOID';
        WText022: Label 'NON-NEGOTIABLE';
        WText023: Label 'Test print';
        WText024: Label 'XXXX.XX';
        WText025: Label 'XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX';
        WText026: Label 'ZERO';
        WText027: Label 'HUNDRED';
        WText028: Label 'AND';
        WText029: Label '%1 results in a written number that is too long.';
        WText030: Label ' is already applied to %1 %2 for customer %3.';
        WText031: Label ' is already applied to %1 %2 for vendor %3.';
        WText032: Label 'ONE';
        WText033: Label 'TWO';
        WText034: Label 'THREE';
        WText035: Label 'FOUR';
        WText036: Label 'FIVE';
        WText037: Label 'SIX';
        WText038: Label 'SEVEN';
        WText039: Label 'EIGHT';
        WText040: Label 'NINE';
        WText041: Label 'TEN';
        WText042: Label 'ELEVEN';
        WText043: Label 'TWELVE';
        WText044: Label 'THIRTEEN';
        WText045: Label 'FOURTEEN';
        WText046: Label 'FIFTEEN';
        WText047: Label 'SIXTEEN';
        WText048: Label 'SEVENTEEN';
        WText049: Label 'EIGHTEEN';
        WText050: Label 'NINETEEN';
        WText051: Label 'TWENTY';
        WText052: Label 'THIRTY';
        WText053: Label 'FORTY';
        WText054: Label 'FIFTY';
        WText055: Label 'SIXTY';
        WText056: Label 'SEVENTY';
        WText057: Label 'EIGHTY';
        WText058: Label 'NINETY';
        WText059: Label 'THOUSAND';
        WText060: Label 'MILLION';
        WText061: Label 'BILLION';
        Acct: Record "G/L Account";
        Imprest1: Record Payments;
        Text019: Label 'Are you sure tou want to post Imprest Memo Surrender %1 ?';
        Text020: Label 'The Imprest Memo has already been surrendered';
        Text021: Label 'Are you sure you want to post Staff Claim %1?';
        text022: Label 'Staff claim amount cannot be 0. Please confirm the amount and try again.';
        Text023: Label 'Staff claim must be fully approved before posting';
        text024: Label 'Are you sure you want to post staff claim No. %1?';
        NoSeries: Code[30];
        BankAccountLedgerEntry: Record "Bank Account Ledger Entry";
        NetAmount: Decimal;
        i: Integer;

    procedure "Post Payment Voucher"(PV: Record Payments)
    var
        PVLines: Record "PV Lines";
        GenJnLine: Record "Gen. Journal Line";
        LineNo: Integer;
        VATSetup: Record "VAT Posting Setup";
        GLAccount: Record "G/L Account";
        Customer: Record Customer;
        Vendor: Record Vendor;
        GLEntry: Record "G/L Entry";
        CMSetup: Record "Cash Management Setup";
        BudgetCommitment: Record "Budget Commitment";
        GLEntryrec: Record "Vendor Ledger Entry";
    begin
        IF CONFIRM('Are you sure you want to post the Payment Voucher No. '+PV."No."+' ?')=TRUE THEN BEGIN
        IF PV.Status<>PV.Status::Released THEN
         ERROR('The Payment Voucher No %1 has not been fully approved',PV."No.");
        IF PV.Posted THEN
         ERROR('Payment Voucher %1 has been posted',PV."No.");
        PV.TESTFIELD(Date);
        PV.TESTFIELD("Paying Bank Account");
        PV.TESTFIELD(PV.Payee);
        PV.TESTFIELD(PV."Pay Mode");
        PV.TESTFIELD(PV."Posting Date");
        IF PV."Pay Mode"='CHEQUE' THEN BEGIN
        PV.TESTFIELD(PV."Cheque No");
        PV.TESTFIELD(PV."Cheque Date");
        END;

        PV.CALCFIELDS(PV."Total Retention Amount");
        //Check Lines
          PV.CALCFIELDS("Total Amount");
          IF PV."Total Amount"=0 THEN
          ERROR('Amount is cannot be zero');
          PVLines.RESET;
          PVLines.SETRANGE(PVLines.No,PV."No.");
          IF NOT PVLines.FINDLAST THEN
          ERROR('Payment voucher Lines cannot be empty');

          CMSetup.GET();
          // Delete Lines Present on the General Journal Line
          GenJnLine.RESET;
          GenJnLine.SETRANGE(GenJnLine."Journal Template Name",CMSetup."PV Journal Template");
          GenJnLine.SETRANGE(GenJnLine."Journal Batch Name",CMSetup."PV Journal Batch Name");
          GenJnLine.DELETEALL;

        /*
          Batch.INIT;
          IF CMSetup.GET() THEN
          Batch."Journal Template Name":=CMSetup."Payment Voucher Template";
          Batch.Name:=PV."No.";
          IF NOT Batch.GET(Batch."Journal Template Name",Batch.Name) THEN
          Batch.INSERT;
        */
        //Bank Entries

        LineNo:=LineNo+10000;
        PV.CALCFIELDS(PV."Total Amount");
        PVLines.RESET;
        PVLines.SETRANGE(PVLines.No,PV."No.");
        PVLines.VALIDATE(PVLines.Amount);
        PVLines.CALCSUMS(PVLines.Amount);
        PVLines.CALCSUMS(PVLines."W/Tax Amount");
        PVLines.CALCSUMS(PVLines."VAT Amount");
        PVLines.CALCSUMS(PVLines."Retention  Amount");
        PVLines.CALCSUMS(PVLines."Net Amount");
        PVLines.CALCSUMS(PVLines."Amount Paid");
        IF PVLines."Amount Paid"=PVLines."Net Amount" THEN

        MESSAGE('',PVLines."Amount Paid");
        ///get exact amounts from pv lines
        NetAmount:=PVLines."Net Amount";

        GenJnLine.INIT;
        IF CMSetup.GET THEN
        GenJnLine."Journal Template Name":=CMSetup."PV Journal Template";
        GenJnLine."Journal Batch Name":=CMSetup."PV Journal Batch Name";
        GenJnLine."Line No.":=LineNo;
        GenJnLine."Account Type":=GenJnLine."Account Type"::"Bank Account";
        GenJnLine."Document Type":=PV."Document Type";
        GenJnLine."Account No.":=PV."Paying Bank Account";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
         IF PV.Date=0D THEN
          ERROR('You must specify the PV date');
        GenJnLine."Posting Date":=PV."Posting Date";
        GenJnLine."Document No.":=PV."No.";
        GenJnLine."External Document No.":=PV."Cheque No";
        GenJnLine."Payment Method Code":=PV."Pay Mode";
        GenJnLine.Description:='Pay :'+PV."Payment Narration";
        //GenJnLine.Amount:=-PV."Total Net Amount";
        PVLines.CALCSUMS(PVLines."Net Amount");
        //GenJnLine.Amount:=-ROUND(PVLines."Net Amount",0.01,'<');
        GenJnLine.Amount:=-FundRounding(PVLines."Net Amount");
        GenJnLine.VALIDATE("Currency Code");
        GenJnLine.VALIDATE(GenJnLine.Amount);
        //GenJnLine."Pay Mode":=PV."Pay Mode";
        //IF PV."Pay Mode"='CHEQUE' THEN
        //GenJnLine."Cheque Date":=PV."Cheque Date";




        GenJnLine."Shortcut Dimension 1 Code":=PV."Shortcut Dimension 1 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
        GenJnLine."Shortcut Dimension 2 Code":=PV."Shortcut Dimension 2 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");

        GenJnLine."Dimension Set ID":=PV."Dimension Set ID";
        GenJnLine.VALIDATE(GenJnLine."Dimension Set ID");

        IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;

        //PV Lines Entries
        PVLines.RESET;
        PVLines.SETRANGE(PVLines.No,PV."No.");
        IF PVLines.FINDFIRST THEN BEGIN
        REPEAT
        //PVLines.VALIDATE(PVLines.Amount);
        //PVLines.VALIDATE(PVLines."Retention  Amount");
        LineNo:=LineNo+10000;
        GenJnLine.INIT;
        IF CMSetup.GET THEN
        GenJnLine."Journal Template Name":=CMSetup."PV Journal Template";
        GenJnLine."Journal Batch Name":=CMSetup."PV Journal Batch Name";
        GenJnLine."Line No.":=LineNo;
        GenJnLine."Account Type":=PVLines."Account Type";
        GenJnLine."Account No.":=PVLines."Account No";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
         IF PV."Posting Date"=0D THEN
          ERROR('You must specify the PV date');
        GenJnLine."Posting Date":=PV."Posting Date";
        GenJnLine."Document No.":=PV."No.";
        GenJnLine."External Document No.":=PV."Cheque No";
        GenJnLine."Payment Method Code":=PV."Pay Mode";
        GenJnLine.Description:='Pay To:'+PV."Payment Narration";
        //GenJnLine."Description 2":=PV."On behalf of";
        //GenJnLine.Amount:=ROUND(PVLines."Net Amount",0.01,'>');
        GenJnLine.Amount:=FundRounding(PVLines."Net Amount");
        IF PV."Pay Mode"='CHEQUE' THEN
        //GenJnLine."Pay Mode":=PV."Pay Mode";
        GenJnLine."Currency Code":=PV."Currency Code";
        GenJnLine.VALIDATE("Currency Code");
        GenJnLine.VALIDATE(GenJnLine.Amount);


        //Payment Vouchers With Part Payment David.




        //add jobs if g/l account and income statement account

        IF GenJnLine."Account Type"=GenJnLine."Account Type"::"G/L Account" THEN BEGIN
        IF Acct.GET(GenJnLine."Account No.") THEN BEGIN
        IF Acct."Income/Balance"=Acct."Income/Balance"::"Income Statement" THEN BEGIN
        GenJnLine."Job No.":=PV.Project;
        GenJnLine."Job Task No.":=PV."Job Task No.";
        GenJnLine."Job Quantity":=1;

        GenJnLine.VALIDATE(GenJnLine."Job No.");
        GenJnLine.VALIDATE(GenJnLine."Job Task No.");
        GenJnLine.VALIDATE(GenJnLine."Job Quantity");
        END;
        END;
        END;
        //end jobs

        GenJnLine."Shortcut Dimension 1 Code":=PVLines."Shortcut Dimension 1 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
        GenJnLine."Shortcut Dimension 2 Code":=PVLines."Shortcut Dimension 2 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");

        GenJnLine."Dimension Set ID":=PV."Dimension Set ID";
        GenJnLine.VALIDATE(GenJnLine."Dimension Set ID");

        //application only to type Vendor
        IF GenJnLine."Account Type"=GenJnLine."Account Type"::Vendor THEN BEGIN
        GLEntryrec.RESET;
        GLEntryrec.SETRANGE("Document No.",PVLines."Applies to Doc. No");
        GLEntryrec.SETRANGE(Open,TRUE);
        IF GLEntryrec.FINDSET THEN BEGIN
        GenJnLine."Applies-to Doc. Type":=GLEntryrec."Applies-to Doc. Type";
        END ELSE
        GenJnLine."Applies-to Doc. Type":=GenJnLine."Applies-to Doc. Type"::Invoice;
        GenJnLine."Applies-to Doc. No.":=PVLines."Applies to Doc. No";
        GenJnLine.VALIDATE(GenJnLine."Applies-to Doc. No.");
        END;
        /*
        //GenJnLine."Applies-to Doc. Type":=GenJnLine."Applies-to Doc. Type"::Invoice;
        GenJnLine."Applies-to Doc. No.":=PVLines."Applies to Doc. No";
        GenJnLine.VALIDATE(GenJnLine."Applies-to Doc. No.");
        */
        IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;

        // VAT withheld

        IF PVLines."VAT Withheld Amount">0 THEN
        Tariffs.GET(PVLines."VAT Withheld Code");

        LineNo:=LineNo+10000;
        GenJnLine.INIT;
        IF CMSetup.GET THEN
        GenJnLine."Journal Template Name":=CMSetup."PV Journal Template";
        GenJnLine."Journal Batch Name":=CMSetup."PV Journal Batch Name";
        GenJnLine."Line No.":=LineNo;
        GenJnLine."Account Type":=Tariffs."Account Type";
        GenJnLine."Account No.":=Tariffs."Account No.";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
         IF PV."Posting Date"=0D THEN
          ERROR('You must specify the PV date');
        GenJnLine."Posting Date":=PV."Posting Date";
        GenJnLine."Document No.":=PV."No.";
        //GenJnLine."Document Type":=GenJnLine."Document Type"::Payment;
        GenJnLine."External Document No.":=PV."Cheque No";
        GenJnLine."Payment Method Code":=PV."Pay Mode";
        GenJnLine.Description:=PV.Payee+'-VAT Withheld';
        //GenJnLine."Description 2":=PV."On behalf of";
        //GenJnLine.Amount:=-ROUND(PVLines."VAT Withheld Amount",0.01,'>');
        GenJnLine.Amount:=-FundRounding(PVLines."VAT Withheld Amount");
        IF PV."Pay Mode"='CHEQUE' THEN
        //GenJnLine."Pay Mode":=PV."Pay Mode";
        GenJnLine."Currency Code":=PV."Currency Code";
        GenJnLine.VALIDATE("Currency Code");
        GenJnLine.VALIDATE(GenJnLine.Amount);

        GenJnLine."Shortcut Dimension 1 Code":=PVLines."Shortcut Dimension 1 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
        GenJnLine."Shortcut Dimension 2 Code":=PVLines."Shortcut Dimension 2 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");

        GenJnLine."Dimension Set ID":=PV."Dimension Set ID";
        GenJnLine.VALIDATE(GenJnLine."Dimension Set ID");
        //GenJnLine."Applies-to Doc. Type":=GenJnLine."Applies-to Doc. Type"::Invoice;
        //GenJnLine."Applies-to Doc. No.":=PVLines."Applies to Doc. No";
        //GenJnLine.VALIDATE(GenJnLine."Applies-to Doc. No.");

        IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;

        LineNo:=LineNo+10000;
        GenJnLine.INIT;
        IF CMSetup.GET THEN
        GenJnLine."Journal Template Name":=CMSetup."PV Journal Template";
        GenJnLine."Journal Batch Name":=CMSetup."PV Journal Batch Name";
        GenJnLine."Line No.":=LineNo;
        GenJnLine."Account Type":=PVLines."Account Type";
        GenJnLine."Account No.":=PVLines."Account No";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
         IF PV."Posting Date"=0D THEN
          ERROR('You must specify the PV date');
        GenJnLine."Posting Date":=PV."Posting Date";
        GenJnLine."Document No.":=PV."No.";
        GenJnLine."External Document No.":=PV."Cheque No";
        GenJnLine."Payment Method Code":=PV."Pay Mode";
        GenJnLine.Description:='VAT WITHHELD:';
        //GenJnLine."Description 2":=PV."On behalf of";
        //GenJnLine.Amount:=PVLines.Amount;
        //GenJnLine.Amount:=ROUND(PVLines."VAT Withheld Amount",0.01,'>');
        GenJnLine.Amount:=FundRounding(PVLines."VAT Withheld Amount");
        IF PV."Pay Mode"='CHEQUE' THEN
        //GenJnLine."Pay Mode":=PV."Pay Mode";
        GenJnLine."Currency Code":=PV."Currency Code";
        GenJnLine.VALIDATE("Currency Code");
        GenJnLine.VALIDATE(GenJnLine.Amount);

        GenJnLine."Shortcut Dimension 1 Code":=PVLines."Shortcut Dimension 1 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
        GenJnLine."Shortcut Dimension 2 Code":=PVLines."Shortcut Dimension 2 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");

        GenJnLine."Dimension Set ID":=PV."Dimension Set ID";
        GenJnLine.VALIDATE(GenJnLine."Dimension Set ID");

        //GenJnLine."Applies-to Doc. Type":=GenJnLine."Applies-to Doc. Type"::Invoice;
        GenJnLine."Applies-to Doc. No.":=PVLines."Applies to Doc. No";
        GenJnLine.VALIDATE(GenJnLine."Applies-to Doc. No.");


        IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;

        //cc//levy
        // VAT withheld

        IF PVLines.Amount >0 THEN
        IF PVLines."Proc. Levy 0.03%  Code"<>'' THEN
        Tariffs.GET(PVLines."Proc. Levy 0.03%  Code");

        LineNo:=LineNo+10000;
        GenJnLine.INIT;
        IF CMSetup.GET THEN
        GenJnLine."Journal Template Name":=CMSetup."PV Journal Template";
        GenJnLine."Journal Batch Name":=CMSetup."PV Journal Batch Name";
        GenJnLine."Line No.":=LineNo;
        GenJnLine."Account Type":=Tariffs."Account Type";
        GenJnLine."Account No.":=Tariffs."Account No.";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
         IF PV."Posting Date"=0D THEN
          ERROR('You must specify the PV date');
        GenJnLine."Posting Date":=PV."Posting Date";
        GenJnLine."Document No.":=PV."No.";
        //GenJnLine."Document Type":=GenJnLine."Document Type"::Payment;
        GenJnLine."External Document No.":=PV."Cheque No";
        GenJnLine."Payment Method Code":=PV."Pay Mode";
        GenJnLine.Description:=PV.Payee+'-Proc. Levy Withheld';
        //GenJnLine."Description 2":=PV."On behalf of";
        //GenJnLine.Amount:=-ROUND(PVLines."VAT Withheld Amount",0.01,'>');
        GenJnLine.Amount:=-FundRounding(PVLines."Proc. Levy 0.03% Amount");
        IF PV."Pay Mode"='CHEQUE' THEN
        //GenJnLine."Pay Mode":=PV."Pay Mode";
        GenJnLine."Currency Code":=PV."Currency Code";
        GenJnLine.VALIDATE("Currency Code");
        GenJnLine.VALIDATE(GenJnLine.Amount);

        GenJnLine."Shortcut Dimension 1 Code":=PVLines."Shortcut Dimension 1 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
        GenJnLine."Shortcut Dimension 2 Code":=PVLines."Shortcut Dimension 2 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");

        GenJnLine."Dimension Set ID":=PV."Dimension Set ID";
        GenJnLine.VALIDATE(GenJnLine."Dimension Set ID");
        //GenJnLine."Applies-to Doc. Type":=GenJnLine."Applies-to Doc. Type"::Invoice;
        //GenJnLine."Applies-to Doc. No.":=PVLines."Applies to Doc. No";
        //GenJnLine.VALIDATE(GenJnLine."Applies-to Doc. No.");

        IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;

        LineNo:=LineNo+10000;
        GenJnLine.INIT;
        IF CMSetup.GET THEN
        GenJnLine."Journal Template Name":=CMSetup."PV Journal Template";
        GenJnLine."Journal Batch Name":=CMSetup."PV Journal Batch Name";
        GenJnLine."Line No.":=LineNo;
        GenJnLine."Account Type":=PVLines."Account Type";
        GenJnLine."Account No.":=PVLines."Account No";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
         IF PV."Posting Date"=0D THEN
          ERROR('You must specify the PV date');
        GenJnLine."Posting Date":=PV."Posting Date";
        GenJnLine."Document No.":=PV."No.";
        GenJnLine."External Document No.":=PV."Cheque No";
        GenJnLine."Payment Method Code":=PV."Pay Mode";
        GenJnLine.Description:='Proc. Levy WITHHELD:';
        //GenJnLine."Description 2":=PV."On behalf of";
        //GenJnLine.Amount:=PVLines.Amount;
        //GenJnLine.Amount:=ROUND(PVLines."VAT Withheld Amount",0.01,'>');
        GenJnLine.Amount:=FundRounding(PVLines."Proc. Levy 0.03% Amount");
        IF PV."Pay Mode"='CHEQUE' THEN
        //GenJnLine."Pay Mode":=PV."Pay Mode";
        GenJnLine."Currency Code":=PV."Currency Code";
        GenJnLine.VALIDATE("Currency Code");
        GenJnLine.VALIDATE(GenJnLine.Amount);

        GenJnLine."Shortcut Dimension 1 Code":=PVLines."Shortcut Dimension 1 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
        GenJnLine."Shortcut Dimension 2 Code":=PVLines."Shortcut Dimension 2 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");

        GenJnLine."Dimension Set ID":=PV."Dimension Set ID";
        GenJnLine.VALIDATE(GenJnLine."Dimension Set ID");

        //GenJnLine."Applies-to Doc. Type":=GenJnLine."Applies-to Doc. Type"::Invoice;
        GenJnLine."Applies-to Doc. No.":=PVLines."Applies to Doc. No";
        GenJnLine.VALIDATE(GenJnLine."Applies-to Doc. No.");


        IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;
         //cc end of proc levy.
        //Posting of Advance Recovery David & Spencer

        IF PV."Advance Recovery" <>0 THEN
        LineNo:=LineNo+10000;
        GenJnLine.INIT;
        IF CMSetup.GET THEN
        GenJnLine."Journal Template Name":=CMSetup."PV Journal Template";
        GenJnLine."Journal Batch Name":=CMSetup."PV Journal Batch Name";
        GenJnLine."Line No.":=LineNo;
        GenJnLine."Account Type":=PV."Account Type";
        GenJnLine."Account No.":=PV."Account No.";

        GenJnLine.VALIDATE(GenJnLine."Account No.");
         IF PV."Posting Date"=0D THEN
        ERROR('You must specify the PV posting date');
        GenJnLine."Posting Date":=PV."Posting Date";
        GenJnLine."Document No.":=PV."No.";
        GenJnLine."External Document No.":=PV."Cheque No";
        GenJnLine."Payment Method Code":=PV."Pay Mode";
        GenJnLine.Description:=PV.Payee+'-AdA';
        //GenJnLine."Description 2":=PV."On behalf of";
        //MESSAGE('%1',PV."Advance Recovery");
        //GenJnLine.Amount:=-ROUND(PV."Advance Recovery",0.01,'>');
        GenJnLine.Amount:=-FundRounding(PV."Advance Recovery");
        IF PV."Pay Mode"='CHEQUE' THEN
        //GenJnLine."Pay Mode":=PV."Pay Mode";
        GenJnLine."Currency Code":=PV."Currency Code";
        GenJnLine.VALIDATE("Currency Code");
        GenJnLine.VALIDATE(GenJnLine.Amount);

        GenJnLine."Shortcut Dimension 1 Code":=PVLines."Shortcut Dimension 1 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
        GenJnLine."Shortcut Dimension 2 Code":=PVLines."Shortcut Dimension 2 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");

        GenJnLine."Dimension Set ID":=PV."Dimension Set ID";
        GenJnLine.VALIDATE(GenJnLine."Dimension Set ID");
        //GenJnLine."Applies-to Doc. Type":=GenJnLine."Applies-to Doc. Type"::Invoice;
        //GenJnLine."Applies-to Doc. No.":=PVLines."Applies to Doc. No";
        //GenJnLine.VALIDATE(GenJnLine."Applies-to Doc. No.");

        IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;

        LineNo:=LineNo+10000;
        GenJnLine.INIT;
        IF CMSetup.GET THEN
        GenJnLine."Journal Template Name":=CMSetup."PV Journal Template";
        GenJnLine."Journal Batch Name":=CMSetup."PV Journal Batch Name";
        GenJnLine."Line No.":=LineNo;
        GenJnLine."Account Type":=PVLines."Account Type";
        GenJnLine."Account No.":=PVLines."Account No";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
         IF PV."Posting Date"=0D THEN
          ERROR('You must specify the Posting PV date');
        GenJnLine."Posting Date":=PV."Posting Date";
        GenJnLine."Document No.":=PV."No.";
        GenJnLine."External Document No.":=PV."Cheque No";
        GenJnLine."Payment Method Code":=PV."Pay Mode";
        GenJnLine.Description:='Advance Recovery Amount:';
        //GenJnLine."Description 2":=PV."On behalf of";
        //GenJnLine.Amount:=PVLines.Amount;
        //GenJnLine.Amount:=PVLines."Retention  Amount";
        //GenJnLine.Amount:=ROUND(PV."Advance Recovery",1.01,'>');
        GenJnLine.Amount:=FundRounding(PV."Advance Recovery");
        IF PV."Pay Mode"='CHEQUE' THEN
        //GenJnLine."Pay Mode":=PV."Pay Mode";
        GenJnLine."Currency Code":=PV."Currency Code";
        GenJnLine.VALIDATE("Currency Code");
        GenJnLine.VALIDATE(GenJnLine.Amount);

        GenJnLine."Shortcut Dimension 1 Code":=PVLines."Shortcut Dimension 1 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
        GenJnLine."Shortcut Dimension 2 Code":=PVLines."Shortcut Dimension 2 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");

        GenJnLine."Dimension Set ID":=PV."Dimension Set ID";
        GenJnLine.VALIDATE(GenJnLine."Dimension Set ID");

        //GenJnLine."Applies-to Doc. Type":=GenJnLine."Applies-to Doc. Type"::Invoice;
        GenJnLine."Applies-to Doc. No.":=PVLines."Applies to Doc. No";
        GenJnLine.VALIDATE(GenJnLine."Applies-to Doc. No.");


        IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;

        //end of Posting of Advance Recovery David & Spencer




        //Withholding Tax

        IF PVLines."W/Tax Amount">0 THEN
        Tariffs.GET(PVLines."W/Tax Code");

        LineNo:=LineNo+10000;
        GenJnLine.INIT;
        IF CMSetup.GET THEN
        GenJnLine."Journal Template Name":=CMSetup."PV Journal Template";
        GenJnLine."Journal Batch Name":=CMSetup."PV Journal Batch Name";
        GenJnLine."Line No.":=LineNo;
        GenJnLine."Account Type":=Tariffs."Account Type";
        GenJnLine."Account No.":=Tariffs."Account No.";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
         IF PV."Posting Date"=0D THEN
          ERROR('You must specify the PV date');
        GenJnLine."Posting Date":=PV."Posting Date";
        GenJnLine."Document No.":=PV."No.";
        GenJnLine."External Document No.":=PV."Cheque No";
        GenJnLine."Payment Method Code":=PV."Pay Mode";
        GenJnLine.Description:=PV.Payee+'-WholdingTax';
        //GenJnLine."Description 2":=PV."On behalf of";
        //GenJnLine.Amount:=-ROUND(PVLines."W/Tax Amount",0.01,'>');
        GenJnLine.Amount:=-FundRounding(PVLines."W/Tax Amount");
        IF PV."Pay Mode"='CHEQUE' THEN
        //GenJnLine."Pay Mode":=PV."Pay Mode";
        GenJnLine."Currency Code":=PV."Currency Code";
        GenJnLine.VALIDATE("Currency Code");
        GenJnLine.VALIDATE(GenJnLine.Amount);

        GenJnLine."Shortcut Dimension 1 Code":=PVLines."Shortcut Dimension 1 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
        GenJnLine."Shortcut Dimension 2 Code":=PVLines."Shortcut Dimension 2 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");


        GenJnLine."Dimension Set ID":=PV."Dimension Set ID";
        GenJnLine.VALIDATE(GenJnLine."Dimension Set ID");
        //GenJnLine."Applies-to Doc. Type":=GenJnLine."Applies-to Doc. Type"::Invoice;
        //GenJnLine."Applies-to Doc. No.":=PVLines."Applies to Doc. No";
        //GenJnLine.VALIDATE(GenJnLine."Applies-to Doc. No.");

        IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;


        LineNo:=LineNo+10000;
        GenJnLine.INIT;
        IF CMSetup.GET THEN
        GenJnLine."Journal Template Name":=CMSetup."PV Journal Template";
        GenJnLine."Journal Batch Name":=CMSetup."PV Journal Batch Name";
        GenJnLine."Line No.":=LineNo;
        GenJnLine."Account Type":=PVLines."Account Type";
        GenJnLine."Account No.":=PVLines."Account No";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
         IF PV."Posting Date"=0D THEN
          ERROR('You must specify the PV date');
        GenJnLine."Posting Date":=PV."Posting Date";
        GenJnLine."Document No.":=PV."No.";
        GenJnLine."External Document No.":=PV."Cheque No";
        GenJnLine."Payment Method Code":=PV."Pay Mode";
        GenJnLine.Description:='WITHHOLDING TAX:';
        //GenJnLine."Description 2":=PV."On behalf of";
        //GenJnLine.Amount:=PVLines.Amount;
        //GenJnLine.Amount:=ROUND(PVLines."W/Tax Amount",0.01,'>');
        GenJnLine.Amount:=FundRounding(PVLines."W/Tax Amount");
        IF PV."Pay Mode"='CHEQUE' THEN
        //GenJnLine."Pay Mode":=PV."Pay Mode";
        GenJnLine."Currency Code":=PV."Currency Code";
        GenJnLine.VALIDATE("Currency Code");
        GenJnLine.VALIDATE(GenJnLine.Amount);

        GenJnLine."Shortcut Dimension 1 Code":=PVLines."Shortcut Dimension 1 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
        GenJnLine."Shortcut Dimension 2 Code":=PVLines."Shortcut Dimension 2 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");

        GenJnLine."Dimension Set ID":=PV."Dimension Set ID";
        GenJnLine.VALIDATE(GenJnLine."Dimension Set ID");

        //GenJnLine."Applies-to Doc. Type":=GenJnLine."Applies-to Doc. Type"::Invoice;
        GenJnLine."Applies-to Doc. No.":=PVLines."Applies to Doc. No";
        GenJnLine.VALIDATE(GenJnLine."Applies-to Doc. No.");


        IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;


        //Retention

        IF PVLines."Retention  Amount">0 THEN
        Tariffs.GET(PVLines."Retention Code");

        LineNo:=LineNo+10000;
        GenJnLine.INIT;
        IF CMSetup.GET THEN
        GenJnLine."Journal Template Name":=CMSetup."PV Journal Template";
        GenJnLine."Journal Batch Name":=CMSetup."PV Journal Batch Name";
        GenJnLine."Line No.":=LineNo;
        GenJnLine."Account Type":=Tariffs."Account Type";
        GenJnLine."Account No.":=Tariffs."Account No.";

        GenJnLine.VALIDATE(GenJnLine."Account No.");
         IF PV."Posting Date"=0D THEN
          ERROR('You must specify the PV date');
        GenJnLine."Posting Date":=PV."Posting Date";
        GenJnLine."Document No.":=PV."No.";
        GenJnLine."External Document No.":=PV."Cheque No";
        GenJnLine."Payment Method Code":=PV."Pay Mode";
        GenJnLine.Description:=PV.Payee+'-AmRetained';
        //GenJnLine."Description 2":=PV."On behalf of";

        //GenJnLine.Amount:=-ROUND(PV."Total Retention Amount",0.01,'>');
        GenJnLine.Amount:=-FundRounding(PV."Total Retention Amount");
        //GenJnLine.Amount:=-PVLines."Retention  Amount";
        IF PV."Pay Mode"='CHEQUE' THEN
        //GenJnLine."Pay Mode":=PV."Pay Mode";
        GenJnLine."Currency Code":=PV."Currency Code";
        GenJnLine.VALIDATE("Currency Code");
        GenJnLine.VALIDATE(GenJnLine.Amount);

        GenJnLine."Shortcut Dimension 1 Code":=PVLines."Shortcut Dimension 1 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
        GenJnLine."Shortcut Dimension 2 Code":=PVLines."Shortcut Dimension 2 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");

        GenJnLine."Dimension Set ID":=PV."Dimension Set ID";
        GenJnLine.VALIDATE(GenJnLine."Dimension Set ID");
        //GenJnLine."Applies-to Doc. Type":=GenJnLine."Applies-to Doc. Type"::Invoice;
        //GenJnLine."Applies-to Doc. No.":=PVLines."Applies to Doc. No";
        //GenJnLine.VALIDATE(GenJnLine."Applies-to Doc. No.");

        IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;

        LineNo:=LineNo+10000;
        GenJnLine.INIT;
        IF CMSetup.GET THEN
        GenJnLine."Journal Template Name":=CMSetup."PV Journal Template";
        GenJnLine."Journal Batch Name":=CMSetup."PV Journal Batch Name";
        GenJnLine."Line No.":=LineNo;
        GenJnLine."Account Type":=PVLines."Account Type";
        GenJnLine."Account No.":=PVLines."Account No";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
         IF PV."Posting Date"=0D THEN
          ERROR('You must specify the PV date');
        GenJnLine."Posting Date":=PV."Posting Date";
        GenJnLine."Document No.":=PV."No.";
        GenJnLine."External Document No.":=PV."Cheque No";
        GenJnLine."Payment Method Code":=PV."Pay Mode";
        GenJnLine.Description:='AMOUNT RETAINED:';
        //GenJnLine."Description 2":=PV."On behalf of";
        //GenJnLine.Amount:=PVLines.Amount;
        //GenJnLine.Amount:=PVLines."Retention  Amount";
        //GenJnLine.Amount:=ROUND(PV."Total Retention Amount",0.01,'>');
        GenJnLine.Amount:=FundRounding(PV."Total Retention Amount");
        IF PV."Pay Mode"='CHEQUE' THEN
        //GenJnLine."Pay Mode":=PV."Pay Mode";
        GenJnLine."Currency Code":=PV."Currency Code";
        GenJnLine.VALIDATE("Currency Code");
        GenJnLine.VALIDATE(GenJnLine.Amount);

        GenJnLine."Shortcut Dimension 1 Code":=PVLines."Shortcut Dimension 1 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
        GenJnLine."Shortcut Dimension 2 Code":=PVLines."Shortcut Dimension 2 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");

        GenJnLine."Dimension Set ID":=PV."Dimension Set ID";
        GenJnLine.VALIDATE(GenJnLine."Dimension Set ID");

        //GenJnLine."Applies-to Doc. Type":=GenJnLine."Applies-to Doc. Type"::Invoice;
        GenJnLine."Applies-to Doc. No.":=PVLines."Applies to Doc. No";
        GenJnLine.VALIDATE(GenJnLine."Applies-to Doc. No.");


        IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;
         //decommit entry
         BudgetCommitment.RESET;
         BudgetCommitment.SETRANGE("Account No.",PVLines."Vote Item");
         BudgetCommitment.SETRANGE("Committment Amount",PVLines.Amount);
         IF BudgetCommitment.FINDFIRST THEN BEGIN
          BudgetCommitment.Decommit:=TRUE;
          BudgetCommitment.MODIFY(TRUE);
          END;
         //end decommit
        UNTIL PVLines.NEXT=0;
        END;
        //End of Posting Withholding Tax
        //END;
        /*
        GenJnLine.VALIDATE(GenJnLine.Amount);
        GenJnLine."Shortcut Dimension 1 Code":=PVLines."Shortcut Dimension 1 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
        GenJnLine."Shortcut Dimension 2 Code":=PVLines."Shortcut Dimension 2 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");
        GenJnLine."Applies-to Doc. Type":=GenJnLine."Applies-to Doc. Type"::Invoice;
        GenJnLine."Applies-to Doc. No.":=PVLines."Applies to Doc. No";
        GenJnLine.VALIDATE(GenJnLine."Applies-to Doc. No.");
        IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;

        LineNo:=LineNo+10000;
        GenJnLine.INIT;
        IF CMSetup.GET THEN
        GenJnLine."Journal Template Name":=CMSetup."Payment Voucher Template";
        GenJnLine."Journal Batch Name":=PV."No.";
        GenJnLine."Line No.":=LineNo;
        GenJnLine."Account Type":=GenJnLine."Account Type"::"G/L Account";
        CASE PVLines."Account Type" OF
        PVLines."Account Type"::"G/L Account":
        BEGIN
        GLAccount.GET(PVLines."Account No");
        GLAccount.TESTFIELD("VAT Bus. Posting Group");
        IF VATSetup.GET(GLAccount."VAT Bus. Posting Group",PVLines."W/T VAT Code") THEN
        GenJnLine."Account No.":=VATSetup."Purchase VAT Account";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
        END;
        PVLines."Account Type"::Vendor:
        BEGIN
        Vendor.GET(PVLines."Account No");
        Vendor.TESTFIELD("VAT Bus. Posting Group");
        IF VATSetup.GET(Vendor."VAT Bus. Posting Group",PVLines."W/T VAT Code") THEN
        GenJnLine."Account No.":=VATSetup."Purchase VAT Account";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
        END;
        PVLines."Account Type"::Customer:
        BEGIN
        Customer.GET(PVLines."Account No");
        Customer.TESTFIELD("VAT Bus. Posting Group");
        IF VATSetup.GET(Customer."VAT Bus. Posting Group",PVLines."W/T VAT Code") THEN
        GenJnLine."Account No.":=VATSetup."Purchase VAT Account";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
        END;
        END;
         IF PV.Date=0D THEN
          ERROR('You must specify the PV date');
        GenJnLine."Posting Date":=PV.Date;
        GenJnLine."Document No.":=PV."No.";
        GenJnLine."External Document No.":=PV."Cheque No";
        GenJnLine.Description:=PVLines.Description;
        GenJnLine.Amount:=-PVLines."W/T VAT Amount";
        //Set these fields to blanks
        GenJnLine."Gen. Posting Type":=GenJnLine."Gen. Posting Type"::" ";
        GenJnLine.VALIDATE("Gen. Posting Type");
        GenJnLine."Gen. Bus. Posting Group":='';
        GenJnLine.VALIDATE("Gen. Bus. Posting Group");
        GenJnLine."Gen. Prod. Posting Group":='';
        GenJnLine.VALIDATE("Gen. Prod. Posting Group");
        GenJnLine."VAT Bus. Posting Group":='';
        GenJnLine.VALIDATE("VAT Bus. Posting Group");
        GenJnLine."VAT Prod. Posting Group":='';
        GenJnLine.VALIDATE("VAT Prod. Posting Group");
        //
        //IF PV."Pay Mode"='CHEQUE' THEN
        //GenJnLine."Pay Mode":=PV."Pay Mode";
        GenJnLine."Currency Code":=PV.Currency;
        GenJnLine.VALIDATE("Currency Code");
        GenJnLine.VALIDATE(GenJnLine.Amount);
        GenJnLine."Shortcut Dimension 1 Code":=PVLines."Shortcut Dimension 1 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
        GenJnLine."Shortcut Dimension 2 Code":=PVLines."Shortcut Dimension 2 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");
        //GenJnLine."Applies-to Doc. Type":=GenJnLine."Applies-to Doc. Type"::"";
        //GenJnLine."Applies-to Doc. No.":=PVLines."Applies to Doc. No";
        //GenJnLine.VALIDATE(GenJnLine."Applies-to Doc. No.");
        IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;
        END;
        //End of Posting Withholding VAT

        UNTIL PVLines.NEXT=0;
        END;
        */


        //David
        IF CONFIRM('Do you want to post the Journal lines for the PV: '+PV."No."+' ?')=TRUE THEN BEGIN
         CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnLine);
         /*GLEntry.RESET;
         GLEntry.SETRANGE(GLEntry."Document No.",PV."No.");
         GLEntry.SETRANGE(GLEntry.Reversed,FALSE);
         IF GLEntry.FINDFIRST THEN BEGIN*/
         PV.Posted:=TRUE;
         PV."Posted By":=USERID;
         PV."Posted Date":=TODAY;
         PV."Time Posted":=TIME;
         PV.MODIFY;
         PVLines."No. Posted":=PVLines."No. Posted"+1;

        //Create Imprest Surrender in the event the document originated from an imprest.
        /*
        IF PV."Original Document"=PV."Original Document"::Imprest THEN BEGIN
           PV."Payment Type":=PV."Payment Type"::"10";
           PV.Status:=PV.Status::Open;
           PV.MODIFY;
        END;
        */
        //END;
        END;
        END; //end of if No. Posted statement David
    end;

    procedure "Post Imprest"(var Imprest: Record Payments)
    var
        ImprestLines: Record Payments;
        GenJnLine: Record "Gen. Journal Line";
        LineNo: Integer;
        GLEntry: Record "G/L Entry";
        ImpLine: Record "Imprest Lines";
    begin

        IF CONFIRM(Text002,FALSE,Imprest."No.")=TRUE THEN BEGIN
         IF Imprest.Status<>Imprest.Status::Released THEN
           ERROR(Text003,Imprest."No.");

            CMSetup.GET;

            Imprest.TESTFIELD("Account No.");
            Imprest.TESTFIELD("Paying Bank Account");
            Imprest.TESTFIELD(Date);
            Imprest.TESTFIELD(Payee);
            Imprest.TESTFIELD("Pay Mode");
            Imprest.TESTFIELD("Shortcut Dimension 1 Code");
            Imprest.TESTFIELD("Shortcut Dimension 2 Code");
            //Imprest.TESTFIELD("Shortcut Dimension 3 Code");
            Imprest.TESTFIELD("Posting Date");


         IF Imprest."Pay Mode"='CHEQUE' THEN BEGIN
             Imprest.TESTFIELD("Cheque No");
             Imprest.TESTFIELD("Cheque Date");
          END;
          //Check if the imprest Lines have been populated
          ImprestLines.SETRANGE(ImprestLines."No.",Imprest."No.");
          IF NOT ImprestLines.FINDLAST  THEN
           ERROR(Text004);

         Imprest.CALCFIELDS("Imprest Amount");
         IF Imprest."Imprest Amount"=0 THEN
          ERROR(Text005);

        IF Imprest.Posted THEN
         ERROR(Text006,Imprest."No.");

          CMSetup.GET();
          CMSetup.TESTFIELD("Imprest Due Date");
           CMSetup.TESTFIELD("IMPREST Journal Batch Name");
           CMSetup.TESTFIELD("Imprest Journal Template");

          GenJnLine.RESET;
          GenJnLine.SETRANGE(GenJnLine."Journal Template Name",CMSetup."Imprest Journal Template");
          GenJnLine.SETRANGE(GenJnLine."Journal Batch Name",CMSetup."IMPREST Journal Batch Name");
          GenJnLine.DELETEALL;

        /*
          // Delete Lines Present on the General Journal Line
          GenJnLine.RESET;
          GenJnLine.SETRANGE(GenJnLine."Journal Template Name",CMSetup."Imprest Template");
          GenJnLine.SETRANGE(GenJnLine."Journal Batch Name",Imprest."No.");
          GenJnLine.DELETEALL;
        d
          Batch.INIT;
          IF CMSetup.GET() THEN
          Batch."Journal Template Name":=CMSetup."Imprest Template";
          Batch.Name:=Imprest."No.";
          IF NOT Batch.GET(Batch."Journal Template Name",Batch.Name) THEN
          Batch.INSERT;
          */
           LineNo:=1000;
          GenJnLine.INIT;
          GenJnLine."Journal Template Name":=CMSetup."Imprest Journal Template";
          GenJnLine."Journal Batch Name":=CMSetup."IMPREST Journal Batch Name";
          GenJnLine."Line No.":=LineNo;
          GenJnLine."Account Type":=GenJnLine."Account Type"::"Bank Account";
          GenJnLine."Account No.":=Imprest."Paying Bank Account";
          GenJnLine."Posting Date":=Imprest."Posting Date";
          GenJnLine."Document No.":=Imprest."No.";
          GenJnLine."External Document No.":=Imprest."Cheque No";
          GenJnLine.Description:='Imprest issued to '+Imprest.Payee;
         // GenJnLine."Currency Code":=Imprest.Currency;
         // GenJnLine.VALIDATE("Currency Code");
          GenJnLine.Amount:=-Imprest."Imprest Amount";
          GenJnLine."Posting Group" := CMSetup."Imprest Posting Group";
          GenJnLine.VALIDATE(Amount);

          GenJnLine."Shortcut Dimension 1 Code":=Imprest."Shortcut Dimension 1 Code";
          GenJnLine.VALIDATE("Shortcut Dimension 1 Code");
          GenJnLine."Shortcut Dimension 2 Code":=Imprest."Shortcut Dimension 2 Code";
          GenJnLine.VALIDATE("Shortcut Dimension 2 Code");
        //Imprest.CALCFIELDS(Imprest."Dimension Set ID");

          GenJnLine."Bal. Account Type":=GenJnLine."Bal. Account Type"::Employee;
          GenJnLine."Bal. Account No.":=Imprest."Account No.";
          GenJnLine.VALIDATE("Bal. Account No.");

        GenJnLine."Dimension Set ID":=Imprest."Dimension Set ID";
        GenJnLine.VALIDATE(GenJnLine."Dimension Set ID");

          IF GenJnLine.Amount<>0 THEN
            GenJnLine.INSERT;

           CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnLine);

           GLEntry.RESET;
           GLEntry.SETRANGE(GLEntry."Document No.",Imprest."No.");
           GLEntry.SETRANGE(GLEntry.Reversed,FALSE);
           //GLEntry.SETRANGE("Posting Date",Imprest."Posting Date");
           IF GLEntry.FINDFIRST THEN BEGIN

           Imprest.Posted:=TRUE;
           Imprest."Posted By":=USERID;
           Imprest."Posted Date":=TODAY;
           Imprest."Time Posted":=TIME;
          /// Imprest.Status:=Imprest.Status::Open;
           //Imprest."Payment Type":=Imprest."Payment Type"::"Imprest Surrender";
           //Update the Imprest Deadline
           //Imprest."Imprest Deadline":=CALCDATE(CMSetup."Imprest Due Date",TODAY);
           Imprest.MODIFY;
           END;
          //pending

        END;

         /*
          IF Imprest1.GET(ImprestLines."No.") THEN BEGIN
          Imprest1."Payment Type":=Imprest1."Payment Type"::"Imprest Surrender";
          Imprest1."Document Type":=Imprest1."Document Type"::"Imprest Surrender";
          Imprest1.Status:=Imprest1.Status::Open;
          Imprest1."Imprest Deadline":=CALCDATE(CMSetup."Imprest Due Date",GenJnLine."Posting Date");
          Imprest1.MODIFY;
          END;
          */
    end;

    procedure "Post ImprestSurrenderBCK"(var ImprestSurrender: Record Payments)
    var
        ImprestLines: Record "Imprest Lines";
        LineNo: Integer;
        GenJnLine: Record "Gen. Journal Line";
        Committment: Codeunit Committment;
        GLEntry: Record "G/L Entry";
        NoSeriesMgt: Codeunit "No. Series";
        GLSetup: Record "General Ledger Setup";
        Window: Dialog;
        Selection: Integer;
    begin

        IF CONFIRM(Text007,FALSE,ImprestSurrender."No.")=TRUE THEN BEGIN

          ImprestSurrender.TESTFIELD("Surrender Date");
          //Check if amount surrendered is less than amount advanced
          ImprestSurrender.CALCFIELDS("Remaining Amount");
          IF ImprestSurrender."Remaining Amount">0 THEN
              Selection:= STRMENU(Text001,1);
          IF ImprestSurrender.Status<>ImprestSurrender.Status::Released THEN
             ERROR(Text008,ImprestSurrender."No.");

            ImprestSurrender.TESTFIELD("Account No.");
            ImprestSurrender.TESTFIELD("Paying Bank Account");
            ImprestSurrender.TESTFIELD(Date);
            ImprestSurrender.TESTFIELD(Payee);
            ImprestSurrender.TESTFIELD("Pay Mode");
         IF ImprestSurrender."Pay Mode"='CHEQUE' THEN BEGIN
             ImprestSurrender.TESTFIELD("Cheque No");
             ImprestSurrender.TESTFIELD("Cheque Date");
          END;
          //Check if the imprest Lines have been populated
          ImprestLines.RESET;
          ImprestLines.SETRANGE(ImprestLines.No,ImprestSurrender."No.");
          IF NOT ImprestLines.FINDLAST  THEN
           ERROR(Text009);

          ImprestLines.RESET;
          ImprestLines.SETRANGE(ImprestLines.No,ImprestSurrender."No.");
          ImprestLines.CALCSUMS("Actual Spent");
          /*IF ImprestLines."Actual Spent"=0 THEN
           ERROR('Actual Spent Amount cannot be zero');*/

          IF ImprestSurrender.Surrendered THEN
           ERROR(Text010,ImprestSurrender."No.");
        //MESSAGE('Tuko hapa!');
           GLSetup.GET;

           CMSetup.GET();
          // Delete Lines Present on the General Journal Line
          GenJnLine.RESET;
          GenJnLine.SETRANGE(GenJnLine."Journal Template Name",CMSetup."Imprest Surrender Template");
          GenJnLine.SETRANGE(GenJnLine."Journal Batch Name",ImprestSurrender."No.");
          GenJnLine.DELETEALL;

          Batch.INIT;
          IF CMSetup.GET() THEN
          Batch."Journal Template Name":=CMSetup."Imprest Surrender Template";
          Batch.Name:=ImprestSurrender."No.";
          IF NOT Batch.GET(Batch."Journal Template Name",Batch.Name) THEN
          Batch.INSERT;
          //Staff entries
          LineNo:=10000;
          ImprestLines.RESET;
          ImprestLines.SETRANGE(ImprestLines.No,ImprestSurrender."No.");
          ImprestLines.CALCSUMS("Actual Spent");
          GenJnLine.INIT;
          GenJnLine."Journal Template Name":=CMSetup."Imprest Surrender Template";
          GenJnLine."Journal Batch Name":=ImprestSurrender."No.";
          GenJnLine."Line No.":=LineNo;
          GenJnLine."Account Type":=GenJnLine."Account Type"::Customer;
          GenJnLine."Account No.":=ImprestSurrender."Account No.";
          GenJnLine."Posting Date":=ImprestSurrender."Surrender Date";
          GenJnLine."Document No.":=ImprestSurrender."No.";
          GenJnLine."External Document No.":=ImprestSurrender."Cheque No";
          GenJnLine.Description:=ImprestSurrender.Payee;
          GenJnLine.Amount:=-ImprestLines."Actual Spent";
          //GenJnLine.VALIDATE(Amount);
          GenJnLine."Applies-to Doc. No.":=ImprestSurrender."No.";
          GenJnLine.VALIDATE("Applies-to Doc. No.");
          GenJnLine."Shortcut Dimension 1 Code":=ImprestSurrender."Shortcut Dimension 1 Code";
          GenJnLine.VALIDATE("Shortcut Dimension 1 Code");
          GenJnLine."Shortcut Dimension 2 Code":=ImprestSurrender."Shortcut Dimension 2 Code";
          GenJnLine.VALIDATE("Shortcut Dimension 2 Code");
            IF GenJnLine.Amount<>0 THEN
              GenJnLine.INSERT;
          //Create Receipt IF Chosen
          IF Selection=1 THEN BEGIN
              //Insert Header
              ImprestSurrender.CALCFIELDS("Remaining Amount");
              IF ImprestSurrender."Remaining Amount">0 THEN BEGIN
              IF ImprestSurrender."Receipt Created"=FALSE THEN BEGIN
              /*
              ReceiptHeader.INIT;
              ReceiptHeader."No.":=NoSeriesMgt.GetNextNo(GLSetup."Receipt Nos",TODAY,TRUE);
              ReceiptHeader.Date:=ImprestSurrender."Imprest Surrender Date";
              ReceiptHeader."Received From":=ImprestSurrender.Payee;
              ReceiptHeader."On Behalf Of":=ImprestSurrender."On behalf of";
              ReceiptHeader."Global Dimension 1 Code":=ImprestSurrender."Global Dimension 1 Code";
              ReceiptHeader."Global Dimension 2 Code":=ImprestSurrender."Global Dimension 2 Code";
              IF NOT ReceiptHeader.GET(ReceiptHeader."No.") THEN
              ReceiptHeader.INSERT;
              */
              END;
              END;
          END;

           //Expenses
           ImprestLines.RESET;
           ImprestLines.SETRANGE(ImprestLines.No,ImprestSurrender."No.");
           IF ImprestLines.FINDFIRST THEN BEGIN
            REPEAT
            LineNo:=LineNo+10000;
            GenJnLine.INIT;
            GenJnLine."Journal Template Name":=CMSetup."Imprest Surrender Template";
            GenJnLine."Journal Batch Name":=ImprestSurrender."No.";
            GenJnLine."Line No.":=LineNo;
            GenJnLine."Account Type":=ImprestLines."Account Type";
              IF GenJnLine."Account Type" = ImprestLines."Account Type"::"Fixed Asset" THEN
              GenJnLine."FA Posting Type":=GenJnLine."FA Posting Type"::"Acquisition Cost";
            GenJnLine."Account No.":=ImprestLines."Account No.";
            GenJnLine.VALIDATE("Account No.");
            GenJnLine."Posting Date":=ImprestSurrender."Surrender Date";
            GenJnLine."Document No.":=ImprestSurrender."No.";
            GenJnLine.Description:=ImprestLines.Description;
            GenJnLine.Amount:=ImprestLines."Actual Spent";
            GenJnLine.VALIDATE(Amount);
            //Set these fields to blanks
            GenJnLine."Gen. Posting Type":=GenJnLine."Gen. Posting Type"::" ";
            GenJnLine.VALIDATE("Gen. Posting Type");
            GenJnLine."Gen. Bus. Posting Group":='';
            GenJnLine.VALIDATE("Gen. Bus. Posting Group");
            GenJnLine."Gen. Prod. Posting Group":='';
            GenJnLine.VALIDATE("Gen. Prod. Posting Group");
            GenJnLine."VAT Bus. Posting Group":='';
            GenJnLine.VALIDATE("VAT Bus. Posting Group");
            GenJnLine."VAT Prod. Posting Group":='';
            GenJnLine.VALIDATE("VAT Prod. Posting Group");
            //
            GenJnLine."Shortcut Dimension 1 Code":=ImprestLines."Global Dimension 1 Code";
            GenJnLine.VALIDATE("Shortcut Dimension 1 Code");
            GenJnLine."Shortcut Dimension 2 Code":=ImprestLines."Global Dimension 2 Code";
            GenJnLine.VALIDATE("Shortcut Dimension 2 Code");
            //Ushindi...Insert Job Nos
            GenJnLine."Job No.":=ImprestSurrender.Job;
            GenJnLine.VALIDATE(GenJnLine."Job No.");
            GenJnLine."Job Task No.":=ImprestSurrender."Job Task No.";
            //MESSAGE('Tuko hapa!');
            GenJnLine.VALIDATE(GenJnLine."Job Task No.");
            GenJnLine."Job Quantity":=ImprestLines."Job Quantity";
            GenJnLine.VALIDATE(GenJnLine."Job Quantity");
            //End Of Ushindi changes
            IF GenJnLine.Amount<>0 THEN
              GenJnLine.INSERT;

            //Insert Receipt Lines
            IF Selection=1 THEN BEGIN
               IF ImprestLines."Remaining Amount">0 THEN BEGIN
                  IF ImprestSurrender."Receipt Created"=FALSE THEN BEGIN
                  /*
                  ReceiptLine.INIT;
                  ReceiptLine."Line No":=LineNo;
                  ReceiptLine."Receipt No.":=ReceiptHeader."No.";
                  ReceiptLine."Account Type":=ImprestSurrender."Account Type";
                  ReceiptLine."Account No.":=ImprestSurrender."Account No.";
                  ReceiptLine."Account Name":=ImprestSurrender."Account Name";
                  ReceiptLine.Description:=ImprestLines.Description;
                  ReceiptLine.Amount:=ImprestLines."Remaining Amount";
                  ReceiptLine."Global Dimension 1 Code":=ImprestLines."Global Dimension 1 Code";
                  ReceiptLine."Global Dimension 2 Code":=ImprestLines."Global Dimension 2 Code";
                  IF NOT ReceiptLine.GET(ReceiptLine."Line No",ReceiptLine."Receipt No.") THEN
                   ReceiptLine.INSERT;
                  */
                  END;
               END;
            END;
            UNTIL ImprestLines.NEXT=0;
          END;

          CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnLine);
          /* GLEntry.RESET;
           GLEntry.SETRANGE(GLEntry."Document No.",ImprestSurrender."No.");
           GLEntry.SETRANGE(GLEntry.Reversed,FALSE);
           GLEntry.SETRANGE("Posting Date",ImprestSurrender."Surrender Date");
           IF GLEntry.FINDFIRST THEN BEGIN*/
           ImprestSurrender.Surrendered:=TRUE;
           IF Selection=1 THEN
           ImprestSurrender."Receipt Created":=TRUE;
           ImprestSurrender.MODIFY;
           //Uncommit Entries made to the varoius expenses accounts
           Committment.UncommitImprest(ImprestSurrender);
           //END;
        END;
    end;

    procedure PostImprestMemo(var ImprestMemo: Record "Imprest Memo")
    var
        JobPlanningLines: Record "Job Planning Line";
        LineNo: Integer;
        ProjectMembers: Record "Project Members";
        WorkType: Record "Work Type";
        Casuals: Record Casuals;
        OtherCosts: Record "Other Costs";
    begin
        IF NOT CONFIRM (Text011,FALSE,ImprestMemo."No.") THEN
          EXIT;

        WITH ImprestMemo DO BEGIN
          //Check if Posted
           IF Posted THEN
             ERROR(Text013);

          //
          //Check totals
         ImprestMemo.CALCFIELDS("Total Subsistence Allowance");
        //  IF ImprestMemo."Total Subsistence Allowance"=0 THEN
        //    ERROR(Text012);
        // {
        //  //Post Entries into the Job Task Lines
        //   JobPlanningLines.RESET;
        //   JobPlanningLines.SETRANGE("Job No.",Project);
        //   JobPlanningLines.SETRANGE("Job Task No.","Project Task");
        //    IF JobPlanningLines.FINDLAST THEN
        //     LineNo:=JobPlanningLines."Line No."+1
        //    ELSE
        //     LineNo:=1000;
        // }
          //Loop through Project Members
          ProjectMembers.RESET;
          ProjectMembers.SETRANGE("Imprest Memo No.",ImprestMemo."No.");
          ProjectMembers.SETRANGE(Posted,FALSE);
           IF ProjectMembers.FIND('-') THEN
             REPEAT
             /*
              LineNo:=LineNo+1000;
              JobPlanningLines.INIT;
              JobPlanningLines."Job No.":=ImprestMemo.Project;
              JobPlanningLines."Job Task No.":=ImprestMemo."Project Task";
              JobPlanningLines."Line No.":=LineNo;
              JobPlanningLines.Type:=JobPlanningLines.Type::Resource;
              JobPlanningLines."No.":=ProjectMembers."No.";
              JobPlanningLines.VALIDATE("No.");
              JobPlanningLines."Line Type":=JobPlanningLines."Line Type"::Schedule;
              JobPlanningLines."Planning Date":=Date;
              JobPlanningLines."Planned Delivery Date":=CALCDATE(FORMAT(ProjectMembers.Delivery)+'D',Date);
              JobPlanningLines.Description:=ProjectMembers."Tasks to Carry Out";
              JobPlanningLines."Work Type Code":=ProjectMembers."Work Type";
              JobPlanningLines.VALIDATE("Work Type Code");
              JobPlanningLines.Quantity:=ProjectMembers."Time Period";
              IF ProjectMembers.Entitlement<>0 THEN //Cases of Personell
              BEGIN
                IF ProjectMembers."Time Period"<>0 THEN BEGIN
                JobPlanningLines."Unit Cost":=ProjectMembers.Entitlement/ProjectMembers."Time Period";
                JobPlanningLines."Unit Cost (LCY)":=ProjectMembers.Entitlement/ProjectMembers."Time Period";
                END
                ELSE BEGIN
                  IF WorkType.GET(ProjectMembers."Work Type") THEN;
                JobPlanningLines."Unit Cost":=WorkType.Rate;
                JobPlanningLines."Unit Cost (LCY)":=WorkType.Rate;
                END;
                JobPlanningLines."Line Amount":=ProjectMembers.Entitlement;
                JobPlanningLines."Line Amount (LCY)":=ProjectMembers.Entitlement;
             END ELSE
             BEGIN//Cases of Machinery
                IF ProjectMembers."Time Period"<>0 THEN BEGIN
                JobPlanningLines."Unit Cost":=ProjectMembers."Expected Maintenance Cost"/ProjectMembers."Time Period";
                JobPlanningLines."Unit Cost (LCY)":=ProjectMembers."Expected Maintenance Cost"/ProjectMembers."Time Period";
                END
                ELSE BEGIN
                  IF WorkType.GET(ProjectMembers."Work Type") THEN;
                JobPlanningLines."Unit Cost":=WorkType.Rate;
                JobPlanningLines."Unit Cost (LCY)":=WorkType.Rate;
                END;
                JobPlanningLines."Line Amount":=ProjectMembers."Expected Maintenance Cost";
                 JobPlanningLines."Line Amount (LCY)":=ProjectMembers."Expected Maintenance Cost";
             END;
             IF JobPlanningLines."Line Amount"<>0 THEN
               BEGIN
                JobPlanningLines.INSERT(TRUE);
                */
                 ProjectMembers.Posted:=TRUE;
                 ProjectMembers.MODIFY;
               //END;
             UNTIL ProjectMembers.NEXT=0;
         //

        //Loop Through the casuals
         Casuals.RESET;
         Casuals.SETRANGE("Imprest Memo No.","No.");
         Casuals.SETRANGE(Posted,FALSE);
          IF Casuals.FIND('-') THEN
            REPEAT
              Casuals.TESTFIELD("Resource No.");
              /*
              LineNo:=LineNo+1000;
              JobPlanningLines.INIT;
              JobPlanningLines."Job No.":=ImprestMemo.Project;
              JobPlanningLines."Job Task No.":=ImprestMemo."Project Task";
              JobPlanningLines."Line No.":=LineNo;
              JobPlanningLines.Type:=JobPlanningLines.Type::Resource;
              JobPlanningLines."No.":=Casuals."Resource No.";
              JobPlanningLines.VALIDATE("No.");
              JobPlanningLines."Line Type":=JobPlanningLines."Line Type"::Schedule;
              JobPlanningLines."Planning Date":=Date;
              JobPlanningLines."Planned Delivery Date":=CALCDATE(FORMAT(Casuals."No. of Days")+'D',Date);
              JobPlanningLines.Description:=Casuals.Activity;
              JobPlanningLines."Work Type Code":=Casuals."Work Type";
              JobPlanningLines.VALIDATE("Work Type Code");
              JobPlanningLines.Quantity:=Casuals."No. of Days"*Casuals."No. Required";
              JobPlanningLines."Unit Cost":=Casuals.Rate;
              JobPlanningLines."Unit Cost (LCY)":=Casuals.Rate;
              JobPlanningLines."Line Amount":=Casuals.Amount;
              JobPlanningLines."Line Amount (LCY)":=Casuals.Amount;
              IF JobPlanningLines."Line Amount"<>0 THEN
               BEGIN
                JobPlanningLines.INSERT(TRUE);
                */
                 Casuals.Posted:=TRUE;
                 Casuals.MODIFY;

               //END;
            UNTIL Casuals.NEXT=0;
        //

        //Loop Through the Miscelleneous Costs

         OtherCosts.RESET;
         OtherCosts.SETRANGE("Imprest Memo No.","No.");
         OtherCosts.SETRANGE(Posted,FALSE);
          IF OtherCosts.FIND('-') THEN
            REPEAT
              OtherCosts.TESTFIELD("No.");
              /*
              LineNo:=LineNo+1000;
              JobPlanningLines.INIT;
              JobPlanningLines."Job No.":=ImprestMemo.Project;
              JobPlanningLines."Job Task No.":=ImprestMemo."Project Task";
              JobPlanningLines."Line No.":=LineNo;
              JobPlanningLines.Type:=JobPlanningLines.Type::"G/L Account";
              JobPlanningLines."No.":=OtherCosts."No.";
              JobPlanningLines.VALIDATE("No.");
              JobPlanningLines."Line Type":=JobPlanningLines."Line Type"::Schedule;
              JobPlanningLines."Planning Date":=Date;
              JobPlanningLines."Planned Delivery Date":=Date;
              JobPlanningLines.Description:=OtherCosts.Description;
              JobPlanningLines."Work Type Code":=OtherCosts."Work Type";
              //JobPlanningLines.VALIDATE("Work Type Code");
              JobPlanningLines.Quantity:=OtherCosts."Quantity Required";
              JobPlanningLines."Unit Cost":=OtherCosts."Unit Cost";
              JobPlanningLines."Unit Cost (LCY)":=OtherCosts."Unit Cost";
              JobPlanningLines."Line Amount":=OtherCosts."Line Amount";
              JobPlanningLines."Line Amount (LCY)":=OtherCosts."Line Amount";
              IF JobPlanningLines."Line Amount"<>0 THEN
               BEGIN
                JobPlanningLines.INSERT(TRUE);
                */
                OtherCosts.Posted:=TRUE;
                OtherCosts.MODIFY;
               //END;
            UNTIL OtherCosts.NEXT=0;
        //

        Posted:=TRUE;
        "Posted By":=USERID;
        MODIFY;
        //

        //
        END;
    end;

    procedure PostPettyCash(PCASH: Record Payments)
    var
        PCASHLines: Record "PV Lines";
        GenJnLine: Record "Gen. Journal Line";
        LineNo: Integer;
        VATSetup: Record "VAT Posting Setup";
        GLAccount: Record "G/L Account";
        Customer: Record Customer;
        Vendor: Record Vendor;
        GLEntry: Record "G/L Entry";
        CMSetup: Record "Cash Management Setup";
        PCLines: Record "Petty Cash Lines";
        GLEntryrec: Record "G/L Entry";
    begin
        IF CONFIRM('Are you sure you want to post the Petty Cash Voucher No. '+PCASH."No."+' ?')=TRUE THEN BEGIN
        /*IF PCASH.Status<>PCASH.Status::Released THEN
         ERROR('The Petty Cash Voucher No %1 has not been fully approved',PCASH."No.");*/
        IF PCASH.Posted THEN
         ERROR('Petty Cash Voucher %1 has been posted',PCASH."No.");
        PCASH.TESTFIELD(Date);
        PCASH.TESTFIELD("Paying Bank Account");
        PCASH.TESTFIELD(PCASH.Payee);
        PCASH.TESTFIELD(PCASH."Pay Mode");
        PCASH.TESTFIELD(PCASH."Posting Date");
        IF PCASH."Pay Mode"='CHEQUE' THEN BEGIN
        PCASH.TESTFIELD(PCASH."Cheque No");
        PCASH.TESTFIELD(PCASH."Cheque Date");
        END;

        //Check Lines
          PCASH.CALCFIELDS("Total Amount");
          IF PCASH."Total Amount"=0 THEN
          ERROR('Amount is cannot be zero');
          PCASHLines.RESET;
          PCASHLines.SETRANGE(PCASHLines.No,PCASH."No.");
          IF NOT PCASHLines.FINDLAST THEN
            ERROR('Petty Cash voucher Lines cannot be empty');

          PCASHLines.RESET;
          PCASHLines.SETRANGE(PCASHLines.No,PCASH."No.");
          IF PCASHLines.FINDSET THEN BEGIN
            REPEAT
              PCASHLines.TESTFIELD(PCASHLines.Amount);
              PCASHLines.TESTFIELD(PCASHLines."Account No");
              PCASHLines.TESTFIELD(PCASHLines."Account Type",PCASHLines."Account Type"::"G/L Account");
            UNTIL PCASHLines.NEXT=0;
          END;
          CMSetup.GET();
          // Delete Lines Present on the General Journal Line
          GenJnLine.RESET;
          GenJnLine.SETRANGE(GenJnLine."Journal Template Name",CMSetup."PCASH Journal Template");
          GenJnLine.SETRANGE(GenJnLine."Journal Batch Name",CMSetup."PCASH Journal Batch Name");
          GenJnLine.DELETEALL;

        /*
          Batch.INIT;
          IF CMSetup.GET() THEN
          Batch."Journal Template Name":=CMSetup."Payment Voucher Template";
          Batch.Name:=PV."No.";
          IF NOT Batch.GET(Batch."Journal Template Name",Batch.Name) THEN
          Batch.INSERT;
        */
        //Bank Entries
        LineNo:=LineNo+10000;
        PCASH.CALCFIELDS(PCASH."Total Amount");
        PCASHLines.RESET;
        PCASHLines.SETRANGE(PCASHLines.No,PCASH."No.");
        PCASHLines.VALIDATE(PCASHLines.Amount);
        // PCASHLines.CALCSUMS(PCASHLines.Amount);
        // PCASHLines.CALCSUMS(PCASHLines."W/Tax Amount");
        // PCASHLines.CALCSUMS(PCASHLines."VAT Amount");
        // PCASHLines.CALCSUMS(PCASHLines."Retention  Amount");
        // PCASHLines.CALCSUMS(PCASHLines."Net Amount");
        LineNo:=LineNo+10000;
        PCASH.CALCFIELDS(PCASH."Total Amount");
        PCASHLines.RESET;
        PCASHLines.SETRANGE(PCASHLines.No,PCASH."No.");
        PCASHLines.VALIDATE(PCASHLines.Amount);
        // PCASHLines.CALCSUMS(PCASHLines.Amount);
        // PCASHLines.CALCSUMS(PCASHLines."W/Tax Amount");
        // PCASHLines.CALCSUMS(PCASHLines."VAT Amount");
        // PCASHLines.CALCSUMS(PCASHLines."Retention  Amount");
        // PCASHLines.CALCSUMS(PCASHLines."Net Amount");


        GenJnLine.INIT;
        IF CMSetup.GET THEN
        GenJnLine."Journal Template Name":=CMSetup."PCASH Journal Template";
        GenJnLine."Journal Batch Name":=CMSetup."PCASH Journal Batch Name";
        GenJnLine."Line No.":=LineNo;
        GenJnLine."Account Type":=GenJnLine."Account Type"::"Bank Account";
        GenJnLine."Account No.":=PCASH."Paying Bank Account";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
         IF PCASH.Date=0D THEN
          ERROR('You must specify the PCASH date');
        GenJnLine."Posting Date":=PCASH."Posting Date";
        GenJnLine."Document No.":=PCASH."No.";
        GenJnLine."External Document No.":=PCASH."Cheque No";
        GenJnLine."Payment Method Code":=PCASH."Pay Mode";
        GenJnLine.Description:='Pay for:'+PCASH."Payment Narration";
        GenJnLine.Amount:=-PCASH."Total Amount";
        GenJnLine.VALIDATE("Currency Code");
        GenJnLine.VALIDATE(GenJnLine.Amount);//
        GenJnLine."Bal. Account Type":=PCASH."Account Type";
        GenJnLine."Bal. Account No.":=PCASH."Account No.";
        GenJnLine.VALIDATE("Bal. Account No.");


        GenJnLine."Shortcut Dimension 1 Code":=PCASH."Shortcut Dimension 1 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
        GenJnLine."Shortcut Dimension 2 Code":=PCASH."Shortcut Dimension 2 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");

        GenJnLine."Dimension Set ID":=PCASH."Dimension Set ID";
        GenJnLine.VALIDATE(GenJnLine."Dimension Set ID");

        GenJnLine."Applies-to Doc. No.":=PCASH."Applies- To Doc No.";
        GenJnLine.VALIDATE(GenJnLine."Applies-to Doc. No.");

        IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;

        CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnLine);
        GLEntryrec.RESET;
        GLEntryrec.SETRANGE("Document No.",PCASH."No.");
        GLEntryrec.SETRANGE(Reversed,FALSE);
        IF GLEntryrec.FINDSET THEN BEGIN
        PCASH.Posted:=TRUE;
        PCASH."Posted By":=USERID;
        PCASH."Posted Date":=TODAY;
        PCASH."Time Posted":=TIME;
        PCASH.Status:=PCASH.Status::Released;
        //PCASH."Payment Type":=PCASH."Payment Type"::"Petty Cash Surrender";
        CreatePettyCashSurrender(PCASH,PCASHLines);
        PCASH.MODIFY;

        //Update Petty Cash Lines
        UpdatePCLines(PCASH);
        END;
        //Create Imprest Surrender in the event the document originated from an imprest.
        /*
        IF PV."Original Document"=PV."Original Document"::Imprest THEN BEGIN
           PV."Payment Type":=PV."Payment Type"::"10";
           PV.Status:=PV.Status::Open;
           PV.MODIFY;
        END;
        */
        //END;


        END;
    end;

    procedure FormatNoText(var NoText: array[2] of Text[80]; No: Decimal; CurrencyCode: Code[10])
    var
        PrintExponent: Boolean;
        Ones: Integer;
        Tens: Integer;
        Hundreds: Integer;
        Exponent: Integer;
        NoTextIndex: Integer;
    begin
        CLEAR(NoText);
        NoTextIndex := 1;
        NoText[1] := '****';

        IF No < 1 THEN
          AddToNoText(NoText,NoTextIndex,PrintExponent,WText026)
        ELSE BEGIN
          FOR Exponent := 4 DOWNTO 1 DO BEGIN
            PrintExponent := FALSE;
            Ones := No DIV POWER(1000,Exponent - 1);
            Hundreds := Ones DIV 100;
            Tens := (Ones MOD 100) DIV 10;
            Ones := Ones MOD 10;
            IF Hundreds > 0 THEN BEGIN
              AddToNoText(NoText,NoTextIndex,PrintExponent,OnesText[Hundreds]);
              AddToNoText(NoText,NoTextIndex,PrintExponent,WText027);
            END;
            IF Tens >= 2 THEN BEGIN
              AddToNoText(NoText,NoTextIndex,PrintExponent,TensText[Tens]);
              IF Ones > 0 THEN
                AddToNoText(NoText,NoTextIndex,PrintExponent,OnesText[Ones]);
            END ELSE
              IF (Tens * 10 + Ones) > 0 THEN
                AddToNoText(NoText,NoTextIndex,PrintExponent,OnesText[Tens * 10 + Ones]);
            IF PrintExponent AND (Exponent > 1) THEN
              AddToNoText(NoText,NoTextIndex,PrintExponent,ExponentText[Exponent]);
            No := No - (Hundreds * 100 + Tens * 10 + Ones) * POWER(1000,Exponent - 1);
          END;
        END;

        AddToNoText(NoText,NoTextIndex,PrintExponent,WText028);
        AddToNoText(NoText,NoTextIndex,PrintExponent,FORMAT(No * 100) + '/100');

        IF CurrencyCode <> '' THEN
          AddToNoText(NoText,NoTextIndex,PrintExponent,CurrencyCode);
    end;

    local procedure AddToNoText(var NoText: array[2] of Text[80]; var NoTextIndex: Integer; var PrintExponent: Boolean; AddText: Text[30])
    begin
        PrintExponent := TRUE;

        WHILE STRLEN(NoText[NoTextIndex] + ' ' + AddText) > MAXSTRLEN(NoText[1]) DO BEGIN
          NoTextIndex := NoTextIndex + 1;
          IF NoTextIndex > ARRAYLEN(NoText) THEN
            ERROR(WText029,AddText);
        END;

        NoText[NoTextIndex] := DELCHR(NoText[NoTextIndex] + ' ' + AddText,'<');
    end;

    procedure InitTextVariable()
    begin
        OnesText[1] := WText032;
        OnesText[2] := WText033;
        OnesText[3] := WText034;
        OnesText[4] := WText035;
        OnesText[5] := WText036;
        OnesText[6] := WText037;
        OnesText[7] := WText038;
        OnesText[8] := WText039;
        OnesText[9] := WText040;
        OnesText[10] := WText041;
        OnesText[11] := WText042;
        OnesText[12] := WText043;
        OnesText[13] := WText044;
        OnesText[14] := WText045;
        OnesText[15] := WText046;
        OnesText[16] := WText047;
        OnesText[17] := WText048;
        OnesText[18] := WText049;
        OnesText[19] := WText050;

        TensText[1] := '';
        TensText[2] := WText051;
        TensText[3] := WText052;
        TensText[4] := WText053;
        TensText[5] := WText054;
        TensText[6] := WText055;
        TensText[7] := WText056;
        TensText[8] := WText057;
        TensText[9] := WText058;

        ExponentText[1] := '';
        ExponentText[2] := WText059;
        ExponentText[3] := WText060;
        ExponentText[4] := WText061;
    end;

    procedure "Post ImprestSurrender"(var Imprest: Record Payments)
    var
        ImprestLines: Record "Imprest Lines";
        GenJnLine: Record "Gen. Journal Line";
        LineNo: Integer;
        GLEntry: Record "G/L Entry";
        ImprestHeader: Record Payments;
    begin

        IF CONFIRM(Text002,FALSE,Imprest."No.")=TRUE THEN BEGIN
         IF Imprest.Status<>Imprest.Status::Released THEN
           ERROR(Text003,Imprest."No.");

            GLEntry.RESET;
           GLEntry.SETRANGE(GLEntry."Document No.",Imprest."No.");
           GLEntry.SETRANGE(GLEntry.Reversed,FALSE);
           IF GLEntry.FINDFIRST THEN BEGIN
           Imprest.Posted:=TRUE;
           Imprest."Posted By":=USERID;
           Imprest."Posted Date":=TODAY;
           Imprest."Time Posted":=TIME;
           Imprest.MODIFY;
           EXIT;
            END;


            Imprest.TESTFIELD("Account No.");
            //Imprest.TESTFIELD("Paying Bank Account");
            Imprest.TESTFIELD(Date);
            Imprest.TESTFIELD(Payee);
            Imprest.TESTFIELD("Shortcut Dimension 1 Code");
            Imprest.TESTFIELD("Shortcut Dimension 2 Code");
           // Imprest.TESTFIELD("Shortcut Dimension 3 Code");
            Imprest.TESTFIELD("Posting Date");

        /*
          //Check if the imprest Lines have been populated
          ImprestLines.SETRANGE(ImprestLines."No.",Imprest."No.");
          IF NOT ImprestLines.FINDLAST  THEN
           ERROR(Text004);

        */

         Imprest.CALCFIELDS("Imprest Amount","Actual Amount Spent");
         /*IF Imprest."Imprest Amount"=0 THEN
        {  ERROR(Text005);}
        IF Imprest."Actual Amount Spent"=0 THEN
          ERROR(Text005);
          */

        IF Imprest.Posted THEN
         ERROR(Text006,Imprest."No.");


          CMSetup.GET();
          CMSetup.TESTFIELD("Imprest Due Date");
           CMSetup.TESTFIELD(CMSetup."IMPREST SUR Journal Batch Name");
           CMSetup.TESTFIELD(CMSetup."Imprest Surrender Template");

          GenJnLine.RESET;
          GenJnLine.SETRANGE(GenJnLine."Journal Template Name",CMSetup."Imprest Surrender Template");
          GenJnLine.SETRANGE(GenJnLine."Journal Batch Name",CMSetup."IMPREST SUR Journal Batch Name");
          GenJnLine.DELETEALL;



        /*
          // Delete Lines Present on the General Journal Line
          GenJnLine.RESET;
          GenJnLine.SETRANGE(GenJnLine."Journal Template Name",CMSetup."Imprest Template");
          GenJnLine.SETRANGE(GenJnLine."Journal Batch Name",Imprest."No.");
          GenJnLine.DELETEALL;

          Batch.INIT;
          IF CMSetup.GET() THEN
          Batch."Journal Template Name":=CMSetup."Imprest Template";
          Batch.Name:=Imprest."No.";
          IF NOT Batch.GET(Batch."Journal Template Name",Batch.Name) THEN
          Batch.INSERT;
          */
           LineNo:=1000;
          GenJnLine.INIT;
          GenJnLine."Journal Template Name":=CMSetup."Imprest Surrender Template";
          GenJnLine."Journal Batch Name":=CMSetup."IMPREST SUR Journal Batch Name";
          GenJnLine."Line No.":=LineNo;
          GenJnLine."Account Type":=GenJnLine."Account Type"::Employee;
          GenJnLine."Account No.":=Imprest."Account No.";
          GenJnLine."Posting Date":=Imprest."Posting Date";
          GenJnLine."Document No.":=Imprest."No.";
          GenJnLine."External Document No.":=Imprest."Imprest Memo No";
          GenJnLine.Description:='Surrendered by: '+Imprest.Payee;
          GenJnLine.Amount:=-Imprest."Actual Amount Spent";
          GenJnLine.VALIDATE(Amount);
          /*
          GenJnLine."Shortcut Dimension 1 Code":=Imprest."Shortcut Dimension 1 Code";
          GenJnLine.VALIDATE("Shortcut Dimension 1 Code");
          GenJnLine."Shortcut Dimension 2 Code":=Imprest."Shortcut Dimension 2 Code";
          GenJnLine.VALIDATE("Shortcut Dimension 2 Code");

        *///
        //Imprest.CALCFIELDS(Imprest."Dimension Set ID");

          //GenJnLine."Bal. Account Type":=GenJnLine."Bal. Account Type"::Customer;
         //// GenJnLine."Bal. Account No.":=Imprest."Account No.";
         // GenJnLine.VALIDATE("Bal. Account No.");

         GenJnLine."Applies-to Doc. No.":=Imprest."Reference No.";
          GenJnLine.VALIDATE(GenJnLine."Applies-to Doc. No.");

        GenJnLine."Dimension Set ID":=Imprest."Dimension Set ID";
        GenJnLine.VALIDATE(GenJnLine."Dimension Set ID");


          IF GenJnLine.Amount<>0 THEN
            GenJnLine.INSERT;


        //IMP surrender Lines Entries
        ImprestLines.RESET;
        ImprestLines.SETRANGE(ImprestLines.No,Imprest."No.");
        IF ImprestLines.FINDFIRST THEN BEGIN
        REPEAT
        //ImprestLines.TESTFIELD(ImprestLines."Job Task No.");
        ImprestLines.VALIDATE(ImprestLines.Amount);
        LineNo:=LineNo+10000;
        GenJnLine.INIT;
        //IF CMSetup.GET THEN
          GenJnLine."Journal Template Name":=CMSetup."Imprest Surrender Template";
          GenJnLine."Journal Batch Name":=CMSetup."IMPREST SUR Journal Batch Name";
        //GenJnLine."Journal Template Name":=CMSetup."PCASH Journal Template";
        //GenJnLine."Journal Batch Name":=CMSetup."PCASH Journal Batch Name";
        GenJnLine."Line No.":=LineNo;
        GenJnLine."Account Type":=ImprestLines."Account Type";
        GenJnLine."Account No.":=ImprestLines."Account No.";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
         IF Imprest."Posting Date"=0D THEN
          ERROR('You must specify the posting date');
        GenJnLine."Posting Date":=Imprest."Posting Date";
        GenJnLine."Document No.":=Imprest."No.";
        GenJnLine."External Document No.":=Imprest."Imprest Issue Doc. No";
        GenJnLine.Description:=ImprestLines.Purpose;
        GenJnLine.Amount:=ImprestLines."Actual Spent";
        //IF PCASH."Pay Mode"='CHEQUE' THEN
        //GenJnLine."Pay Mode":=PCASH."Pay Mode";
        GenJnLine."Currency Code":=Imprest."Currency Code";
        GenJnLine.VALIDATE("Currency Code");
        GenJnLine.VALIDATE(GenJnLine.Amount);


        //add jobs
        /*GenJnLine."Job No.":=Imprest.Project;
        GenJnLine."Job Task No.":=ImprestLines."Job Task No.";
        GenJnLine."Job Quantity":=1;
        GenJnLine.VALIDATE(GenJnLine."Job No.");
        GenJnLine.VALIDATE(GenJnLine."Job Task No.");
        GenJnLine.VALIDATE(GenJnLine."Job Quantity");*/ //Commented by Morris
        //end jobs

        //add jobs Morris
        GenJnLine."Job No.":=Imprest.Job;
        GenJnLine."Job Task No.":=Imprest."Job Task No";
        GenJnLine."Job Quantity":=1;
        GenJnLine.VALIDATE(GenJnLine."Job No.");
        GenJnLine.VALIDATE(GenJnLine."Job Task No.");
        GenJnLine.VALIDATE(GenJnLine."Job Quantity"); //Added by Morris
        //end jobs
        //GenJnLine."Shortcut Dimension 1 Code":=PCASHLines."Shortcut Dimension 1 Code";
        //GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
        //GenJnLine."Shortcut Dimension 2 Code":=PCASHLines."Shortcut Dimension 2 Code";
        //GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");

        GenJnLine."Dimension Set ID":=Imprest."Dimension Set ID";
        GenJnLine.VALIDATE(GenJnLine."Dimension Set ID");

        //GenJnLine."Applies-to Doc. Type":=GenJnLine."Applies-to Doc. Type"::Invoice;
        //GenJnLine."Applies-to Doc. No.":=PCASHLines."Applies to Doc. No";
        //GenJnLine.VALIDATE(GenJnLine."Applies-to Doc. No.");

        IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;

        UNTIL ImprestLines.NEXT=0;
        END;

           CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnLine);
           GLEntry.RESET;
           GLEntry.SETRANGE(GLEntry."Document No.",Imprest."No.");
           GLEntry.SETRANGE(GLEntry.Reversed,FALSE);
           //GLEntry.SETRANGE("Posting Date",Imprest."Posting Date");
           IF GLEntry.FINDFIRST THEN BEGIN
           Imprest.Posted:=TRUE;
           Imprest."Posted By":=USERID;
           Imprest."Posted Date":=TODAY;
           Imprest."Time Posted":=TIME;
          /// Imprest.Status:=Imprest.Status::Open;
           //Imprest."Payment Type":=Imprest."Payment Type"::"Imprest Surrender";
           //Update the Imprest Deadline
           //Imprest."Imprest Deadline":=CALCDATE(CMSetup."Imprest Due Date",TODAY);
           Imprest.MODIFY;

        /*IF ImprestHeader.GET(Imprest."Reference No.") THEN BEGIN
        ImprestHeader.Surrendered:=TRUE;
        ImprestHeader.MODIFY;
        END;
        */
           END;

        END;
    end;

    procedure PostBankTransfer(PCASH: Record Payments)
    var
        PCASHLines: Record "PV Lines";
        GenJnLine: Record "Gen. Journal Line";
        LineNo: Integer;
        VATSetup: Record "VAT Posting Setup";
        GLAccount: Record "G/L Account";
        Customer: Record Customer;
        Vendor: Record Vendor;
        GLEntry: Record "G/L Entry";
        CMSetup: Record "Cash Management Setup";
    begin
        IF CONFIRM('Are u sure u want to post this InterBank Transfer'+PCASH."No."+' ?')=TRUE THEN BEGIN
        IF PCASH.Status<>PCASH.Status::Released THEN
         ERROR('The InterBank Transfer No %1 has not been fully approved',PCASH."No.");
        IF PCASH.Posted THEN
         ERROR('InterBank Transfer %1 has been posted',PCASH."No.");
        PCASH.TESTFIELD(Date);
        PCASH.TESTFIELD("Paying Bank Account");
        //PCASH.TESTFIELD(PCASH.Payee);
        PCASH.TESTFIELD(PCASH."Pay Mode");
        PCASH.TESTFIELD(PCASH."Posting Date");
        IF PCASH."Pay Mode"='CHEQUE' THEN BEGIN
        PCASH.TESTFIELD(PCASH."Cheque No");
        PCASH.TESTFIELD(PCASH."Cheque Date");
        END;

        //Check Lines
        //Today
          PCASH.CALCFIELDS("Total Amount");
          IF PCASH."Total Amount"=0 THEN
          ERROR('Amount is cannot be zero');
          PCASHLines.RESET;
          PCASHLines.SETRANGE(PCASHLines.No,PCASH."No.");
          IF NOT PCASHLines.FINDLAST THEN
          ERROR('InterBank Transfer Lines cannot be empty');

          CMSetup.GET();
          // Delete Lines Present on the General Journal Line
          GenJnLine.RESET;
          GenJnLine.SETRANGE(GenJnLine."Journal Template Name",CMSetup."Bank TR Journal Template");
          GenJnLine.SETRANGE(GenJnLine."Journal Batch Name",CMSetup."Bank TR Journal Batch Name");
          GenJnLine.DELETEALL;

        /*
          Batch.INIT;
          IF CMSetup.GET() THEN
          Batch."Journal Template Name":=CMSetup."Payment Voucher Template";
          Batch.Name:=PV."No.";
          IF NOT Batch.GET(Batch."Journal Template Name",Batch.Name) THEN
          Batch.INSERT;
        */
        //Bank Entries
        //Today
        LineNo:=LineNo+10000;
        PCASH.CALCFIELDS(PCASH."Total Amount");
        PCASHLines.RESET;
        PCASHLines.SETRANGE(PCASHLines.No,PCASH."No.");
        PCASHLines.VALIDATE(PCASHLines.Amount);
        PCASHLines.CALCSUMS(PCASHLines.Amount);
        //PCASHLines.CALCSUMS(PCASHLines."W/Tax Amount");
        /////PCASHLines.CALCSUMS(PCASHLines."VAT Amount");
        //PCASHLines.CALCSUMS(PCASHLines."Retention Amount1");
        //PCASHLines.CALCSUMS(PCASHLines."Net Amount");


        GenJnLine.INIT;
        IF CMSetup.GET THEN
        GenJnLine."Journal Template Name":=CMSetup."Bank TR Journal Template";
        GenJnLine."Journal Batch Name":=CMSetup."Bank TR Journal Batch Name";
        GenJnLine."Line No.":=LineNo;
        GenJnLine."Account Type":=GenJnLine."Account Type"::"Bank Account";
        GenJnLine."Account No.":=PCASH."Paying Bank Account";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
         IF PCASH.Date=0D THEN
          ERROR('You must specify the Transfer date');
        GenJnLine."Posting Date":=PCASH."Posting Date";
        GenJnLine."Document No.":=PCASH."No.";
        GenJnLine."External Document No.":=PCASH."Cheque No";
        GenJnLine."Payment Method Code":=PCASH."Pay Mode";
        GenJnLine.Description:=PCASH."Payment Narration";
        GenJnLine.Amount:=-PCASH."Total Amount";//TODAY WAS AMOUNT1
        GenJnLine.VALIDATE("Currency Code");
        GenJnLine.VALIDATE(GenJnLine.Amount);//

        /*
        //add jobs
        GenJnLine."Job No.":=PCASH.Project;
        GenJnLine."Job Task No.":=PCASH."Job Task No.";
        GenJnLine.Quantity:=1;
        GenJnLine.VALIDATE(GenJnLine."Job No.");
        GenJnLine.VALIDATE(GenJnLine."Job Task No.");
        GenJnLine.VALIDATE(GenJnLine.Quantity);
        */
        //GenJnLine."Pay Mode":=PCASH."Pay Mode";//
        //IF PCASH."Pay Mode"='CHEQUE' THEN
        //GenJnLine."Cheque Date":=PCASH."Cheque Date";

        GenJnLine."Shortcut Dimension 1 Code":=PCASH."Shortcut Dimension 1 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
        GenJnLine."Shortcut Dimension 2 Code":=PCASH."Shortcut Dimension 2 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");

        GenJnLine."Dimension Set ID":=PCASH."Dimension Set ID";
        GenJnLine.VALIDATE(GenJnLine."Dimension Set ID");

        IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;

        //PCASH Lines Entries
        PCASHLines.RESET;
        PCASHLines.SETRANGE(PCASHLines.No,PCASH."No.");
        IF PCASHLines.FINDFIRST THEN BEGIN
        REPEAT
        PCASHLines.VALIDATE(PCASHLines.Amount);//WAS aMOUNT
        LineNo:=LineNo+10000;
        GenJnLine.INIT;
        IF CMSetup.GET THEN
        GenJnLine."Journal Template Name":=CMSetup."Bank TR Journal Template";
        GenJnLine."Journal Batch Name":=CMSetup."Bank TR Journal Batch Name";
        //GenJnLine."Journal Template Name":=CMSetup."PCASH Journal Template";
        //GenJnLine."Journal Batch Name":=CMSetup."PCASH Journal Batch Name";
        GenJnLine."Line No.":=LineNo;
        GenJnLine."Account Type":=PCASHLines."Account Type";
        GenJnLine."Account No.":=PCASHLines."Account No";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
         IF PCASH."Posting Date"=0D THEN
          ERROR('You must specify the Transfer date');
        GenJnLine."Posting Date":=PCASH."Posting Date";
        GenJnLine."Document No.":=PCASH."No.";
        GenJnLine."External Document No.":=PCASH."Cheque No";
        GenJnLine."Payment Method Code":=PCASH."Pay Mode";
        GenJnLine.Description:=PCASH."Payment Narration";
        //GenJnLine."Description 2":=PCASH."On behalf of";
        GenJnLine.Amount:=PCASHLines.Amount;
        //IF PCASH."Pay Mode"='CHEQUE' THEN
        //GenJnLine."Pay Mode":=PCASH."Pay Mode";
        GenJnLine."Currency Code":=PCASH."Currency Code";
        GenJnLine.VALIDATE("Currency Code");
        GenJnLine.VALIDATE(GenJnLine.Amount);

        /*
        //add jobs
        GenJnLine."Job No.":=PCASH.Project;
        GenJnLine."Job Task No.":=PCASH."Job Task No.";
        GenJnLine."Job Quantity":=1;
        GenJnLine.VALIDATE(GenJnLine."Job No.");
        GenJnLine.VALIDATE(GenJnLine."Job Task No.");
        GenJnLine.VALIDATE(GenJnLine."Job Quantity");
        //end jobs
        */
        GenJnLine."Shortcut Dimension 1 Code":=PCASHLines."Shortcut Dimension 1 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
        GenJnLine."Shortcut Dimension 2 Code":=PCASHLines."Shortcut Dimension 2 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");

        GenJnLine."Dimension Set ID":=PCASH."Dimension Set ID";
        GenJnLine.VALIDATE(GenJnLine."Dimension Set ID");
        /*
        GenJnLine."Applies-to Doc. Type":=GenJnLine."Applies-to Doc. Type"::Invoice;
        GenJnLine."Applies-to Doc. No.":=PCASHLines."Applies to Doc. No";
        GenJnLine.VALIDATE(GenJnLine."Applies-to Doc. No.");

        */

        IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;

        UNTIL PCASHLines.NEXT=0;
        END;



        CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnLine);
        /*GLEntry.RESET;
        GLEntry.SETRANGE(GLEntry."Document No.",PCASH."No.");
        GLEntry.SETRANGE(GLEntry.Reversed,FALSE);
        IF GLEntry.FINDFIRST THEN BEGIN*/
        PCASH.Posted:=TRUE;
        PCASH."Posted By":=USERID;
        PCASH."Posted Date":=TODAY;
        PCASH."Time Posted":=TIME;
        PCASH.MODIFY;//today


        //Create Imprest Surrender in the event the document originated from an imprest.
        /*
        IF PV."Original Document"=PV."Original Document"::Imprest THEN BEGIN
           PV."Payment Type":=PV."Payment Type"::"10";
           PV.Status:=PV.Status::Open;
           PV.MODIFY;
        END;
        */
        //END;


        END;



        //staff claims posting



        //end of staff claims posting
    end;

    procedure PostPettyCashSurrender(var PCash: Record Payments)
    var
        PCLines: Record "Petty Cash Lines";
        GenJnLine: Record "Gen. Journal Line";
        LineNo: Integer;
        GLEntry: Record "G/L Entry";
    begin

        IF CONFIRM(Text014,FALSE,PCash."No.")=TRUE THEN BEGIN
         IF PCash.Status<>PCash.Status::Released THEN
           ERROR(Text003,PCash."No.");

            PCash.TESTFIELD("Surrender Date");


         PCash.CALCFIELDS("Petty Cash Amount",PCash."Actual Petty Cash Amount Spent");
         IF PCash."Petty Cash Amount"=0 THEN
          ERROR(Text005);
        /*IF PCash."Actual Petty Cash Amount Spent"=0 THEN
          ERROR(Text016);*/


        IF PCash.Surrendered THEN
         ERROR(Text015,PCash."No.");


          CMSetup.GET();
          CMSetup.TESTFIELD("Petty Cash Surrender Template");
          CMSetup.TESTFIELD("PCASH Journal Batch Name");

          GenJnLine.RESET;
          GenJnLine.SETRANGE("Journal Template Name",CMSetup."Petty Cash Surrender Template");
          GenJnLine.SETRANGE("Journal Batch Name",CMSetup."PCASH Journal Batch Name");
          GenJnLine.DELETEALL;

          Batch.INIT;
          Batch."Journal Template Name":=CMSetup."Petty Cash Surrender Template";
          Batch.Name:=CMSetup."PCASH Journal Batch Name";
          IF NOT Batch.GET(Batch."Journal Template Name",Batch.Name) THEN
          Batch.INSERT;

           LineNo:=1000;
          GenJnLine.INIT;
          GenJnLine."Journal Template Name":=CMSetup."Petty Cash Surrender Template";
          GenJnLine."Journal Batch Name":=CMSetup."PCASH Journal Batch Name";
          GenJnLine."Line No.":=LineNo;
          GenJnLine."Account Type":=PCash."Account Type";
          GenJnLine."Account No.":=PCash."Account No.";
           IF PCash."Posting Date"=0D THEN
          ERROR('You must specify the posting date');
          GenJnLine."Posting Date":=PCash."Posting Date";
          GenJnLine."Document No.":=PCash."No.";
          GenJnLine.Description:='Petty Cash Surrendered by: '+PCash."Account Name";
          GenJnLine.Amount:=-PCash."Actual Petty Cash Amount Spent";
          GenJnLine.VALIDATE(Amount);
          /*
          GenJnLine."Shortcut Dimension 1 Code":=Imprest."Shortcut Dimension 1 Code";
          GenJnLine.VALIDATE("Shortcut Dimension 1 Code");
          GenJnLine."Shortcut Dimension 2 Code":=Imprest."Shortcut Dimension 2 Code";
          GenJnLine.VALIDATE("Shortcut Dimension 2 Code");

        *///
        //Imprest.CALCFIELDS(Imprest."Dimension Set ID");

          //GenJnLine."Bal. Account Type":=GenJnLine."Bal. Account Type"::Customer;
         //// GenJnLine."Bal. Account No.":=Imprest."Account No.";
         // GenJnLine.VALIDATE("Bal. Account No.");

        //Fred Post Application
        GenJnLine."Applies-to Doc. Type":=GenJnLine."Applies-to Doc. Type"::" ";
        GenJnLine."Applies-to Doc. No.":=PCash."Reference No.";
        GenJnLine.VALIDATE("Applies-to Doc. No.");
        //Fred End Post Application

        GenJnLine."Dimension Set ID":=PCash."Dimension Set ID";
        GenJnLine.VALIDATE(GenJnLine."Dimension Set ID");


          IF GenJnLine.Amount<>0 THEN
            GenJnLine.INSERT;


        //Petty Cash surrender Lines Entries
        PCLines.RESET;
        PCLines.SETRANGE(PCLines.No,PCash."No.");
        IF PCLines.FINDFIRST THEN BEGIN
        REPEAT
        PCLines.VALIDATE(PCLines.Amount);
        LineNo:=LineNo+10000;
        GenJnLine.INIT;
        GenJnLine."Journal Template Name":=CMSetup."Petty Cash Surrender Template";
        GenJnLine."Journal Batch Name":=CMSetup."PCASH Journal Batch Name";
        GenJnLine."Line No.":=LineNo;
        GenJnLine."Account Type":=PCLines."Account Type";
        GenJnLine."Account No.":=PCLines."Account No";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
         IF PCash."Posting Date"=0D THEN
          ERROR('You must specify the posting date');
        GenJnLine."Posting Date":=PCash."Posting Date";
        GenJnLine."Document No.":=PCash."No.";
        //PCLines.TESTFIELD(Description);
        GenJnLine.Description:='Petty Cash for  '+PCash."Payment Narration";
        GenJnLine.Amount:=PCLines."Actual Spent";
        GenJnLine."Currency Code":=PCash."Currency Code";
        GenJnLine.VALIDATE("Currency Code");
        GenJnLine.VALIDATE(GenJnLine.Amount);

        //Set these fields to blanks
        GenJnLine."Gen. Posting Type":=GenJnLine."Gen. Posting Type"::" ";
        GenJnLine.VALIDATE("Gen. Posting Type");
        GenJnLine."Gen. Bus. Posting Group":='';
        GenJnLine.VALIDATE("Gen. Bus. Posting Group");
        GenJnLine."Gen. Prod. Posting Group":='';
        GenJnLine.VALIDATE("Gen. Prod. Posting Group");
        GenJnLine."VAT Bus. Posting Group":='';
        GenJnLine.VALIDATE("VAT Bus. Posting Group");
        GenJnLine."VAT Prod. Posting Group":='';
        GenJnLine.VALIDATE("VAT Prod. Posting Group");

        //add jobs
        //GenJnLine."Job No.":=PCash.Project;
        //GenJnLine."Job Task No.":=PCash."Job Task No.";
        GenJnLine."Job No.":=PCash.Job;
        GenJnLine."Job Task No.":=PCash."Job Task No";
        GenJnLine."Job Quantity":=1;
        GenJnLine.VALIDATE(GenJnLine."Job No.");
        GenJnLine.VALIDATE(GenJnLine."Job Task No.");
        GenJnLine.VALIDATE(GenJnLine."Job Quantity");
        //end jobs


        GenJnLine."Dimension Set ID":=PCash."Dimension Set ID";
        GenJnLine.VALIDATE(GenJnLine."Dimension Set ID");

         IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;

        UNTIL PCLines.NEXT=0;
        END;

           CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnLine);
           GLEntry.RESET;
           GLEntry.SETRANGE(GLEntry."Document No.",PCash."No.");
           GLEntry.SETRANGE(GLEntry.Reversed,FALSE);
           //GLEntry.SETRANGE("Posting Date",PCash."Posting Date");
           IF GLEntry.FINDSET THEN BEGIN
           PCash.Surrendered:=TRUE;
           PCash."Surrendered By":=USERID;
           PCash."Date Surrendered":=TODAY;
           PCash.MODIFY;
           END;

        END;
    end;

    local procedure UpdatePCLines(PCash: Record Payments)
    var
        PCLines: Record "Petty Cash Lines";
        PVLines: Record "PV Lines";
    begin
        PVLines.RESET;
        PVLines.SETRANGE(No,PCash."No.");
         IF PVLines.FIND('-') THEN
           REPEAT
            PCLines.INIT;
            PCLines.No:=PVLines.No;
            PCLines."Line No":=PVLines."Line No";
            PCLines."Account Type":=PVLines."Account Type";
            PCLines."Account No":=PVLines."Account No";
            PCLines."Account Name":=PVLines."Account Name";
            PCLines.Description:=PVLines.Description;
            PCLines.Amount:=PVLines.Amount;
            PCLines.VALIDATE(Amount);
             IF NOT PCLines.GET(PCLines.No,PCLines."Line No") THEN
             PCLines.INSERT;
           UNTIL
          PVLines.NEXT=0;
    end;

    procedure PostReceipt(ReceiptRec: Record "Receipts Header1")
    var
        RcptLines: Record "Receipt Lines1";
        GenJnLine: Record "Gen. Journal Line";
        LineNo: Integer;
        VATSetup: Record "VAT Posting Setup";
        GLAccount: Record "G/L Account";
        Customer: Record Customer;
        Vendor: Record Vendor;
        GLEntry: Record "G/L Entry";
        CMSetup: Record "Cash Management Setup";
    begin
        IF CONFIRM(Text017,FALSE,ReceiptRec."No.")=TRUE THEN BEGIN

        IF ReceiptRec.Posted=TRUE THEN
        ERROR(Text018,ReceiptRec."No.");
        ReceiptRec.TESTFIELD(Date);
        ReceiptRec.TESTFIELD("Bank Code");
        ReceiptRec.TESTFIELD("Received From");
        ReceiptRec.TESTFIELD("Pay Mode");

        IF ReceiptRec."Pay Mode"='CHEQUE' THEN
        BEGIN
         ReceiptRec.TESTFIELD("Cheque No");
         ReceiptRec.TESTFIELD("Cheque Date");
        END;

        ReceiptRec.CALCFIELDS(Amount);
        //Check Lines
          IF ReceiptRec.Amount=0 THEN
          ERROR('Amount cannot be zero');
          RcptLines.RESET;
          RcptLines.SETRANGE("Receipt No.",ReceiptRec."No.");
          IF NOT RcptLines.FINDLAST THEN
          ERROR('Receipt Lines cannot be empty');

          CMSetup.GET();
          // Delete Lines Present on the General Journal Line
          GenJnLine.RESET;
          GenJnLine.SETRANGE(GenJnLine."Journal Template Name",CMSetup."Receipt Template");
          GenJnLine.SETRANGE(GenJnLine."Journal Batch Name",CMSetup."Receipt Batch Name");
          GenJnLine.DELETEALL;


          Batch.INIT;
          IF CMSetup.GET() THEN
          Batch."Journal Template Name":=CMSetup."Receipt Template";
          Batch.Name:=CMSetup."Receipt Batch Name";
          IF NOT Batch.GET(Batch."Journal Template Name",Batch.Name) THEN
          Batch.INSERT;

        //Bank Entries
        LineNo:=LineNo+10000;

        RcptLines.RESET;
        RcptLines.SETRANGE("Receipt No.",ReceiptRec."No.");
        RcptLines.VALIDATE(Amount);
        RcptLines.CALCSUMS(Amount);



        GenJnLine.INIT;
        IF CMSetup.GET THEN
        GenJnLine."Journal Template Name":=CMSetup."Receipt Template";
        GenJnLine."Journal Batch Name":=CMSetup."Receipt Batch Name";
        GenJnLine."Line No.":=LineNo;
        GenJnLine."Account Type":=GenJnLine."Account Type"::"Bank Account";
        GenJnLine."Account No.":=ReceiptRec."Bank Code";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
         IF ReceiptRec.Date=0D THEN
          ERROR('You must specify the Receipt date');
        GenJnLine."Posting Date":=ReceiptRec.Date;
        GenJnLine."Document No.":=ReceiptRec."No.";
        GenJnLine."External Document No.":=ReceiptRec."Cheque No";
        GenJnLine."Payment Method Code":=ReceiptRec."Pay Mode";
        GenJnLine.Description:='Received from:'+ReceiptRec."Received From";
        GenJnLine.Amount:=ReceiptRec.Amount;
        GenJnLine."Currency Code":=ReceiptRec."Currency Code";
        GenJnLine.VALIDATE("Currency Code");
        GenJnLine.VALIDATE(GenJnLine.Amount);
        GenJnLine."Shortcut Dimension 1 Code":=ReceiptRec."Shortcut Dimension 1 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
        GenJnLine."Shortcut Dimension 2 Code":=ReceiptRec."Shortcut Dimension 2 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");
        GenJnLine."Dimension Set ID" :=ReceiptRec."Dimension Set ID";

        IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;

        //Receipt Lines Entries
        RcptLines.RESET;
        RcptLines.SETRANGE(RcptLines."Receipt No.",ReceiptRec."No.");
        IF RcptLines.FINDFIRST THEN BEGIN
        REPEAT
        RcptLines.VALIDATE(RcptLines.Amount);
        LineNo:=LineNo+10000;
        GenJnLine.INIT;
        IF CMSetup.GET THEN
        GenJnLine."Journal Template Name":=CMSetup."Receipt Template";
        GenJnLine."Journal Batch Name":=CMSetup."Receipt Batch Name";
        GenJnLine."Line No.":=LineNo;
        GenJnLine."Account Type":=RcptLines."Account Type";
        GenJnLine."Account No.":=RcptLines."Account No.";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
        GenJnLine."Posting Date":=ReceiptRec.Date;
        GenJnLine."Document No.":=ReceiptRec."No.";
        GenJnLine."External Document No.":=ReceiptRec."Cheque No";
        GenJnLine."Payment Method Code":=ReceiptRec."Pay Mode";
        GenJnLine.Description:='Received from:'+ReceiptRec."Received From";
        GenJnLine.Amount:=-RcptLines.Amount;
        GenJnLine."Currency Code":=ReceiptRec."Currency Code";
        GenJnLine.VALIDATE("Currency Code");
        GenJnLine.VALIDATE(GenJnLine.Amount);
        GenJnLine."Shortcut Dimension 1 Code":=ReceiptRec."Shortcut Dimension 1 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
        GenJnLine."Shortcut Dimension 2 Code":=ReceiptRec."Shortcut Dimension 2 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");
        GenJnLine."Dimension Set ID" :=ReceiptRec."Dimension Set ID";
        //GenJnLine."Shortcut Dimension 3 Code":=RcptLines."Shortcut Dimension 3 Code";
        //GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 3 Code");

        //Application of document

        IF GenJnLine."Account Type"=GenJnLine."Account Type"::Customer THEN BEGIN
        GenJnLine."Applies-to Doc. Type":=GenJnLine."Applies-to Doc. Type"::Invoice;
        GenJnLine."Applies-to Doc. No.":=RcptLines."Applies to Doc. No";
        GenJnLine.VALIDATE(GenJnLine."Applies-to Doc. No.");
        END;

        IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;

        UNTIL RcptLines.NEXT=0;
        END;

        CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnLine);
        GLEntry.RESET;
        GLEntry.SETRANGE(GLEntry."Document No.",ReceiptRec."No.");
        GLEntry.SETRANGE(GLEntry.Reversed,FALSE);
        IF GLEntry.FINDFIRST THEN BEGIN
        ReceiptRec.Posted:=TRUE;
        ReceiptRec."Posted By":=USERID;
        ReceiptRec."Posted Date":=ReceiptRec.Date;
        ReceiptRec."Posted Time":=TIME;
        ReceiptRec."Posting Date":=ReceiptRec.Date;
        ReceiptRec.MODIFY;

        END;

        END;
    end;

    procedure PostImprestMemoSurr(var ImprestMemo: Record "Imprest Memo")
    var
        JobPlanningLines: Record "Job Planning Line";
        LineNo: Integer;
        ProjectMembers: Record "Project Members";
        WorkType: Record "Work Type";
        Casuals: Record Casuals;
        OtherCosts: Record "Other Costs";
    begin
        IF NOT CONFIRM (Text019,FALSE,ImprestMemo."No.") THEN
          EXIT;

        WITH ImprestMemo DO BEGIN
          //Check if Posted
           IF Posted AND Surrendered THEN
             ERROR(Text020);

          //
          //Check totals
         /*
         ImprestMemo.CALCFIELDS("Actual Subsistence Allowance");
         IF ImprestMemo."Actual Subsistence Allowance"=0 THEN
           ERROR(Text012);
           */

          //Loop through Project Members
          ProjectMembers.RESET;
          ProjectMembers.SETRANGE("Imprest Memo No.",ImprestMemo."No.");
          ProjectMembers.SETRANGE(Posted,FALSE);
           IF ProjectMembers.FIND('-') THEN
             REPEAT
                ProjectMembers.Posted:=TRUE;
                ProjectMembers.MODIFY;
               //END;
             UNTIL ProjectMembers.NEXT=0;
         //

        //Loop Through the casuals
         Casuals.RESET;
         Casuals.SETRANGE("Imprest Memo No.","No.");
         Casuals.SETRANGE(Posted,FALSE);
          IF Casuals.FIND('-') THEN
            REPEAT
              Casuals.TESTFIELD("Resource No.");

                 Casuals.Posted:=TRUE;
                 Casuals.MODIFY;

               //END;
            UNTIL Casuals.NEXT=0;
        //

        //Loop Through the Miscelleneous Costs

         OtherCosts.RESET;
         OtherCosts.SETRANGE("Imprest Memo No.","No.");
         OtherCosts.SETRANGE(Posted,FALSE);
          IF OtherCosts.FIND('-') THEN
            REPEAT
              OtherCosts.TESTFIELD("No.");

                OtherCosts.Posted:=TRUE;
                OtherCosts.MODIFY;
               //END;
            UNTIL OtherCosts.NEXT=0;
        //

        Posted:=TRUE;
        "Posted By":=USERID;
          Surrendered:=TRUE;
        MODIFY;
        //

        //
        END;

        //post of staff claims
    end;

    procedure PostStaffClaims(Sclaims: Record Payments)
    var
        GenJnLine: Record "Gen. Journal Line";
        sclaimlines: Record "PV Lines";
        LineNo: Integer;
    begin
        IF CONFIRM(text024,FALSE,Sclaims."No.")=TRUE THEN BEGIN
         IF Sclaims.Status<>Sclaims.Status::Released THEN
           ERROR(Text023,Sclaims."No.");
           Sclaims.TESTFIELD(Sclaims.Date);
           Sclaims.CALCFIELDS(Sclaims."Total Amount");
         IF Sclaims."Total Amount"=0 THEN
          ERROR(text022);
          CMSetup.GET();
          CMSetup.TESTFIELD(CMSetup."Staff Claim Journal Template");
          CMSetup.TESTFIELD(CMSetup."Staff Claim Journal Batch Name");
          GenJnLine.RESET;
          GenJnLine.SETRANGE("Journal Template Name",CMSetup."Staff Claim Journal Template");
          GenJnLine.SETRANGE("Journal Batch Name",CMSetup."Staff Claim Journal Batch Name");
          GenJnLine.DELETEALL;
          Batch.INIT;
          Batch."Journal Template Name":=CMSetup."Staff Claim Journal Template";
          Batch.Name:=CMSetup."Staff Claim Journal Batch Name";
          IF NOT Batch.GET(Batch."Journal Template Name",Batch.Name) THEN
          Batch.INSERT;
          LineNo:=1000;
          GenJnLine.INIT;
          GenJnLine."Journal Template Name":=CMSetup."Staff Claim Journal Template";
          GenJnLine."Journal Batch Name":=CMSetup."Staff Claim Journal Batch Name";
          GenJnLine."Line No.":=LineNo;
          GenJnLine."Account Type":=Sclaims."Account Type";
          GenJnLine."Account No.":=Sclaims."Account No.";
          GenJnLine."Posting Date":=Sclaims."Posting Date";
         // GenJnLine."Document Type":=GenJnLine."Document Type"::I;
          GenJnLine."Document No.":=Sclaims."No.";
          GenJnLine."External Document No.":=Sclaims."Account No.";
          GenJnLine.Description:='Staff Claim From:  '+ Sclaims."Account Name";
          GenJnLine.Amount:=-Sclaims."Total Amount";
          GenJnLine.VALIDATE(Amount);

          //Added for Jobs
          GenJnLine."Job No.":=Sclaims.Job;
          GenJnLine."Job Task No.":=Sclaims."Job Task No";

        GenJnLine."Dimension Set ID":=Sclaims."Dimension Set ID";
        GenJnLine.VALIDATE(GenJnLine."Dimension Set ID");


          IF GenJnLine.Amount<>0 THEN
            GenJnLine.INSERT;


        //Staff Claim Lines
        sclaimlines.RESET;
        sclaimlines.SETRANGE(sclaimlines.No,Sclaims."No.");
        IF sclaimlines.FINDFIRST THEN BEGIN
        REPEAT
        sclaimlines.VALIDATE(sclaimlines.Amount);
        LineNo:=LineNo+10000;
        GenJnLine.INIT;
        GenJnLine."Journal Template Name":=CMSetup."Staff Claim Journal Template";
        GenJnLine."Journal Batch Name":=CMSetup."Staff Claim Journal Batch Name";
        GenJnLine."Line No.":=LineNo;
        GenJnLine."Account Type":=sclaimlines."Account Type";
        GenJnLine."Account No.":=sclaimlines."Account No";
        GenJnLine."External Document No.":=Sclaims."Account No.";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
         IF Sclaims."Posting Date"=0D THEN
          ERROR('You must specify the posting date');
        GenJnLine."Posting Date":=Sclaims."Posting Date";
        //GenJnLine."Document Type":=GenJnLine."Document Type"::Refund;
        GenJnLine."Document No.":=Sclaims."No.";
        GenJnLine."External Document No.":=Sclaims."Account No.";
        sclaimlines.TESTFIELD(Description);
        GenJnLine.Description:=sclaimlines.Description;
        GenJnLine.Amount:=sclaimlines.Amount;
        GenJnLine.VALIDATE(GenJnLine.Amount);

        //Job ledger entries

        //Added for Jobs
        GenJnLine."Job No.":=Sclaims.Job;
        GenJnLine."Job Task No.":=Sclaims."Job Task No";

        GenJnLine."Job Quantity":=1;
        GenJnLine.VALIDATE(GenJnLine."Job No.");
        GenJnLine.VALIDATE(GenJnLine."Job Task No.");
        GenJnLine.VALIDATE(GenJnLine."Job Quantity");
        //end jobs

        GenJnLine."Dimension Set ID":=Sclaims."Dimension Set ID";
        GenJnLine.VALIDATE(GenJnLine."Dimension Set ID");

         IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;

        UNTIL sclaimlines.NEXT=0;
        END;

           CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnLine);
           Sclaims.Posted:=TRUE;
           Sclaims."Posted By":=USERID;
           Sclaims."Posted Date":=TODAY;
           Sclaims.MODIFY;

        END;

        //end of staff claim post
    end;

    procedure SendforPosting(var Imprest: Record Payments)
    var
        ImprestLines: Record Payments;
        GenJnLine: Record "Gen. Journal Line";
        LineNo: Integer;
        GLEntry: Record "G/L Entry";
        ImpLine: Record "Imprest Lines";
    begin

        IF CONFIRM(Text102,FALSE,Imprest."No.")=TRUE THEN BEGIN
         IF Imprest.Status<>Imprest.Status::Released THEN
           ERROR(Text003,Imprest."No.");


            Imprest.TESTFIELD("Account No.");
            Imprest.TESTFIELD("Paying Bank Account");
            Imprest.TESTFIELD(Date);
            Imprest.TESTFIELD(Payee);
            Imprest.TESTFIELD("Pay Mode");
            Imprest.TESTFIELD("Shortcut Dimension 1 Code");
            Imprest.TESTFIELD("Shortcut Dimension 2 Code");
            //Imprest.TESTFIELD("Shortcut Dimension 3 Code");
           // Imprest.TESTFIELD("Posting Date");


         IF Imprest."Pay Mode"='CHEQUE' THEN BEGIN
             Imprest.TESTFIELD("Cheque No");
             Imprest.TESTFIELD("Cheque Date");
          END;
          //Check if the imprest Lines have been populated
          ImprestLines.SETRANGE(ImprestLines."No.",Imprest."No.");
          IF NOT ImprestLines.FINDLAST  THEN
           ERROR(Text004);

         Imprest.CALCFIELDS("Imprest Amount");
         IF Imprest."Imprest Amount"=0 THEN
          ERROR(Text005);

        IF Imprest.Posted THEN
         ERROR(Text006,Imprest."No.");

        Imprest."Send for Posting":=TRUE;
        Imprest.MODIFY;
        MESSAGE('Imprest %1 has been sent for posting successfully',Imprest."No.");

         END;
    end;

    procedure PostDIV(ReceiptRec: Record "Receipts Header1")
    var
        RcptLines: Record "Receipt Lines1";
        GenJnLine: Record "Gen. Journal Line";
        LineNo: Integer;
        VATSetup: Record "VAT Posting Setup";
        GLAccount: Record "G/L Account";
        Customer: Record Customer;
        Vendor: Record Vendor;
        GLEntry: Record "G/L Entry";
        CMSetup: Record "Cash Management Setup";
    begin
        IF CONFIRM(Text017,FALSE,ReceiptRec."No.")=TRUE THEN BEGIN

        IF ReceiptRec.Posted=TRUE THEN
        ERROR(Text018,ReceiptRec."No.");
        ReceiptRec.TESTFIELD(Date);
        ReceiptRec.TESTFIELD("Bank Code");
        ReceiptRec.TESTFIELD("Received From");
        ReceiptRec.TESTFIELD("Pay Mode");

        IF ReceiptRec."Pay Mode"='CHEQUE' THEN
        BEGIN
         ReceiptRec.TESTFIELD("Cheque No");
         ReceiptRec.TESTFIELD("Cheque Date");
        END;

        ReceiptRec.CALCFIELDS(Amount);
        //Check Lines
          IF ReceiptRec.Amount=0 THEN
          ERROR('Amount cannot be zero');
          RcptLines.RESET;
          RcptLines.SETRANGE("Receipt No.",ReceiptRec."No.");
          IF NOT RcptLines.FINDLAST THEN
          ERROR('Receipt Lines cannot be empty');

          CMSetup.GET();
          // Delete Lines Present on the General Journal Line
          GenJnLine.RESET;
          GenJnLine.SETRANGE(GenJnLine."Journal Template Name",CMSetup."Receipt Template");
          GenJnLine.SETRANGE(GenJnLine."Journal Batch Name",CMSetup."Receipt Batch Name");
          GenJnLine.DELETEALL;


          Batch.INIT;
          IF CMSetup.GET() THEN
          Batch."Journal Template Name":=CMSetup."Receipt Template";
          Batch.Name:=CMSetup."Receipt Batch Name";
          IF NOT Batch.GET(Batch."Journal Template Name",Batch.Name) THEN
          Batch.INSERT;

        //Bank Entries
        LineNo:=LineNo+10000;

        RcptLines.RESET;
        RcptLines.SETRANGE("Receipt No.",ReceiptRec."No.");
        RcptLines.VALIDATE(Amount);
        RcptLines.CALCSUMS(Amount);



        GenJnLine.INIT;
        IF CMSetup.GET THEN
        GenJnLine."Journal Template Name":=CMSetup."Receipt Template";
        GenJnLine."Journal Batch Name":=CMSetup."Receipt Batch Name";
        GenJnLine."Line No.":=LineNo;
        GenJnLine."Account Type":=GenJnLine."Account Type"::"Bank Account";
        GenJnLine."Account No.":=ReceiptRec."Bank Code";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
         IF ReceiptRec.Date=0D THEN
          ERROR('You must specify the Receipt date');
        GenJnLine."Posting Date":=ReceiptRec.Date;
        GenJnLine."Document No.":=ReceiptRec."No.";
        GenJnLine."External Document No.":=ReceiptRec."Cheque No";
        GenJnLine."Payment Method Code":=ReceiptRec."Pay Mode";
        GenJnLine.Description:='Received from:'+ReceiptRec."Received From";
        GenJnLine.Amount:=ReceiptRec.Amount;
        GenJnLine."Currency Code":=ReceiptRec."Currency Code";
        GenJnLine.VALIDATE("Currency Code");
        GenJnLine.VALIDATE(GenJnLine.Amount);
        GenJnLine."Shortcut Dimension 1 Code":=ReceiptRec."Shortcut Dimension 1 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
        GenJnLine."Shortcut Dimension 2 Code":=ReceiptRec."Shortcut Dimension 2 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");
        GenJnLine."Dimension Set ID" :=ReceiptRec."Dimension Set ID";

        IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;

        //Receipt Lines Entries
        RcptLines.RESET;
        RcptLines.SETRANGE(RcptLines."Receipt No.",ReceiptRec."No.");
        IF RcptLines.FINDFIRST THEN BEGIN
        REPEAT
        RcptLines.VALIDATE(RcptLines.Amount);
        LineNo:=LineNo+10000;
        GenJnLine.INIT;
        IF CMSetup.GET THEN
        GenJnLine."Journal Template Name":=CMSetup."Receipt Template";
        GenJnLine."Journal Batch Name":=CMSetup."Receipt Batch Name";
        GenJnLine."Line No.":=LineNo;
        GenJnLine."Account Type":=RcptLines."Account Type";
        GenJnLine."Account No.":=RcptLines."Account No.";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
        GenJnLine."Posting Date":=ReceiptRec.Date;
        GenJnLine."Document No.":=ReceiptRec."No.";
        GenJnLine."External Document No.":=ReceiptRec."Cheque No";
        GenJnLine."Payment Method Code":=ReceiptRec."Pay Mode";
        GenJnLine.Description:='Received from:'+ReceiptRec."Received From";
        GenJnLine.Amount:=-RcptLines.Amount;
        GenJnLine."Currency Code":=ReceiptRec."Currency Code";
        GenJnLine.VALIDATE("Currency Code");
        GenJnLine.VALIDATE(GenJnLine.Amount);
        GenJnLine."Shortcut Dimension 1 Code":=ReceiptRec."Shortcut Dimension 1 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
        GenJnLine."Shortcut Dimension 2 Code":=ReceiptRec."Shortcut Dimension 2 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");
        GenJnLine."Dimension Set ID" :=ReceiptRec."Dimension Set ID";
        //GenJnLine."Shortcut Dimension 3 Code":=RcptLines."Shortcut Dimension 3 Code";
        //GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 3 Code");

        IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;

        UNTIL RcptLines.NEXT=0;
        END;

        //DIV
        LineNo:=LineNo+10000;
        GenJnLine.INIT;
        IF CMSetup.GET THEN
        GenJnLine."Journal Template Name":=CMSetup."Receipt Template";
        GenJnLine."Journal Batch Name":=CMSetup."Receipt Batch Name";
        GenJnLine."Line No.":=LineNo;
        GenJnLine."Account Type":=GenJnLine."Account Type"::"G/L Account";
        GenJnLine."Account No.":=ReceiptRec."Expense Account";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
         IF ReceiptRec.Date=0D THEN
          ERROR('You must specify the Receipt date');
        GenJnLine."Posting Date":=ReceiptRec.Date;
        GenJnLine."Document No.":=ReceiptRec."No.";
        GenJnLine."External Document No.":=ReceiptRec."Cheque No";
        GenJnLine."Payment Method Code":=ReceiptRec."Pay Mode";
        GenJnLine.Description:='Received from:'+ReceiptRec."Received From";
        GenJnLine.Amount:=-ReceiptRec.Amount;
        GenJnLine."Currency Code":=ReceiptRec."Currency Code";
        GenJnLine.VALIDATE("Currency Code");
        GenJnLine.VALIDATE(GenJnLine.Amount);
        GenJnLine."Shortcut Dimension 1 Code":=ReceiptRec."Shortcut Dimension 1 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
        GenJnLine."Shortcut Dimension 2 Code":=ReceiptRec."Shortcut Dimension 2 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");
        GenJnLine."Dimension Set ID" :=ReceiptRec."Dimension Set ID";

        IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;

        //Receipt Lines Entries
        RcptLines.RESET;
        RcptLines.SETRANGE(RcptLines."Receipt No.",ReceiptRec."No.");
        IF RcptLines.FINDFIRST THEN BEGIN
        REPEAT
        RcptLines.VALIDATE(RcptLines.Amount);
        LineNo:=LineNo+10000;
        GenJnLine.INIT;
        IF CMSetup.GET THEN
        GenJnLine."Journal Template Name":=CMSetup."Receipt Template";
        GenJnLine."Journal Batch Name":=CMSetup."Receipt Batch Name";
        GenJnLine."Line No.":=LineNo;
        GenJnLine."Account Type":=RcptLines."Account Type";
        GenJnLine."Account No.":=RcptLines."Account No.";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
        GenJnLine."Posting Date":=ReceiptRec.Date;
        GenJnLine."Document No.":=ReceiptRec."No.";
        GenJnLine."External Document No.":=ReceiptRec."Cheque No";
        GenJnLine."Payment Method Code":=ReceiptRec."Pay Mode";
        GenJnLine.Description:='Received from:'+ReceiptRec."Received From";
        GenJnLine.Amount:=RcptLines.Amount;
        GenJnLine."Currency Code":=ReceiptRec."Currency Code";
        GenJnLine.VALIDATE("Currency Code");
        GenJnLine.VALIDATE(GenJnLine.Amount);
        GenJnLine."Shortcut Dimension 1 Code":=ReceiptRec."Shortcut Dimension 1 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
        GenJnLine."Shortcut Dimension 2 Code":=ReceiptRec."Shortcut Dimension 2 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");
        GenJnLine."Dimension Set ID" :=ReceiptRec."Dimension Set ID";
        //GenJnLine."Shortcut Dimension 3 Code":=RcptLines."Shortcut Dimension 3 Code";
        //GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 3 Code");

        IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;

        UNTIL RcptLines.NEXT=0;
        END;

        CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnLine);
        GLEntry.RESET;
        GLEntry.SETRANGE(GLEntry."Document No.",ReceiptRec."No.");
        GLEntry.SETRANGE(GLEntry.Reversed,FALSE);
        IF GLEntry.FINDFIRST THEN BEGIN
        ReceiptRec.Posted:=TRUE;
        ReceiptRec."Posted By":=USERID;
        ReceiptRec."Posted Date":=ReceiptRec.Date;
        ReceiptRec."Posted Time":=TIME;
        ReceiptRec.MODIFY;

        END;

        END;
    end;

    local procedure CreatePettyCashSurrender(PettyCash: Record Payments; PettyCashLines: Record "PV Lines")
    var
        PettyCashSurrender: Record Payments;
        PettCashSurrLines: Record "Petty Cash Lines";
    begin
        PettyCashSurrender.INIT;
        PettyCashSurrender."Document Type":=PettyCashSurrender."Document Type"::Surrender;
        PettyCashSurrender."Payment Type":=PettyCashSurrender."Payment Type"::"Petty Cash Surrender";
        PettyCashSurrender."No.":='';
        PettyCashSurrender.Date:=PettyCash.Date;
        PettyCashSurrender."Pay Mode":=PettyCash."Pay Mode";
        PettyCashSurrender."Paying Bank Account":=PettyCash."Paying Bank Account";
        PettyCashSurrender."Account Name":=PettyCash."Account Name";
        PettyCashSurrender."Account No.":=PettyCash."Account No.";
        PettyCashSurrender."Account Type":=PettyCash."Account Type";
        PettyCashSurrender."Bank Name":=PettyCash."Bank Name";
        PettyCashSurrender."Payment Narration":=PettyCash."Payment Narration";
        PettyCashSurrender."Posting Date":=PettyCash."Posting Date";
        PettyCashSurrender."Shortcut Dimension 1 Code":=PettyCash."Shortcut Dimension 1 Code";
        PettyCashSurrender."Shortcut Dimension 2 Code":=PettyCash."Shortcut Dimension 2 Code";
        PettyCashSurrender."Shortcut Dimension 3 Code":=PettyCash."Shortcut Dimension 3 Code";
        PettyCashSurrender."Shortcut Dimension 4 Code":=PettyCash."Shortcut Dimension 4 Code";
        //PettyCashSurrender."Shortcut Dimension 1 Code":=PettyCash."Shortcut Dimension 1 Code";
        PettyCashSurrender.Job:=PettyCash.Job;
        PettyCashSurrender."Job Task No":=PettyCash."Job Task No";
        PettyCashSurrender."Job Task No.":=PettyCash."Job Task No.";
        PettyCashSurrender.Payee:=PettyCash.Payee;
        //PettyCashSurrender.VALIDATE("Department Code",PettyCash."Department Code");
        PettyCashSurrender.VALIDATE("Dimension Set ID",PettyCash."Dimension Set ID");
        PettyCashSurrender."Reference No.":=PettyCash."No.";
        PettyCashSurrender.Status:=PettyCash.Status;
        PettyCashSurrender.Posted:=PettyCash.Posted;
        PettyCashSurrender.INSERT(TRUE);

        i := 0;
        PettyCashLines.RESET;
        PettyCashLines.SETRANGE(PettyCashLines.No,PettyCash."No.");
        IF PettyCashLines.FINDSET THEN BEGIN
         REPEAT
            i := i + 1;
            PettCashSurrLines.No:=PettyCashSurrender."No.";
            PettCashSurrLines.VALIDATE("Account No",PettyCashLines."Account No");
            PettCashSurrLines."Account Type":=PettyCashLines."Account Type";
            PettCashSurrLines.VALIDATE(Amount,PettyCashLines.Amount);
            PettCashSurrLines."Entry No" := i;
            //PettCashSurrLines.Date:=PettyCashLines.Date;
            //PettCashSurrLines."Applies to Doc. No":=PettyCash."Applies- To Doc No.";
            //PettCashSurrLines."Applies-to Doc. No.":=PettyCash."Applies- To Doc No.";
            PettCashSurrLines.INSERT(TRUE);
           // MESSAGE('%2 - %1 inserted',PettyCashLines.Amount,i);
         UNTIL PettyCashLines.NEXT = 0;
        END;
    end;

    procedure PostWarrantVoucher(Warrant: Record Payments)
    var
        ImprestVoucherLines: Record "Imprest Voucher Lines";
        GenJnLine: Record "Gen. Journal Line";
        LineNo: Integer;
        GLAccount: Record "G/L Account";
        Employee: Record Employee;
        GLEntry: Record "G/L Entry";
        CMSetup: Record "Cash Management Setup";
    begin
        IF DIALOG.CONFIRM('Are you sure you want to post the Warrant Voucher No. '+Warrant."No."+' ?',TRUE) THEN BEGIN
            IF Warrant.Status<>Warrant.Status::Released THEN
                    ERROR('The Warrant Voucher No %1 has not been fully approved',Warrant."No.");
            IF Warrant.Posted THEN
                    ERROR('Warrant Voucher %1 has been posted',Warrant."No.");
                    Warrant.TESTFIELD("Paying Bank Account");
                    Warrant.TESTFIELD(Warrant."Pay Mode");
                    Warrant.TESTFIELD("Cheque No");
                    Warrant.TESTFIELD(Warrant."Posting Date");
                    Warrant.TESTFIELD(Warrant."Cheque Date");

             Warrant.CALCFIELDS("Imprest Voucher Amount");
            IF Warrant."Imprest Voucher Amount"=0 THEN
                    ERROR('Amount is cannot be zero');
            ImprestVoucherLines.RESET;
            ImprestVoucherLines.SETRANGE(ImprestVoucherLines.No,Warrant."No.");
            IF NOT ImprestVoucherLines.FINDLAST THEN
                    ERROR('Warrant voucher Lines cannot be empty');
            CMSetup.GET();
            // Delete Lines Present on the General Journal Line
            GenJnLine.RESET;
            GenJnLine."Journal Template Name":=CMSetup."Imp Voucher Journal Template";
                  GenJnLine."Journal Batch Name":=CMSetup."Imp Voucher Journal Batch Name";
            GenJnLine.DELETEALL;

            Warrant.CALCFIELDS("Imprest Voucher Amount");
            ImprestVoucherLines.RESET;
            ImprestVoucherLines.SETRANGE(ImprestVoucherLines.No,Warrant."No.");
            GenJnLine.INIT;
            IF CMSetup.GET THEN
                  GenJnLine."Journal Template Name":=CMSetup."Imp Voucher Journal Template";
                  GenJnLine."Journal Batch Name":=CMSetup."Imp Voucher Journal Batch Name";
                  GenJnLine."Shortcut Dimension 1 Code":=Warrant."Shortcut Dimension 1 Code";
                  GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
                  GenJnLine."Shortcut Dimension 2 Code":=Warrant."Shortcut Dimension 2 Code";
                  GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");
                  GenJnLine."Dimension Set ID":=Warrant."Dimension Set ID";
                  GenJnLine.VALIDATE(GenJnLine."Dimension Set ID");
                  GenJnLine."Line No.":=LineNo+GenJnLine."Line No.";
                  GenJnLine."Posting Date":=Warrant."Posting Date";
                  GenJnLine."Document No.":=Warrant."Cheque No";
                  GenJnLine."External Document No.":=Warrant."No.";
                  GenJnLine."Account Type":=GenJnLine."Account Type"::"Bank Account";
                  GenJnLine."Account No.":=Warrant."Paying Bank Account";
                  GenJnLine.Description:=Warrant."Payment Narration"+'-'+FORMAT(Warrant."Cheque No");
                  GenJnLine.Amount:=-Warrant."Imprest Voucher Amount";
                  GenJnLine.VALIDATE(Amount);
                  GenJnLine.INSERT;
                      //PV Lines Entries
            ImprestVoucherLines.RESET;
            ImprestVoucherLines.SETRANGE(ImprestVoucherLines.No,Warrant."No.");
            IF ImprestVoucherLines.FINDSET THEN BEGIN
                REPEAT
                      LineNo:=LineNo+1000;
                      GenJnLine.INIT;
                      IF CMSetup.GET THEN
                           GenJnLine."Journal Template Name":=CMSetup."Imp Voucher Journal Template";
                           GenJnLine."Journal Batch Name":=CMSetup."Imp Voucher Journal Batch Name";
                          GenJnLine."Line No.":=LineNo+GenJnLine."Line No.";
                          GenJnLine."Account Type":=GenJnLine."Account Type"::Employee;
                          GenJnLine."Account No.":=ImprestVoucherLines."Account No.";
                          GenJnLine.VALIDATE(GenJnLine."Account No.");
                      IF Warrant."Posting Date"=0D THEN
                          ERROR('You must specify the Imprest Voucher posting date');
                          GenJnLine."Posting Date":=Warrant."Posting Date";
                          GenJnLine."Document No.":=Warrant."Cheque No";
                          GenJnLine."External Document No.":=Warrant."No.";
                                //Ruth
                          GenJnLine.VALIDATE("Currency Code");
                          GenJnLine.VALIDATE(GenJnLine.Amount);
                          GenJnLine.Description:=FORMAT((Warrant."Payment Narration")+'- '+Warrant."Cheque No",50);
                          GenJnLine.Amount:=ImprestVoucherLines.Amount;
                          GenJnLine."Currency Code":=Warrant."Currency Code";
                          GenJnLine.VALIDATE("Currency Code");
                          GenJnLine.VALIDATE(GenJnLine.Amount);
                          GenJnLine."Shortcut Dimension 1 Code":=ImprestVoucherLines."Global Dimension 1 Code";
                          GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
                          GenJnLine."Shortcut Dimension 2 Code":=ImprestVoucherLines."Global Dimension 2 Code";
                          GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");
                          GenJnLine."Dimension Set ID":=Warrant."Dimension Set ID";
                          GenJnLine.VALIDATE(GenJnLine."Dimension Set ID");
                      IF GenJnLine.Amount<>0 THEN
                          GenJnLine.INSERT;
                               UNTIL ImprestVoucherLines.NEXT=0;
              END;
             CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnLine);

            /*
             Payments.RESET;
             Payments.SETRANGE("Account No.",Warrant."Account No.");
             Payments.SETRANGE("Cheque No",Warrant."Cheque No");
             //do not create a new surrender
             IF Payments.FINDSET THEN BEGIN
                Warrant.Posted:=TRUE;
                Warrant."Posted By":=USERID;
                Warrant."Posted Date":=TODAY;
                Warrant."Time Posted":=TIME;
                Warrant.MODIFY;
                MESSAGE('The voucher has been successfully posted!');
             END ELSE BEGIN
               //create a new surrender
               CreateSurrender(Warrant."Imprest Memo No");
                Warrant.Posted:=TRUE;
                Warrant."Posted By":=USERID;
                Warrant."Posted Date":=TODAY;
                Warrant."Time Posted":=TIME;
                Warrant.MODIFY;
                MESSAGE('The voucher has been successfully posted!');
             END;
             */


             CreateSurrender(Warrant."Imprest Memo No",Warrant."Cheque No");
              MESSAGE('The voucher has been successfully posted!');
        END
    end;

    procedure CreateSurrender(Memo: Code[30]; DocumentNo: Code[30])
    var
        Memoheaders: Record "Imprest Memo";
        OtherCost: Record "Other Costs";
        SafariMembers: Record "Project Members";
        CashMgt: Record "Cash Management Setup";
        Imprestheaders: Record Payments;
        NoSeriesMgt: Codeunit "No. Series";
        Imprestlines: Record "Imprest Lines";
        glName: Record "G/L Account";
        ProjectTeam: Record "Project Members";
        LineNo: Integer;
        UserSetup: Record "User Setup";
        Email: Text;
        Body: Text;
        SMTP: Codeunit "Email Message";
        smtpEmail: Codeunit Email;
        Email2: Text[250];
        CompInfo: Record "Company Information";
        EmailHOD: Text;
        ImprestOther: Decimal;
    begin
        Memoheaders.RESET;
        Memoheaders.SETRANGE(Memoheaders."No.",Memo);
        IF Memoheaders.FIND('-') THEN
          BEGIN
            SafariMembers.RESET;
            SafariMembers.SETRANGE("Imprest Memo No.",Memoheaders."No.");
            SafariMembers.SETRANGE(SafariMembers.Type,SafariMembers.Type::Person);
            IF SafariMembers.FIND('-') THEN
              BEGIN
                REPEAT
                  //get the no. series
                  CashMgt.RESET;
                  IF CashMgt.FIND('-') THEN
                  BEGIN
                      NoSeries := CashMgt."Imprest Surrender Nos";
                    Email2:=CashMgt."Imprest Email";
                  END;

                  LineNo:=10000;
                  Imprestheaders.INIT;
                  Imprestheaders."No.":=NoSeriesMgt.GetNextNo(NoSeries, Imprestheaders.Date);
                  Imprestheaders.Date:=TODAY;
                  Imprestheaders."Account Type" := Imprestheaders."Account Type"::Employee;
                  Imprestheaders."Account No." := SafariMembers."No.";
                  Imprestheaders.VALIDATE(Imprestheaders."Account No.");
                  Imprestheaders."Reference No.":=DocumentNo;
                  Imprestheaders."Account Name" := SafariMembers.Name;
                  Imprestheaders."Payment Type":= Imprestheaders."Payment Type"::Surrender;
                  Imprestheaders.Payee := SafariMembers.Name;
                  Imprestheaders."Shortcut Dimension 1 Code":=Memoheaders."Shortcut Dimension 1 Code";
                  Imprestheaders."Shortcut Dimension 2 Code":=Memoheaders."Shortcut Dimension 2 Code";
                  Imprestheaders."Shortcut Dimension 3 Code":=Memoheaders."Shortcut Dimension 3 Code";
                  Imprestheaders."Shortcut Dimension 4 Code":=Memoheaders."Shortcut Dimension 4 Code";
                  Imprestheaders."Shortcut Dimension 5 Code":=Memoheaders."Shortcut Dimension 5 Code";

                  Imprestheaders."Imprest Bank Name":=SafariMembers."Bank Name";
                  Imprestheaders."Bank Code":=SafariMembers."Bank Branch";
                  Imprestheaders."Imprest Bank Branch Name":=SafariMembers."Bank Branch Name";
                  Imprestheaders."Imprest Bank Account Number":=SafariMembers."Bank Account Number";
                  Imprestheaders.Job:=Memoheaders.Job;
                  Imprestheaders.VALIDATE(Job);
                  Imprestheaders."Job Task No":=Memoheaders."Job  Task";
                  //Imprestheaders.VALIDATE("Job Task No");
                  //add the userid of the safari members
                  UserSetup.RESET;
                  UserSetup.SETRANGE("Resource No",Imprestheaders."Account No.");
                  IF UserSetup.FIND('-') THEN
                  BEGIN
                   // Usersetup.CALCFIELDS("E-Mail");

                    Imprestheaders."Created By":=UserSetup."User ID";
                    Email:=UserSetup."E-Mail";
                    EmailHOD:=UserSetup.Approvermail;

                  END;

                  Imprestheaders."Travel Date" := Memoheaders."Start Date";
                  Imprestheaders."Payment Narration":=Memoheaders.Subject;
                  Imprestheaders.VALIDATE(Imprestheaders."Travel Date");
                  Imprestheaders."Document Type" := Imprestheaders."Document Type"::Surrender;
                  Imprestheaders."Imprest Memo No" := Memoheaders."No.";
                  Imprestheaders."On behalf of":=SafariMembers.Name;
                  Imprestheaders.Status:=Imprestheaders.Status::Open;
        //          Imprestheaders."Shortcut Dimension 1 Code":=Memoheaders."Global Dimension 1 Code";
        //          Imprestheaders.VALIDATE(Imprestheaders."Shortcut Dimension 1 Code");
        //          Imprestheaders."Shortcut Dimension 2 Code":=Memoheaders."Global Dimension 2 Code";
        //          Imprestheaders.VALIDATE(Imprestheaders."Shortcut Dimension 2 Code");
        //          Imprestheaders."Shortcut Dimension 3 Code":=Memoheaders."Shortcut Dimension 3 Code";
        //          Imprestheaders.VALIDATE(Imprestheaders."Shortcut Dimension 3 Code");
        //          Imprestheaders."Shortcut Dimension 4 Code":=Memoheaders."Shortcut Dimension 4 Code";
        //          Imprestheaders.VALIDATE(Imprestheaders."Shortcut Dimension 4 Code");

                  Imprestheaders.VALIDATE(Imprestheaders."Dimension Set ID",Memoheaders."Dimension Set ID");
                  Imprestheaders.INSERT;

              //Start of Imprest lines
                  Imprestlines.INIT;
                  Imprestlines."Line No":=LineNo+Imprestlines."Line No";
                  Imprestlines.No := Imprestheaders."No.";
                  Imprestlines."Account Type":=Imprestlines."Account Type"::"G/L Account";
                  SafariMembers.CALCFIELDS("G/L Account");
                  Imprestlines."Account No.":= SafariMembers."G/L Account";
                  Imprestlines.VALIDATE(Imprestlines."Account No.");
                  glName.GET(Imprestlines."Account No.");
                  Imprestlines."Account Name":=glName.Name;
                  Imprestlines.Purpose := Memoheaders.Subject;
                  Imprestlines.Amount:=SafariMembers."Entitlement";
                  Imprestlines.INSERT;
                  LineNo := LineNo+10;
                  IF SafariMembers."Transport Costs"<> 0 THEN
                    BEGIN
                      Imprestlines.INIT;
                      Imprestlines."Line No":=LineNo+Imprestlines."Line No";
                      Imprestlines.No := Imprestheaders."No.";
                      Imprestlines."Account Type":=Imprestlines."Account Type"::"G/L Account";
                      SafariMembers.CALCFIELDS("G/L Account");
                      Imprestlines."Account No.":= SafariMembers."G/L Account";
                      Imprestlines.VALIDATE(Imprestlines."Account No.");
                      glName.GET(Imprestlines."Account No.");
                      Imprestlines."Account Name":=glName.Name;
                      Imprestlines.Purpose := 'Transport Allowance';
                      Imprestlines.Amount:=SafariMembers."Transport Costs";
                      Imprestlines.INSERT;
                      LineNo := LineNo+10;
                      END;
                  //IF SafariMembers."Project Lead" = TRUE THEN
                 // BEGIN
                    ProjectTeam.RESET;
                    ProjectTeam.SETRANGE(ProjectTeam."Imprest Memo No.",Memo);
                    ProjectTeam.SETRANGE(ProjectTeam.Type,ProjectTeam.Type::Machine);
                    ProjectTeam.SETFILTER("Direct Unit Cost",'>%1',0);
                    IF ProjectTeam.FIND('-') THEN
                    //IF ProjectTeam.Type = ProjectTeam.Type::Machine THEN
                    BEGIN
                      REPEAT
                        Imprestlines.INIT;
                        Imprestlines."Line No":=LineNo+Imprestlines."Line No";
                        Imprestlines.No := Imprestheaders."No.";
                        Imprestlines."Account Type":=Imprestlines."Account Type"::"G/L Account";
                        SafariMembers.CALCFIELDS("G/L Account");
                        Imprestlines."Account No.":= ProjectTeam."G/L Account";
                        Imprestlines.VALIDATE(Imprestlines."Account No.");
                        glName.GET(Imprestlines."Account No.");
                        Imprestlines."Account Name":=glName.Name;
                        Imprestlines.Purpose := ProjectTeam."Work Type";
                        Imprestlines.Amount:=ProjectTeam."Expected Maintenance Cost";
                        Imprestlines.INSERT;
                        LineNo := LineNo+10;

                    UNTIL ProjectTeam.NEXT=0;
                    END;
                  OtherCost.RESET;
                  OtherCost.SETRANGE(OtherCost."Imprest Memo No.",Memo);
                  OtherCost.SETRANGE("Employee No.",SafariMembers."No.");
                  OtherCost.SETFILTER("Line Amount",'>%1',0);
                  IF OtherCost.FIND('-') THEN
                  BEGIN
                    REPEAT
                      Imprestlines.INIT;
                      Imprestlines."Line No":=LineNo+Imprestlines."Line No";
                      Imprestlines.No := Imprestheaders."No.";

                      Imprestlines."Account Type":=Imprestlines."Account Type"::"G/L Account";
                      OtherCost.CALCFIELDS("No.");
                      Imprestlines."Account No.":= OtherCost."No.";
                      Imprestlines.VALIDATE(Imprestlines."Account No.");
                      glName.GET(Imprestlines."Account No.");
                      Imprestlines."Account Name":=glName.Name;
                      Imprestlines.Purpose := OtherCost."Required For";
                      Imprestlines.Amount:=OtherCost."Line Amount";
                      Imprestlines.INSERT;
                      LineNo := LineNo+10;

                    UNTIL OtherCost.NEXT=0;
                  END;
                  //END;
                  MESSAGE('%1 %2',Email,Email2);

                  //send email to participants
                  CashMgt.GET;
                  IF CashMgt."Send Email Notification" = TRUE THEN
                  BEGIN
                    Body:='Your surrender application no. has been generated '+ Imprestheaders."No." + ' has been created from memo no. '+Memo;

                    SMTP.Create(Email, 'Surrender '+'No: '+Imprestheaders."No.", 'Dear '+Imprestheaders.Payee+',<BR><BR>'+
                    'Your imprest surrender no. <b>'+ Imprestheaders."No." + '</b> has been generated from memo no. <b>'+Memo+
                    '</b> Kindly on return from your trip to:'+Imprestheaders."Destination Name"+'account for it using this document no'+Imprestheaders."No."+'fill in the actual spent and send it for approval.<BR><BR>', TRUE);
                    //SMTP.AddCC(EmailHOD);
                    SMTP.AppendToBody('<BR><BR>Kind Regards,'+'<BR><BR>Finance Department.<BR>'+'<BR>');
                    if not smtpEmail.Send(SMTP, Enum::"Email Scenario"::Default) then
                        Error(GetLastErrorText());
                  END;
                UNTIL SafariMembers.NEXT = 0;
          END;
          Memoheaders."Imprest Created":=TRUE;
          Memoheaders."Date converted" := TODAY;
          Memoheaders."Time converted" := TIME;
          Memoheaders."Converted By" := USERID;
          Memoheaders.Posted:=TRUE;
          Memoheaders.MODIFY;
        END;
          MESSAGE('surrender Created successfuly!');
    end;

    procedure ReCreateSurrender(Memo: Code[30]; DocumentNo: Code[30])
    var
        Memoheaders: Record "Imprest Memo";
        OtherCost: Record "Other Costs";
        SafariMembers: Record "Project Members";
        CashMgt: Record "Cash Management Setup";
        Imprestheaders: Record Payments;
        NoSeriesMgt: Codeunit "No. Series";
        Imprestlines: Record "Imprest Lines";
        glName: Record "G/L Account";
        ProjectTeam: Record "Project Members";
        LineNo: Integer;
        UserSetup: Record "User Setup";
        Email: Text;
        Body: Text;
        SMTP: Codeunit "Email Message";
        smtpEmail: Codeunit Email;
        Email2: Text[250];
        CompInfo: Record "Company Information";
        EmailHOD: Text;
        ImprestOther: Decimal;
    begin
        Memoheaders.RESET;
        Memoheaders.SETRANGE(Memoheaders."No.",Memo);
        IF Memoheaders.FIND('-') THEN BEGIN
              SafariMembers.RESET;
              SafariMembers.SETRANGE("Imprest Memo No.",Memoheaders."No.");
              SafariMembers.SETRANGE(SafariMembers.Type,SafariMembers.Type::Person);
              IF SafariMembers.FIND('-') THEN
              //BEGIN
              //IF SafariMembers.Type = SafariMembers.Type::Person THEN
              BEGIN
                REPEAT
                  //get the no. series
                  CashMgt.RESET;
                  IF CashMgt.FIND('-') THEN
                  BEGIN
                      NoSeries := CashMgt."Imprest Surrender Nos";
                    Email2:=CashMgt."Imprest Email";
                  END;

                  LineNo:=10000;
                  Imprestheaders.INIT;
                  Imprestheaders."No.":=NoSeriesMgt.GetNextNo(NoSeries, Imprestheaders.Date);
                  Imprestheaders.Date:=TODAY;
                  Imprestheaders."Account Type" := Imprestheaders."Account Type"::Employee;
                  Imprestheaders."Account No." := SafariMembers."No.";
                  Imprestheaders.VALIDATE(Imprestheaders."Account No.");
                  Imprestheaders."Reference No.":=DocumentNo;
                  Imprestheaders."Account Name" := SafariMembers.Name;
                  Imprestheaders."Payment Type":= Imprestheaders."Payment Type"::Surrender;
                  Imprestheaders.Payee := SafariMembers.Name;
                  Imprestheaders."Imprest Bank Name":=SafariMembers."Bank Name";
                  Imprestheaders."Bank Code":=SafariMembers."Bank Branch";
                  Imprestheaders."Imprest Bank Branch Name":=SafariMembers."Bank Branch Name";
                  Imprestheaders."Imprest Bank Account Number":=SafariMembers."Bank Account Number";
                  Imprestheaders.Job:=Memoheaders.Job;
                  Imprestheaders.VALIDATE(Job);
                  Imprestheaders."Job Task No":=Memoheaders."Job  Task";
                  //Imprestheaders.VALIDATE("Job Task No");
                  //add the userid of the safari members
                  UserSetup.RESET;
                  UserSetup.SETRANGE("Resource No",Imprestheaders."Account No.");
                  IF UserSetup.FIND('-') THEN
                  BEGIN
                   // Usersetup.CALCFIELDS("E-Mail");

                    Imprestheaders."Created By":=UserSetup."User ID";
                    Email:=UserSetup."E-Mail";
                    EmailHOD:=UserSetup.Approvermail;

                  END;

                  Imprestheaders."Travel Date" := Memoheaders."Start Date";
                  Imprestheaders."Payment Narration":=Memoheaders.Subject;
                  Imprestheaders.VALIDATE(Imprestheaders."Travel Date");
                  Imprestheaders."Document Type" := Imprestheaders."Document Type"::Surrender;
                  Imprestheaders."Imprest Memo No" := Memoheaders."No.";
                  Imprestheaders."On behalf of":=SafariMembers.Name;
                  Imprestheaders.Status:=Imprestheaders.Status::Open;
        //          Imprestheaders."Shortcut Dimension 1 Code":=Memoheaders."Global Dimension 1 Code";
        //          Imprestheaders.VALIDATE(Imprestheaders."Shortcut Dimension 1 Code");
        //          Imprestheaders."Shortcut Dimension 2 Code":=Memoheaders."Global Dimension 2 Code";
        //          Imprestheaders.VALIDATE(Imprestheaders."Shortcut Dimension 2 Code");
        //          Imprestheaders."Shortcut Dimension 3 Code":=Memoheaders."Shortcut Dimension 3 Code";
        //          Imprestheaders.VALIDATE(Imprestheaders."Shortcut Dimension 3 Code");
        //          Imprestheaders."Shortcut Dimension 4 Code":=Memoheaders."Shortcut Dimension 4 Code";
        //          Imprestheaders.VALIDATE(Imprestheaders."Shortcut Dimension 4 Code");
                  Imprestheaders.INSERT;

              //Start of Imprest lines
                  Imprestlines.INIT;
                  Imprestlines."Line No":=LineNo+Imprestlines."Line No";
                  Imprestlines.No := Imprestheaders."No.";
                  Imprestlines."Account Type":=Imprestlines."Account Type"::"G/L Account";
                  SafariMembers.CALCFIELDS("G/L Account");
                  Imprestlines."Account No.":= SafariMembers."G/L Account";
                  Imprestlines.VALIDATE(Imprestlines."Account No.");
                  glName.GET(Imprestlines."Account No.");
                  Imprestlines."Account Name":=glName.Name;
                  Imprestlines.Purpose := Memoheaders.Subject;
                  Imprestlines.Amount:=SafariMembers."Entitlement";
                  Imprestlines.INSERT;
                  LineNo := LineNo+10;
                  IF SafariMembers."Transport Costs"<> 0 THEN
                    BEGIN
                      Imprestlines.INIT;
                      Imprestlines."Line No":=LineNo+Imprestlines."Line No";
                      Imprestlines.No := Imprestheaders."No.";
                      Imprestlines."Account Type":=Imprestlines."Account Type"::"G/L Account";
                      SafariMembers.CALCFIELDS("G/L Account");
                      Imprestlines."Account No.":= SafariMembers."G/L Account";
                      Imprestlines.VALIDATE(Imprestlines."Account No.");
                      glName.GET(Imprestlines."Account No.");
                      Imprestlines."Account Name":=glName.Name;
                      Imprestlines.Purpose := 'Transport Allowance';
                      Imprestlines.Amount:=SafariMembers."Transport Costs";
                      Imprestlines.INSERT;
                      LineNo := LineNo+10;
                      END;

                  IF SafariMembers."Project Lead" = TRUE THEN
                  BEGIN
                    ProjectTeam.RESET;
                    ProjectTeam.SETRANGE(ProjectTeam."Imprest Memo No.",Memo);
                    ProjectTeam.SETRANGE(ProjectTeam.Type,ProjectTeam.Type::Machine);
                    ProjectTeam.SETFILTER("Direct Unit Cost",'>%1',0);
                    IF ProjectTeam.FIND('-') THEN
                    //IF ProjectTeam.Type = ProjectTeam.Type::Machine THEN
                    BEGIN
                      REPEAT
                        Imprestlines.INIT;
                        Imprestlines."Line No":=LineNo+Imprestlines."Line No";
                        Imprestlines.No := Imprestheaders."No.";
                        Imprestlines."Account Type":=Imprestlines."Account Type"::"G/L Account";
                        SafariMembers.CALCFIELDS("G/L Account");
                        Imprestlines."Account No.":= ProjectTeam."G/L Account";
                        Imprestlines.VALIDATE(Imprestlines."Account No.");
                        glName.GET(Imprestlines."Account No.");
                        Imprestlines."Account Name":=glName.Name;
                        Imprestlines.Purpose := ProjectTeam."Work Type";
                        Imprestlines.Amount:=ProjectTeam."Expected Maintenance Cost";
                        Imprestlines.INSERT;
                        LineNo := LineNo+10;

                    UNTIL ProjectTeam.NEXT=0;
                    END;
                  OtherCost.RESET;
                  OtherCost.SETRANGE(OtherCost."Imprest Memo No.",Memo);
                  OtherCost.SETFILTER("Line Amount",'>%1',0);
                  IF OtherCost.FIND('-') THEN
                  BEGIN
                    REPEAT
                      Imprestlines.INIT;
                      Imprestlines."Line No":=LineNo+Imprestlines."Line No";
                      Imprestlines.No := Imprestheaders."No.";

                      Imprestlines."Account Type":=Imprestlines."Account Type"::"G/L Account";
                      OtherCost.CALCFIELDS("No.");
                      Imprestlines."Account No.":= OtherCost."No.";
                      Imprestlines.VALIDATE(Imprestlines."Account No.");
                      glName.GET(Imprestlines."Account No.");
                      Imprestlines."Account Name":=glName.Name;
                      Imprestlines.Purpose := OtherCost."Required For";
                      Imprestlines.Amount:=OtherCost."Line Amount";
                      Imprestlines.INSERT;
                      LineNo := LineNo+10;

                    UNTIL OtherCost.NEXT=0;
                  END;
                  END;

                  //send email to participants
                  CashMgt.GET;
                  IF CashMgt."Send Email Notification" = TRUE THEN
                  BEGIN
                    Body:='Your surrender application no. has been generated '+ Imprestheaders."No." + ' has been created from memo no. '+Memo;

                    SMTP.Create(Email, 'Surrender '+'No: '+Imprestheaders."No.", 'Dear '+Imprestheaders.Payee+',<BR><BR>'+
                    'Your imprest surrender no. <b>'+ Imprestheaders."No." + '</b> has been generated from memo no. <b>'+Memo+
                    '</b> Kindly on return from your trip to:'+Imprestheaders."Destination Name"+'account for it using this document no'+Imprestheaders."No."+'fill in the actual spent and send it for approval.<BR><BR>', TRUE);
                    //SMTP.AddCC(EmailHOD);

                    SMTP.AppendToBody('<BR><BR>Kind Regards,'+'<BR><BR>Finance Department.<BR>'+'<BR>');
                    if not smtpEmail.Send(SMTP, Enum::"Email Scenario"::Default) then
                        Error(GetLastErrorText());

                  END;

                UNTIL SafariMembers.NEXT = 0;

              END;

              Memoheaders."Imprest Created":=TRUE;
              Memoheaders."Date converted" := TODAY;
              Memoheaders."Time converted" := TIME;
              Memoheaders."Converted By" := USERID;
              Memoheaders.Posted:=TRUE;
              Memoheaders.MODIFY;

              END;

    end;

    procedure ReverseWarrantVoucher(Warrant: Record Payments)
    var
        ImprestVoucherLines: Record "Imprest Voucher Lines";
        GenJnLine: Record "Gen. Journal Line";
        LineNo: Integer;
        GLAccount: Record "G/L Account";
        Employee: Record Employee;
        GLEntry: Record "G/L Entry";
        CMSetup: Record "Cash Management Setup";
        ImprestMemo: Record "Imprest Memo";
    begin
        IF DIALOG.CONFIRM('Are you sure you want to reverse the Warrant Voucher No. '+Warrant."No."+' ?',TRUE) THEN BEGIN
            IF Warrant.Posted<>TRUE THEN
                    ERROR('The Warrant Voucher %1,has not been posted!',Warrant."No.");
            ImprestVoucherLines.RESET;
            ImprestVoucherLines.SETRANGE(ImprestVoucherLines.No,Warrant."No.");
                CMSetup.GET();
            // Delete Lines Present on the General Journal Line
            GenJnLine.RESET;
            GenJnLine."Journal Template Name":=CMSetup."Imp Voucher Journal Template";
                  GenJnLine."Journal Batch Name":=CMSetup."Imp Voucher Journal Batch Name";
            GenJnLine.DELETEALL;

            Warrant.CALCFIELDS("Imprest Voucher Amount");
            ImprestVoucherLines.RESET;
            ImprestVoucherLines.SETRANGE(ImprestVoucherLines.No,Warrant."No.");
            GenJnLine.INIT;
            IF CMSetup.GET THEN
                  GenJnLine."Journal Template Name":=CMSetup."Imp Voucher Journal Template";
                  GenJnLine."Journal Batch Name":=CMSetup."Imp Voucher Journal Batch Name";
                  GenJnLine."Shortcut Dimension 1 Code":=Warrant."Shortcut Dimension 1 Code";
                  GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
                  GenJnLine."Shortcut Dimension 2 Code":=Warrant."Shortcut Dimension 2 Code";
                  GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");
                  GenJnLine."Dimension Set ID":=Warrant."Dimension Set ID";
                  GenJnLine.VALIDATE(GenJnLine."Dimension Set ID");
                  GenJnLine."Line No.":=LineNo+GenJnLine."Line No.";
                  GenJnLine."Posting Date":=Warrant."Posting Date";
                  GenJnLine."Document No.":=Warrant."Cheque No";
                  GenJnLine."External Document No.":=Warrant."No.";
                  GenJnLine."Account Type":=GenJnLine."Account Type"::"Bank Account";
                  GenJnLine."Account No.":=Warrant."Paying Bank Account";
                  GenJnLine.Description:=FORMAT('Reversal-'+FORMAT(Warrant."Cheque No"),50);
                  GenJnLine.Amount:=Warrant."Imprest Voucher Amount";
                  GenJnLine."Reversing Entry":=TRUE;
                  GenJnLine.VALIDATE(Amount);
                  GenJnLine.INSERT;
                      //PV Lines Entries
            ImprestVoucherLines.RESET;
            ImprestVoucherLines.SETRANGE(ImprestVoucherLines.No,Warrant."No.");
            IF ImprestVoucherLines.FINDSET THEN BEGIN
                REPEAT
                      LineNo:=LineNo+1000;
                      GenJnLine.INIT;
                      IF CMSetup.GET THEN
                           GenJnLine."Journal Template Name":=CMSetup."Imp Voucher Journal Template";
                           GenJnLine."Journal Batch Name":=CMSetup."Imp Voucher Journal Batch Name";
                          GenJnLine."Line No.":=LineNo+GenJnLine."Line No.";
                          GenJnLine."Account Type":=GenJnLine."Account Type"::Employee;
                          GenJnLine."Account No.":=ImprestVoucherLines."Account No.";
                          GenJnLine.VALIDATE(GenJnLine."Account No.");
                      IF Warrant."Posting Date"=0D THEN
                          ERROR('You must specify the Imprest Voucher posting date');
                          GenJnLine."Posting Date":=Warrant."Posting Date";
                          GenJnLine."Document No.":=Warrant."Cheque No";
                          GenJnLine."External Document No.":=Warrant."No.";
                                //Ruth
                          GenJnLine.VALIDATE("Currency Code");
                          GenJnLine.VALIDATE(GenJnLine.Amount);
                          GenJnLine.Description:=FORMAT('Reversal- '+Warrant."Cheque No",50);
                          GenJnLine.Amount:=-ImprestVoucherLines.Amount;
                          GenJnLine."Reversing Entry":=TRUE;
                          GenJnLine."Currency Code":=Warrant."Currency Code";
                          GenJnLine.VALIDATE("Currency Code");
                          GenJnLine.VALIDATE(GenJnLine.Amount);
                          GenJnLine."Shortcut Dimension 1 Code":=ImprestVoucherLines."Global Dimension 1 Code";
                          GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
                          GenJnLine."Shortcut Dimension 2 Code":=ImprestVoucherLines."Global Dimension 2 Code";
                          GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");
                          GenJnLine."Dimension Set ID":=Warrant."Dimension Set ID";
                          GenJnLine.VALIDATE(GenJnLine."Dimension Set ID");
                      IF GenJnLine.Amount<>0 THEN
                          GenJnLine.INSERT;
                               UNTIL ImprestVoucherLines.NEXT=0;
              END;
               CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnLine);
               ImprestMemo.RESET;
               ImprestMemo.SETRANGE("No.",Warrant."Imprest Memo No");
               IF ImprestMemo.FINDSET THEN BEGIN
                 ImprestMemo.Posted:=FALSE;
                 ImprestMemo.MODIFY;
                 MESSAGE('Dear %1,Navigate to approved Imprest Memos and create a new voucher from'+Warrant."Imprest Memo No",USERID);
              END;

               Warrant.Reversed:=TRUE;
               Warrant."Reversed By":=USERID;
               Warrant."Reversal Date":=TODAY;
               Warrant.MODIFY;
               MESSAGE('The voucher has been successfully reversed!');

        END
    end;

    procedure PostStandingImprestSurrenders(var Imprest: Record Payments)
    var
        ImprestLines: Record "PV Lines";
        GenJnLine: Record "Gen. Journal Line";
        LineNo: Integer;
        GLEntry: Record "G/L Entry";
        ImprestHeader: Record Payments;
    begin

        IF CONFIRM(Text002,FALSE,Imprest."No.")=TRUE THEN BEGIN
         IF Imprest.Status<>Imprest.Status::Released THEN
           ERROR(Text003,Imprest."No.");


           // Imprest.TESTFIELD("Account No.");
            Imprest.TESTFIELD("Paying Bank Account");
            Imprest.TESTFIELD(Date);
            Imprest.TESTFIELD(Payee);
            Imprest.TESTFIELD("Shortcut Dimension 1 Code");
            Imprest.TESTFIELD("Shortcut Dimension 2 Code");
           // Imprest.TESTFIELD("Shortcut Dimension 3 Code");
            Imprest.TESTFIELD("Posting Date");

         Imprest.CALCFIELDS("Imprest Amount","Actual Amount Spent","Total Amount");
         IF Imprest."Total Amount"=0 THEN
          ERROR(Text005);



        IF Imprest.Posted THEN
         ERROR(Text006,Imprest."No.");


          CMSetup.GET();
          CMSetup.TESTFIELD("Imprest Due Date");
           CMSetup.TESTFIELD(CMSetup."IMPREST SUR Journal Batch Name");
           CMSetup.TESTFIELD(CMSetup."Imprest Surrender Template");

          GenJnLine.RESET;
          GenJnLine.SETRANGE(GenJnLine."Journal Template Name",CMSetup."Imprest Surrender Template");
          GenJnLine.SETRANGE(GenJnLine."Journal Batch Name",CMSetup."IMPREST SUR Journal Batch Name");
          GenJnLine.DELETEALL;



           LineNo:=1000;
          GenJnLine.INIT;
          GenJnLine."Journal Template Name":=CMSetup."Imprest Surrender Template";
          GenJnLine."Journal Batch Name":=CMSetup."IMPREST SUR Journal Batch Name";
          GenJnLine."Line No.":=LineNo;
          GenJnLine."Account Type":=GenJnLine."Account Type"::"Bank Account";
          GenJnLine."Account No.":=Imprest."Paying Bank Account";
          GenJnLine."Posting Date":=Imprest."Posting Date";
          GenJnLine."Document No.":=Imprest."No.";
          GenJnLine."External Document No.":=Imprest."Imprest Memo No";
          GenJnLine.Description:=Imprest."Payment Narration";
          GenJnLine.Amount:=-Imprest."Total Amount";
          GenJnLine.VALIDATE(Amount);

          GenJnLine."Shortcut Dimension 1 Code":=Imprest."Shortcut Dimension 1 Code";
          GenJnLine.VALIDATE("Shortcut Dimension 1 Code");
          GenJnLine."Shortcut Dimension 2 Code":=Imprest."Shortcut Dimension 2 Code";
          GenJnLine.VALIDATE("Shortcut Dimension 2 Code");

         GenJnLine."Applies-to Doc. No.":=Imprest."Standing Imprest No.";
          GenJnLine.VALIDATE(GenJnLine."Applies-to Doc. No.");

        GenJnLine."Dimension Set ID":=Imprest."Dimension Set ID";
        GenJnLine.VALIDATE(GenJnLine."Dimension Set ID");


          IF GenJnLine.Amount<>0 THEN
            GenJnLine.INSERT;


        //IMP surrender Lines Entries
        ImprestLines.RESET;
        ImprestLines.SETRANGE(ImprestLines.No,Imprest."No.");
        IF ImprestLines.FINDFIRST THEN BEGIN
        REPEAT

        //ImprestLines.TESTFIELD(ImprestLines."Job Task No.");
        ImprestLines.VALIDATE(ImprestLines.Amount);
        LineNo:=LineNo+10000;
        GenJnLine.INIT;
        //IF CMSetup.GET THEN
          GenJnLine."Journal Template Name":=CMSetup."Imprest Surrender Template";
          GenJnLine."Journal Batch Name":=CMSetup."IMPREST SUR Journal Batch Name";
        //GenJnLine."Journal Template Name":=CMSetup."PCASH Journal Template";
        //GenJnLine."Journal Batch Name":=CMSetup."PCASH Journal Batch Name";
        GenJnLine."Line No.":=LineNo;
        GenJnLine."Account Type":=ImprestLines."Account Type";
        GenJnLine."Account No.":=ImprestLines."Account No";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
         IF Imprest."Posting Date"=0D THEN
          ERROR('You must specify the posting date');
        GenJnLine."Posting Date":=Imprest."Posting Date";
        GenJnLine."Document No.":=Imprest."No.";
        GenJnLine."External Document No.":=Imprest."Imprest Issue Doc. No";
        //GenJnLine.Description:=ImprestLines.Description;
        GenJnLine.Description:=ImprestLines."Account Name";
        //GenJnLine.Description:=Imprest."Payment Narration";
        GenJnLine."Gen. Posting Type" := GenJnLine."Gen. Posting Type"::Purchase;

        GenJnLine.Amount:=ImprestLines.Amount;
        //IF PCASH."Pay Mode"='CHEQUE' THEN
        //GenJnLine."Pay Mode":=PCASH."Pay Mode";
        GenJnLine."Currency Code":=Imprest."Currency Code";
        GenJnLine.VALIDATE("Currency Code");
        GenJnLine.VALIDATE(GenJnLine.Amount);


        //add jobs
        /*GenJnLine."Job No.":=Imprest.Project;
        GenJnLine."Job Task No.":=ImprestLines."Job Task No.";
        GenJnLine."Job Quantity":=1;
        GenJnLine.VALIDATE(GenJnLine."Job No.");
        GenJnLine.VALIDATE(GenJnLine."Job Task No.");
        GenJnLine.VALIDATE(GenJnLine."Job Quantity");*/ //Commented by Morris
        //end jobs

        //add jobs Morris
        GenJnLine."Job No.":=Imprest.Job;
        GenJnLine."Job Task No.":=Imprest."Job Task No";
        GenJnLine."Job Quantity":=1;
        GenJnLine.VALIDATE(GenJnLine."Job No.");
        GenJnLine.VALIDATE(GenJnLine."Job Task No.");
        GenJnLine.VALIDATE(GenJnLine."Job Quantity"); //Added by Morris
        //end jobs
        GenJnLine."Shortcut Dimension 1 Code":=Imprest."Shortcut Dimension 1 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
        GenJnLine."Shortcut Dimension 2 Code":=Imprest."Shortcut Dimension 2 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");

        GenJnLine."Dimension Set ID":=Imprest."Dimension Set ID";
        GenJnLine.VALIDATE(GenJnLine."Dimension Set ID");

        IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;

        UNTIL ImprestLines.NEXT=0;
        END;

           CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnLine);
           /*GLEntry.RESET;
           GLEntry.SETRANGE(GLEntry."Document No.",Imprest."No.");
           GLEntry.SETRANGE(GLEntry.Reversed,FALSE);
           GLEntry.SETRANGE("Posting Date",Imprest."Posting Date");
           IF GLEntry.FINDFIRST THEN BEGIN*/
           Imprest.Posted:=TRUE;
           Imprest.Surrendered:=TRUE;
           //MESSAGE('%1', Imprest."No.");
           Imprest."Posted By":=USERID;
           Imprest."Posted Date":=TODAY;
           Imprest."Time Posted":=TIME;
          /// Imprest.Status:=Imprest.Status::Open;
           //Imprest."Payment Type":=Imprest."Payment Type"::"Imprest Surrender";
           //Update the Imprest Deadline
           //Imprest."Imprest Deadline":=CALCDATE(CMSetup."Imprest Due Date",TODAY);
           Imprest.MODIFY;
           //Update Selected Standing Imprest as surrendered...Fred
           IF Imprest.GET(Imprest."Standing Imprest No.") THEN
           BEGIN
           Imprest.Surrendered:=TRUE;
           MESSAGE('%1', Imprest."Standing Imprest No.");
           Imprest.MODIFY;
           END;
           END;
    end;

    procedure FundRounding(var Amount: Decimal) FundRounding: Decimal
    var
        Cashsetup: Record "Cash Management Setup";
    begin

          Cashsetup.GET();
          IF Cashsetup."Rounding Precision"=0 THEN
             ERROR('You must specify the rounding precision under HR setup');

        IF Cashsetup."Rounding Type"=Cashsetup."Rounding Type"::Nearest THEN
          FundRounding:=ROUND(Amount,Cashsetup."Rounding Precision",'=');

        IF Cashsetup."Rounding Type"=Cashsetup."Rounding Type"::Up THEN
          FundRounding:=ROUND(Amount,Cashsetup."Rounding Precision",'>');

        IF Cashsetup."Rounding Type"=Cashsetup."Rounding Type"::Down THEN
          FundRounding:=ROUND(Amount,Cashsetup."Rounding Precision",'<');
    end;

    procedure PostBatchReceipt(ReceiptRec: Record "Receipts Header1")
    var
        RcptLines: Record "Receipt Lines1";
        GenJnLine: Record "Gen. Journal Line";
        LineNo: Integer;
        VATSetup: Record "VAT Posting Setup";
        GLAccount: Record "G/L Account";
        Customer: Record Customer;
        Vendor: Record Vendor;
        GLEntry: Record "G/L Entry";
        CMSetup: Record "Cash Management Setup";
        ReceiptsHeader3: Record "Receipts Header1";
        GenJournalLine2: Record "Gen. Journal Line";
    begin
        ReceiptRec.TESTFIELD(Date);
        ReceiptRec.TESTFIELD("Bank Code");
        ReceiptRec.TESTFIELD("Received From");
        ReceiptRec.TESTFIELD("Pay Mode");

        IF ReceiptRec."Pay Mode"='CHEQUE' THEN
        BEGIN
         ReceiptRec.TESTFIELD("Cheque No");
         ReceiptRec.TESTFIELD("Cheque Date");
        END;

        ReceiptRec.CALCFIELDS(Amount);
        //Check Lines
          IF ReceiptRec.Amount=0 THEN
          ERROR('Amount cannot be zero');
          RcptLines.RESET;
          RcptLines.SETRANGE("Receipt No.",ReceiptRec."No.");
          IF NOT RcptLines.FINDLAST THEN
          ERROR('Receipt Lines cannot be empty');

          CMSetup.GET();
          // Delete Lines Present on the General Journal Line
          GenJnLine.RESET;
          GenJnLine.SETRANGE(GenJnLine."Journal Template Name",CMSetup."Receipt Template");
          GenJnLine.SETRANGE(GenJnLine."Journal Batch Name",CMSetup."Receipt Batch Name");
          GenJnLine.DELETEALL;


          Batch.INIT;
          IF CMSetup.GET() THEN
          Batch."Journal Template Name":=CMSetup."Receipt Template";
          Batch.Name:=CMSetup."Receipt Batch Name";
          IF NOT Batch.GET(Batch."Journal Template Name",Batch.Name) THEN
          Batch.INSERT;

        //Bank Entries
        LineNo:=LineNo+10000;

        RcptLines.RESET;
        RcptLines.SETRANGE("Receipt No.",ReceiptRec."No.");
        RcptLines.VALIDATE(Amount);
        RcptLines.CALCSUMS(Amount);



        GenJnLine.INIT;
        IF CMSetup.GET THEN
        GenJnLine."Journal Template Name":=CMSetup."Receipt Template";
        GenJnLine."Journal Batch Name":=CMSetup."Receipt Batch Name";
        GenJnLine."Line No.":=LineNo;
        // GenJournalLine2.RESET;
        // GenJournalLine2.SETRANGE("Journal Batch Name", CMSetup."Receipt Batch Name");
        // IF GenJournalLine2.FINDLAST THEN BEGIN
        // GenJnLine."Line No.":=GenJournalLine2."Line No."+10000;
        //  END;
        GenJnLine."Account Type":=GenJnLine."Account Type"::"Bank Account";
        GenJnLine."Account No.":=ReceiptRec."Bank Code";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
         IF ReceiptRec.Date=0D THEN
          ERROR('You must specify the Receipt date');
        GenJnLine."Posting Date":=ReceiptRec.Date;
        GenJnLine."Document No.":=ReceiptRec."No.";
        GenJnLine."External Document No.":=ReceiptRec."Cheque No";
        GenJnLine."Payment Method Code":=ReceiptRec."Pay Mode";
        GenJnLine.Description:='Received from:'+ReceiptRec."Received From";
        GenJnLine.Amount:=ReceiptRec.Amount;
        GenJnLine."Currency Code":=ReceiptRec."Currency Code";
        GenJnLine.VALIDATE("Currency Code");
        GenJnLine.VALIDATE(GenJnLine.Amount);
        GenJnLine."Shortcut Dimension 1 Code":=ReceiptRec."Shortcut Dimension 1 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
        GenJnLine."Shortcut Dimension 2 Code":=ReceiptRec."Shortcut Dimension 2 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");
        GenJnLine."Dimension Set ID" :=ReceiptRec."Dimension Set ID";

        IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;

        //Receipt Lines Entries
        RcptLines.RESET;
        RcptLines.SETRANGE(RcptLines."Receipt No.",ReceiptRec."No.");
        IF RcptLines.FINDFIRST THEN BEGIN
        REPEAT
        RcptLines.VALIDATE(RcptLines.Amount);
        LineNo:=LineNo+10000;
        GenJnLine.INIT;
        IF CMSetup.GET THEN
        GenJnLine."Journal Template Name":=CMSetup."Receipt Template";
        GenJnLine."Journal Batch Name":=CMSetup."Receipt Batch Name";
        GenJnLine."Line No.":=LineNo;
        // GenJournalLine2.RESET;
        // GenJournalLine2.SETRANGE("Journal Batch Name", CMSetup."Receipt Batch Name");
        // IF GenJournalLine2.FINDLAST THEN BEGIN
        // GenJnLine."Line No.":=GenJournalLine2."Line No."+10000;
        //  END;
        GenJnLine."Account Type":=RcptLines."Account Type";
        GenJnLine."Account No.":=RcptLines."Account No.";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
        GenJnLine."Posting Date":=ReceiptRec.Date;
        GenJnLine."Document No.":=ReceiptRec."No.";
        GenJnLine."External Document No.":=ReceiptRec."Cheque No";
        GenJnLine."Payment Method Code":=ReceiptRec."Pay Mode";
        GenJnLine.Description:='Received from:'+ReceiptRec."Received From";
        GenJnLine.Amount:=-RcptLines.Amount;
        GenJnLine."Currency Code":=ReceiptRec."Currency Code";
        GenJnLine.VALIDATE("Currency Code");
        GenJnLine.VALIDATE(GenJnLine.Amount);
        GenJnLine."Shortcut Dimension 1 Code":=ReceiptRec."Shortcut Dimension 1 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
        GenJnLine."Shortcut Dimension 2 Code":=ReceiptRec."Shortcut Dimension 2 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");
        GenJnLine."Dimension Set ID" :=ReceiptRec."Dimension Set ID";
        //GenJnLine."Shortcut Dimension 3 Code":=RcptLines."Shortcut Dimension 3 Code";
        //GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 3 Code");

        //Application of document


        GenJnLine."Applies-to Doc. No.":=RcptLines."Applies to Doc. No";
        GenJnLine.VALIDATE(GenJnLine."Applies-to Doc. No.");

        IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;

        UNTIL RcptLines.NEXT=0;
        END;

        //CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnLine);

        CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post Batch",GenJnLine);

        // COMMIT;
        GLEntry.RESET;
        GLEntry.SETRANGE(GLEntry."Document No.",ReceiptRec."No.");
        GLEntry.SETRANGE(GLEntry.Reversed,FALSE);
        IF GLEntry.FINDFIRST THEN BEGIN
        END;
        ReceiptsHeader3.RESET;
        ReceiptsHeader3.SETRANGE("No.", ReceiptRec."No.");
        IF ReceiptsHeader3.FINDSET THEN BEGIN
        ReceiptsHeader3.Posted:=TRUE;
        ReceiptsHeader3."Posted By":=USERID;
        ReceiptsHeader3."Posted Date":=ReceiptRec.Date;
        ReceiptsHeader3."Posted Time":=TIME;
        ReceiptsHeader3."Posting Date":=ReceiptRec.Date;
        ReceiptsHeader3.MODIFY(TRUE);
        END;
    end;

    procedure PostBatchDiv(ReceiptRec: Record "Receipts Header1")
    var
        RcptLines: Record "Receipt Lines1";
        GenJnLine: Record "Gen. Journal Line";
        LineNo: Integer;
        VATSetup: Record "VAT Posting Setup";
        GLAccount: Record "G/L Account";
        Customer: Record Customer;
        Vendor: Record Vendor;
        GLEntry: Record "G/L Entry";
        CMSetup: Record "Cash Management Setup";
    begin
        // IF CONFIRM(Text017,FALSE,ReceiptRec."No.")=TRUE THEN BEGIN
        //
        // IF ReceiptRec.Posted=TRUE THEN
        // ERROR(Text018,ReceiptRec."No.");
        ReceiptRec.TESTFIELD("Expense Account");
        ReceiptRec.TESTFIELD(Date);
        ReceiptRec.TESTFIELD("Bank Code");
        ReceiptRec.TESTFIELD("Received From");
        ReceiptRec.TESTFIELD("Pay Mode");

        IF ReceiptRec."Pay Mode"='CHEQUE' THEN
        BEGIN
         ReceiptRec.TESTFIELD("Cheque No");
         ReceiptRec.TESTFIELD("Cheque Date");
        END;

        ReceiptRec.CALCFIELDS(Amount);
        //Check Lines
          IF ReceiptRec.Amount=0 THEN
          ERROR('Amount cannot be zero');
          RcptLines.RESET;
          RcptLines.SETRANGE("Receipt No.",ReceiptRec."No.");
          IF NOT RcptLines.FINDLAST THEN
          ERROR('Receipt Lines cannot be empty');

          CMSetup.GET();
          // Delete Lines Present on the General Journal Line
          GenJnLine.RESET;
          GenJnLine.SETRANGE(GenJnLine."Journal Template Name",CMSetup."Receipt Template");
          GenJnLine.SETRANGE(GenJnLine."Journal Batch Name",CMSetup."Receipt Batch Name");
          GenJnLine.DELETEALL;


          Batch.INIT;
          IF CMSetup.GET() THEN
          Batch."Journal Template Name":=CMSetup."Receipt Template";
          Batch.Name:=CMSetup."Receipt Batch Name";
          IF NOT Batch.GET(Batch."Journal Template Name",Batch.Name) THEN
          Batch.INSERT;

        //Bank Entries
        LineNo:=LineNo+10000;

        RcptLines.RESET;
        RcptLines.SETRANGE("Receipt No.",ReceiptRec."No.");
        RcptLines.VALIDATE(Amount);
        RcptLines.CALCSUMS(Amount);



        GenJnLine.INIT;
        IF CMSetup.GET THEN
        GenJnLine."Journal Template Name":=CMSetup."Receipt Template";
        GenJnLine."Journal Batch Name":=CMSetup."Receipt Batch Name";
        GenJnLine."Line No.":=LineNo;
        GenJnLine."Account Type":=GenJnLine."Account Type"::"Bank Account";
        GenJnLine."Account No.":=ReceiptRec."Bank Code";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
         IF ReceiptRec.Date=0D THEN
          ERROR('You must specify the Receipt date');
        GenJnLine."Posting Date":=ReceiptRec.Date;
        GenJnLine."Document No.":=ReceiptRec."No.";
        GenJnLine."External Document No.":=ReceiptRec."Cheque No";
        GenJnLine."Payment Method Code":=ReceiptRec."Pay Mode";
        GenJnLine.Description:='Received from:'+ReceiptRec."Received From";
        GenJnLine.Amount:=ReceiptRec.Amount;
        GenJnLine."Currency Code":=ReceiptRec."Currency Code";
        GenJnLine.VALIDATE("Currency Code");
        GenJnLine.VALIDATE(GenJnLine.Amount);
        GenJnLine."Shortcut Dimension 1 Code":=ReceiptRec."Shortcut Dimension 1 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
        GenJnLine."Shortcut Dimension 2 Code":=ReceiptRec."Shortcut Dimension 2 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");
        GenJnLine."Dimension Set ID" :=ReceiptRec."Dimension Set ID";

        IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;

        //Receipt Lines Entries
        RcptLines.RESET;
        RcptLines.SETRANGE(RcptLines."Receipt No.",ReceiptRec."No.");
        IF RcptLines.FINDFIRST THEN BEGIN
        REPEAT
        RcptLines.VALIDATE(RcptLines.Amount);
        LineNo:=LineNo+10000;
        GenJnLine.INIT;
        IF CMSetup.GET THEN
        GenJnLine."Journal Template Name":=CMSetup."Receipt Template";
        GenJnLine."Journal Batch Name":=CMSetup."Receipt Batch Name";
        GenJnLine."Line No.":=LineNo;
        GenJnLine."Account Type":=RcptLines."Account Type";
        GenJnLine."Account No.":=RcptLines."Account No.";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
        GenJnLine."Posting Date":=ReceiptRec.Date;
        GenJnLine."Document No.":=ReceiptRec."No.";
        GenJnLine."External Document No.":=ReceiptRec."Cheque No";
        GenJnLine."Payment Method Code":=ReceiptRec."Pay Mode";
        GenJnLine.Description:='Received from:'+ReceiptRec."Received From";
        GenJnLine.Amount:=-RcptLines.Amount;
        GenJnLine."Currency Code":=ReceiptRec."Currency Code";
        GenJnLine.VALIDATE("Currency Code");
        GenJnLine.VALIDATE(GenJnLine.Amount);
        GenJnLine."Shortcut Dimension 1 Code":=ReceiptRec."Shortcut Dimension 1 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
        GenJnLine."Shortcut Dimension 2 Code":=ReceiptRec."Shortcut Dimension 2 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");
        GenJnLine."Dimension Set ID" :=ReceiptRec."Dimension Set ID";
        //GenJnLine."Shortcut Dimension 3 Code":=RcptLines."Shortcut Dimension 3 Code";
        //GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 3 Code");

        IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;

        UNTIL RcptLines.NEXT=0;
        END;

        //DIV
        LineNo:=LineNo+10000;
        GenJnLine.INIT;
        IF CMSetup.GET THEN
        GenJnLine."Journal Template Name":=CMSetup."Receipt Template";
        GenJnLine."Journal Batch Name":=CMSetup."Receipt Batch Name";
        GenJnLine."Line No.":=LineNo;
        GenJnLine."Account Type":=GenJnLine."Account Type"::"G/L Account";
        GenJnLine."Account No.":=ReceiptRec."Expense Account";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
         IF ReceiptRec.Date=0D THEN
          ERROR('You must specify the Receipt date');
        GenJnLine."Posting Date":=ReceiptRec.Date;
        GenJnLine."Document No.":=ReceiptRec."No.";
        GenJnLine."External Document No.":=ReceiptRec."Cheque No";
        GenJnLine."Payment Method Code":=ReceiptRec."Pay Mode";
        GenJnLine.Description:='Received from:'+ReceiptRec."Received From";
        GenJnLine.Amount:=-ReceiptRec.Amount;
        GenJnLine."Currency Code":=ReceiptRec."Currency Code";
        GenJnLine.VALIDATE("Currency Code");
        GenJnLine.VALIDATE(GenJnLine.Amount);
        GenJnLine."Shortcut Dimension 1 Code":=ReceiptRec."Shortcut Dimension 1 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
        GenJnLine."Shortcut Dimension 2 Code":=ReceiptRec."Shortcut Dimension 2 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");
        GenJnLine."Dimension Set ID" :=ReceiptRec."Dimension Set ID";

        IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;

        //Receipt Lines Entries
        RcptLines.RESET;
        RcptLines.SETRANGE(RcptLines."Receipt No.",ReceiptRec."No.");
        IF RcptLines.FINDFIRST THEN BEGIN
        REPEAT
        RcptLines.VALIDATE(RcptLines.Amount);
        LineNo:=LineNo+10000;
        GenJnLine.INIT;
        IF CMSetup.GET THEN
        GenJnLine."Journal Template Name":=CMSetup."Receipt Template";
        GenJnLine."Journal Batch Name":=CMSetup."Receipt Batch Name";
        GenJnLine."Line No.":=LineNo;
        GenJnLine."Account Type":=RcptLines."Account Type";
        GenJnLine."Account No.":=RcptLines."Account No.";
        GenJnLine.VALIDATE(GenJnLine."Account No.");
        GenJnLine."Posting Date":=ReceiptRec.Date;
        GenJnLine."Document No.":=ReceiptRec."No.";
        GenJnLine."External Document No.":=ReceiptRec."Cheque No";
        GenJnLine."Payment Method Code":=ReceiptRec."Pay Mode";
        GenJnLine.Description:='Received from:'+ReceiptRec."Received From";
        GenJnLine.Amount:=RcptLines.Amount;
        GenJnLine."Currency Code":=ReceiptRec."Currency Code";
        GenJnLine.VALIDATE("Currency Code");
        GenJnLine.VALIDATE(GenJnLine.Amount);
        GenJnLine."Shortcut Dimension 1 Code":=ReceiptRec."Shortcut Dimension 1 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 1 Code");
        GenJnLine."Shortcut Dimension 2 Code":=ReceiptRec."Shortcut Dimension 2 Code";
        GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 2 Code");
        GenJnLine."Dimension Set ID" :=ReceiptRec."Dimension Set ID";
        //GenJnLine."Shortcut Dimension 3 Code":=RcptLines."Shortcut Dimension 3 Code";
        //GenJnLine.VALIDATE(GenJnLine."Shortcut Dimension 3 Code");

        IF GenJnLine.Amount<>0 THEN
         GenJnLine.INSERT;

        UNTIL RcptLines.NEXT=0;
        END;

        CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post Batch",GenJnLine);
        //CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnLine);

        GLEntry.RESET;
        GLEntry.SETRANGE(GLEntry."Document No.",ReceiptRec."No.");
        GLEntry.SETRANGE(GLEntry.Reversed,FALSE);
        IF GLEntry.FINDSET THEN BEGIN
        ReceiptRec.Posted:=TRUE;
        ReceiptRec."Posted By":=USERID;
        ReceiptRec."Posted Date":=ReceiptRec.Date;
        ReceiptRec."Posted Time":=TIME;
        ReceiptRec.MODIFY(TRUE);
        END;
    end;
}

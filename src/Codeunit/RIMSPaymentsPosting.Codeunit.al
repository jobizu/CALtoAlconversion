codeunit 57006 RIMSPaymentsPosting
{

    trigger OnRun()
    begin
        //MESSAGE(FnReceiveRIMSPayments('RTI0922311','CUST10001','Steve Test','Licenses and Permits - Undergraduate/Diploma(Rest of Africa)',5, 'BANK001',120622D));
    end;

    var
        Rec: Variant;
        Batch: Record "Gen. Journal Batch";

    procedure FnReceiveRIMSPayments(refno: Text[30]; customercode: Text[20]; fullname: Text[150]; customerdetails: Text[255]; amount: Decimal; bankcode: Text[10]; paymentdate: Date; paymode: Code[20]; currencycode: Code[20]; fundingsourcecode: Code[100]; paymentreference: Code[100]) status: Text
    var
        RIMSPaymentBuffer: Record "RIMS Payments Buffer";
        ReceiptHeader: Record "Receipts Header1";
        ReceiptLines: Record "Receipt Lines1";
        GlobalPaymentsPosting: Codeunit "Payments-Post";
        CashManagementSetup: Record "Cash Management Setup";
    begin
        CashManagementSetup.GET;
        RIMSPaymentBuffer.RESET;
        RIMSPaymentBuffer.SETRANGE(RIMSPaymentBuffer."RIMS Ref No",refno);
        //RIMSPaymentBuffer.SETRANGE(RIMSPaymentBuffer."Payment Reference No",paymentreference);
        IF RIMSPaymentBuffer.FIND('-') THEN BEGIN
          status:= 'error'+'*'+'Payment Reference No Already Exists';
          END ELSE BEGIN
            RIMSPaymentBuffer.INIT;
            RIMSPaymentBuffer."RIMS Ref No":=refno;
            RIMSPaymentBuffer."Customer Code":=customercode;
            RIMSPaymentBuffer."Full Name":=fullname;
            RIMSPaymentBuffer."Customer Details":=customerdetails;
            RIMSPaymentBuffer."Paid Amount":=amount;
            RIMSPaymentBuffer."Payment Date":=paymentdate;
            RIMSPaymentBuffer."Bank Code":=bankcode;
            RIMSPaymentBuffer."Pay Mode":=paymode;
            RIMSPaymentBuffer."Currency Code":=currencycode;
            RIMSPaymentBuffer."Funding Source Code":=fundingsourcecode;
            RIMSPaymentBuffer."Payment Reference No":=paymentreference;
            RIMSPaymentBuffer.Posted:=FALSE;
            IF RIMSPaymentBuffer.INSERT(TRUE) THEN BEGIN
              ReceiptHeader.RESET;
              ReceiptHeader.SETRANGE(ReceiptHeader."Payment Reference", RIMSPaymentBuffer."Payment Reference No");
              IF ReceiptHeader.FIND('-') THEN BEGIN
                END ELSE BEGIN
                   status:= 'error'+'*'+'Payment Reference No Already Exists on Receipts Header';
                  END;
                  ReceiptHeader.INIT;
                  ReceiptHeader."Cheque No":=RIMSPaymentBuffer."RIMS Ref No";
                  ReceiptHeader."Received From":= RIMSPaymentBuffer."Full Name";
                  ReceiptHeader."On Behalf Of":=RIMSPaymentBuffer."Full Name";
                  ReceiptHeader."Cheque Date":=RIMSPaymentBuffer."Payment Date";
                  ReceiptHeader."Bank Code":=RIMSPaymentBuffer."Bank Code";
                  ReceiptHeader."Pay Mode":=RIMSPaymentBuffer."Pay Mode";
                   IF RIMSPaymentBuffer."Currency Code"='KES' THEN
                       ReceiptHeader."Currency Code":=''
                    ELSE
                  ReceiptHeader."Currency Code":=RIMSPaymentBuffer."Currency Code";
                  ReceiptHeader."Payment Reference":=RIMSPaymentBuffer."Payment Reference No";
                  ReceiptHeader."Expense Account":=CashManagementSetup."RIMS Income Account";
                  ReceiptHeader."Direct Income Voucher":=TRUE;
                  ReceiptHeader.Amount :=amount;
                  IF ReceiptHeader.INSERT(TRUE) THEN BEGIN
                    ReceiptLines.INIT;
                    ReceiptLines."Receipt No.":=ReceiptHeader."No.";
                    ReceiptLines."Account Type":=ReceiptLines."Account Type"::Customer;
                    ReceiptLines."Account No.":=RIMSPaymentBuffer."Customer Code";
                    ReceiptLines."Account Name":=RIMSPaymentBuffer."Customer Details";
                    ReceiptLines.Description:=ReceiptHeader."Received From";
                    ReceiptLines.Amount:=ReceiptHeader.Amount;
                    IF RIMSPaymentBuffer."Currency Code"='KES' THEN
                       ReceiptLines."Currency Code":=''
                    ELSE
                    ReceiptLines."Currency Code":=RIMSPaymentBuffer."Currency Code";
                    ReceiptLines."Global Dimension 2 Code":=RIMSPaymentBuffer."Funding Source Code";
                    IF ReceiptLines.INSERT(TRUE) THEN BEGIN
                      Rec:=ReceiptHeader;
                      //Post Receipt
                     // GlobalPaymentsPosting.PostReceipt(Rec);
                    // PostReceipt(Rec);
                    PostDirectInvoiceVoucher(Rec);

                      END ELSE BEGIN
                        END;

                  status:= 'success'+'*'+ReceiptHeader."No."+'*'+'Payment Record Created Successfully';
                    RIMSPaymentBuffer."NAV Receipt No":=ReceiptHeader."No.";
                    RIMSPaymentBuffer.MODIFY();
                  END ELSE BEGIN
                  status:= 'error'+'*'+'Receipt No  could not be created';
                  END;

              END ELSE BEGIN
                status:= 'error'+'*'+'Payment record could not be created';
                END;

            END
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
        //IF CONFIRM(Text017,FALSE,ReceiptRec."No.")=TRUE THEN BEGIN
        //ReceiptRec.RESET;
        //ReceiptRec.SETRANGE(ReceiptRec.Posted, TRUE);
        //IF ReceiptRec.FIND('-') THEN BEGIN
        // // ERROR(Text018,ReceiptRec."No.");
        //  END ELSE BEGIN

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
        GenJnLine."Posting Date":=TODAY;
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
        //END;
    end;

    procedure PostDirectInvoiceVoucher(ReceiptRec: Record "Receipts Header1")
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
        //IF CONFIRM(Text017,FALSE,ReceiptRec."No.")=TRUE THEN BEGIN

        //IF ReceiptRec.Posted=TRUE THEN
        //ERROR(Text018,ReceiptRec."No.");
        ReceiptRec.TESTFIELD(Date);
        ReceiptRec.TESTFIELD("Bank Code");
        ReceiptRec.TESTFIELD("Received From");
        ReceiptRec.TESTFIELD("Pay Mode");

        IF ReceiptRec."Pay Mode"='CHEQUE' THEN
        BEGIN
         ReceiptRec.TESTFIELD("Cheque No");
          ReceiptRec.TESTFIELD("Payment Reference");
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
        GenJnLine."Posting Date":=TODAY;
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
        GenJnLine."Posting Date":=TODAY;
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
        // IF ReceiptRec.Date=0D THEN
         // ERROR('You must specify the Receipt date');
        GenJnLine."Posting Date":=TODAY;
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
        GenJnLine."Posting Date":=TODAY;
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
        ReceiptRec."Posted Date":=TODAY;
        ReceiptRec."Posted Time":=TIME;
        ReceiptRec."Posting Date":=TODAY;
        ReceiptRec.MODIFY;

        END;

        //END;
    end;
}

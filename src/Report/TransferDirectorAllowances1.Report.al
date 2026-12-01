report 89035 "Transfer Director Allowances1"
{
    ProcessingOnly = true;
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("Director Ledger Entry"; "Director Ledger Entry")
        {
            RequestFilterFields = "Payroll Period";

            trigger OnPreDataItem()
            begin

                //Delete Journal Entries
                HRSetup.GET;
                HRSetup.TESTFIELD("Director Journal Template");
                HRSetup.TESTFIELD("Director Journal Batch Name");
                IF NOT JnlTemp.GET(HRSetup."Director Journal Template",HRSetup."Director Journal Batch Name") THEN
                BEGIN
                JnlTemp.INIT;
                JnlTemp."Journal Template Name":=HRSetup."Director Journal Template";
                JnlTemp.Name:=HRSetup."Director Journal Batch Name";
                JnlTemp.INSERT;
                END;

                GenJnLine.RESET;
                GenJnLine.SETRANGE("Journal Template Name",HRSetup."Director Journal Template");
                GenJnLine.SETRANGE("Journal Batch Name",HRSetup."Director Journal Batch Name");
                GenJnLine.DELETEALL;

                 IF NOT PPSetup.GET THEN
                  ERROR(Text000);
                 TotalDeductions:=0;
                 TotalPayments:=0;
                 NetAmount:=0;
            end;

            trigger OnPostDataItem()
            begin
                SETRANGE("Payroll Period","Director Ledger Entry"."Payroll Period");
                SETRANGE(Type,DirLedg.Type::Payment);
                SETRANGE(Closed,FALSE);
                CALCSUMS(Amount);
                TotalPayments:="Director Ledger Entry".Amount;

                //Get total deductions
                DirLedg.RESET;
                DirLedg.SETRANGE("Payroll Period","Director Ledger Entry"."Payroll Period");
                DirLedg.SETRANGE(Type,DirLedg.Type::Deduction);
                DirLedg.SETRANGE(Closed,FALSE);
                DirLedg.CALCSUMS(Amount);
                TotalDeductions:=DirLedg.Amount;
                NetAmount:=TotalPayments-TotalDeductions;
                    GenJnLine.INIT;
                    GenJnLine."Journal Template Name":=HRSetup."Director Journal Template";
                    GenJnLine."Journal Batch Name":=HRSetup."Director Journal Batch Name";
                    GenJnLine."Line No.":=GenJnLine."Line No."+10000;
                    GenJnLine."Account Type":=GenJnLine."Account Type"::Vendor;
                    GenJnLine."Account No.":=HRSetup."Director Net Salary Account";
                    GenJnLine.VALIDATE("Account No.");
                    GenJnLine."Posting Date":=TODAY;
                    GenJnLine.Description:=Description+' '+FORMAT("Payroll Period",0,'<month text> <year4>');
                    GenJnLine."Document No.":=FORMAT("Payroll Period",0,'<month text> <year4>');
                    GenJnLine."External Document No.":=FORMAT("Payroll Period",0,'<month text> <year4>');
                    GenJnLine.Amount:=-NetAmount;
                    GenJnLine.VALIDATE(Amount);
                    IF GenJnLine.Amount<>0 THEN
                    GenJnLine.INSERT;
                 //






                HRSetup.GET;
                EarnRec.SETRANGE("Pay Period Filter","Director Ledger Entry"."Payroll Period");
                EarnRec.SETRANGE("Non-Cash Benefit",FALSE);
                 IF EarnRec.FIND('-') THEN BEGIN
                   REPEAT
                    DirLedg1.RESET;
                    DirLedg1.SETRANGE(DirLedg1."Payroll Period","Director Ledger Entry"."Payroll Period");
                    DirLedg1.SETRANGE(DirLedg1.Code,EarnRec.Code);
                    DirLedg1.SETRANGE(Closed,FALSE);
                    //IF DirLedg1.FINDSET THEN BEGIN
                      DirLedg1.CALCSUMS(Amount);
                      //sEND;
                    EarnRec.CALCFIELDS("Total Amount");
                    GenJnLine.INIT;
                    GenJnLine."Journal Template Name":=HRSetup."Director Journal Template";
                    GenJnLine."Journal Batch Name":=HRSetup."Director Journal Batch Name";
                    GenJnLine."Line No.":=GenJnLine."Line No."+20000;
                    GenJnLine."Account Type":=EarnRec."Account Type";
                    GenJnLine."Account No.":=EarnRec."Account No.";
                    //GenJnLine."Document Type":=GenJnLine."Document Type"::Invoice;
                    GenJnLine."Posting Date":=TODAY;
                    GenJnLine.Description:=EarnRec.Description;
                    GenJnLine."Document No.":=FORMAT(DirLedg."Date of Meeting",0,'<month text> <year4>');
                    GenJnLine."External Document No.":=FORMAT(DirLedg."Date of Meeting",0,'<month text> <year4>');
                    GenJnLine.Amount:=DirLedg1.Amount;
                    GenJnLine.VALIDATE(Amount);


                    IF GenJnLine.Amount<>0 THEN
                      GenJnLine.INSERT;
                UNTIL EarnRec.NEXT=0;
                END;
                DedRec.RESET;
                DedRec.SETRANGE("Pay Period Filter","Director Ledger Entry"."Payroll Period");
                 IF DedRec.FIND('-') THEN BEGIN
                  REPEAT
                    DedRec.CALCFIELDS("Total Amount");
                    DirLedg1.RESET;
                    DirLedg1.SETRANGE("Payroll Period","Director Ledger Entry"."Payroll Period");
                    DirLedg1.SETRANGE(Code,DedRec.Code);
                    DirLedg1.SETRANGE(Closed,FALSE);
                          DirLedg1.CALCSUMS(Amount);

                        GenJnLine.INIT;
                        GenJnLine."Journal Template Name":=HRSetup."Director Journal Template";
                        GenJnLine."Journal Batch Name":=HRSetup."Director Journal Batch Name";
                        GenJnLine."Line No.":=GenJnLine."Line No."+10000;
                        GenJnLine."Account Type":=DedRec."Account Type"::Vendor;
                        GenJnLine."Account No.":=DedRec."Account No.";
                        GenJnLine."Posting Date":=TODAY;
                        GenJnLine.Description:=DedRec.Description;
                        GenJnLine."Document No.":=FORMAT(DirLedg."Date of Meeting",0,'<month text> <year4>');
                         GenJnLine."External Document No.":=FORMAT(DirLedg."Date of Meeting",0,'<month text> <year4>');

                        //GenJnLine.Amount:=DedRec."Total Amount";
                        GenJnLine.Amount:=-DirLedg1.Amount;
                        GenJnLine.VALIDATE(Amount);
                        IF GenJnLine.Amount<>0 THEN
                        GenJnLine.INSERT;
                    UNTIL DedRec.NEXT=0;

                END;
                /*
                DirLedg1.RESET;
                DirLedg1.SETRANGE(Closed,FALSE);
                IF DirLedg1.FINDFIRST THEN
                  BEGIN
                    DirLedg2.SETRANGE("Date of Meeting",DirLedg1."Date of Meeting");
                    IF DirLedg2.FINDSET THEN BEGIN
                      REPEAT
                          DirLedg2.Closed:=TRUE;
                          DirLedg2.MODIFY();
                      UNTIL DirLedg2.NEXT=0;
                      END
                  END
                  */
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/TransferDirectorAllowances1.rdlc';
        }
    }

    var
        Text000: Label 'Purchases & Payables Setup doesn''t exist';
        EarnRec: Record "Directors Earnings";
        HRSetup: Record "Cash Management Setup";
        JnlTemp: Record "Gen. Journal Batch";
        GenJnLine: Record "Gen. Journal Line";
        DateSpecified: Date;
        DedRec: Record "Director Deductions";
        PPSetup: Record "Purchases & Payables Setup";
        DirLedg: Record "Director Ledger Entry";
        Payperiod: Record "Payroll PeriodX";
        Jobtask: Record "Job Task";
        job: Record Job;
        DirLedg1: Record "Director Ledger Entry";
        DirLedg2: Record "Director Ledger Entry";
        NetAmount: Decimal;
        TotalPayments: Decimal;
        TotalDeductions: Decimal;
        VendorPostingGroup: Record "Vendor Posting Group";
}

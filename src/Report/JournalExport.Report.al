report 69037 "Journal Export"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("Payroll PeriodX"; "Payroll PeriodX")
        {
            RequestFilterFields = "Starting Date";

            trigger OnAfterGetRecord()
            begin

                Dep:='';
                ProfitCtr:='';
                Branch1:='';
                DocNumber:='PAYROLL'+FORMAT(DATE2DMY("Payroll PeriodX"."Starting Date", 2))+FORMAT(DATE2DMY("Payroll PeriodX"."Starting Date", 3));
                LineNo:=1000;

                 GenJnlLine.RESET;
                  GenJnlLine.SETRANGE(GenJnlLine."Journal Template Name",'GENERALJOU');
                  GenJnlLine.SETRANGE(GenJnlLine."Journal Batch Name",'PAYROLL');
                  GenJnlLine.DELETEALL;

                //Advance
                AssMatrix.RESET;
                AssMatrix.SETRANGE(AssMatrix."Payroll Period","Payroll PeriodX"."Starting Date");
                AssMatrix.SETRANGE(AssMatrix.Type,AssMatrix.Type::Deduction);
                AssMatrix.SETRANGE(AssMatrix.Code,'D017');
                IF AssMatrix.FIND('-') THEN BEGIN
                REPEAT
                //Empl.GET(AssMatrix."Employee No");
                //Empl.CALCFIELDS(Empl."Payroll Group");
                //k:=1;
                //IF Empl."Payroll Group"=Empl."Payroll Group"::Management THEN BEGIN
                //AmountX[k]:=AssMatrix.Amount;
                Dep:=AssMatrix."Department Code";
                //ProfitCtr:=AssMatrix."Profit Centre";
                //Branch1:=AssMatrix.Branch;



                GenJnlLine.INIT;
                GenJnlLine."Journal Template Name":='GENERALJOU';
                GenJnlLine."Journal Batch Name":='PAYROLL';
                GenJnlLine."Line No.":=LineNo;
                GenJnlLine."Account Type":=GenJnlLine."Account Type"::"G/L Account";
                GenJnlLine."Account No.":='2470';
                GenJnlLine.VALIDATE(GenJnlLine."Account No.");
                GenJnlLine."Posting Date":="Payroll PeriodX"."Pay Date";
                GenJnlLine."Document No.":=DocNumber;
                GenJnlLine.Amount:=AssMatrix.Amount;

                GenJnlLine.VALIDATE(GenJnlLine.Amount);


                GenJnlLine.Description:=UPPERCASE("Payroll PeriodX".Name)+' '+
                FORMAT(DATE2DMY("Payroll PeriodX"."Starting Date", 3))+' PAYROLL-Advance';


                //insert dimension
                TempDimBuf2.RESET;
                TempDimBuf2.DELETEALL;
                //IF TempDimSetEntry0.FINDSET THEN
                  //REPEAT

                   //MESSAGE('%1',TempDimSetEntry0."Dimension Code");
                    TempDimBuf2.INIT;
                    TempDimBuf2."Table ID" := 69009;
                    TempDimBuf2."Entry No." := 0;
                    TempDimBuf2."Dimension Code" := 'EMPLOYEES';
                    TempDimBuf2."Dimension Value Code" := AssMatrix."Employee No";
                    TempDimBuf2.INSERT;
                    //EXIT;
                // UNTIL TempDimSetEntry0.NEXT = 0;
                TempDimSetEntry.DELETEALL;
                TempDimBuf2.RESET;
                IF TempDimBuf2.FINDSET THEN BEGIN
                  REPEAT
                   // TempDimSetEntry.INIT;
                    DimVal.GET(TempDimBuf2."Dimension Code",TempDimBuf2."Dimension Value Code");
                    TempDimSetEntry."Dimension Code" := TempDimBuf2."Dimension Code";
                    TempDimSetEntry."Dimension Value Code" := TempDimBuf2."Dimension Value Code";
                    TempDimSetEntry."Dimension Value ID" := DimVal."Dimension Value ID";
                    TempDimSetEntry.INSERT(TRUE);
                  UNTIL TempDimBuf2.NEXT = 0;
                  GenJnlLine."Dimension Set ID" := Dmgt.GetDimensionSetID(TempDimSetEntry);
                  // MESSAGE('%1',GenJnlLine."Dimension Set ID" );
                   //EXIT;
                END;




                IF GenJnlLine.Amount<>0 THEN
                GenJnlLine.INSERT;

                /*
                JLDim.INIT;
                JLDim."Table ID":=81;
                JLDim.VALIDATE("Table ID");
                JLDim."Journal Template Name":='GENERALJOU';
                JLDim.VALIDATE("Journal Template Name");
                JLDim."Journal Batch Name":='PAYROLL';
                JLDim.VALIDATE("Journal Batch Name");
                JLDim."Journal Line No.":=LineNo;
                JLDim.VALIDATE("Journal Line No.");

                JLDim."Allocation Line No.":=0;
                JLDim.VALIDATE(JLDim."Allocation Line No.");

                JLDim."Dimension Code":='EMPLOYEES';
                JLDim.VALIDATE("Dimension Code");
                //JLDim."Dimension Value Code":="DimVal-Region".Code;
                JLDim."Dimension Value Code":=AssMatrix."Employee No";

                JLDim.VALIDATE("Dimension Value Code");
                JLDim."New Dimension Value Code":='';
                JLDim.VALIDATE(JLDim."New Dimension Value Code");
                JLDim.INSERT(TRUE);

                */
                LineNo:=LineNo+1000;

                //MakeExcelDataBody;
                //k:=k+1;

                //END;

                UNTIL AssMatrix.NEXT=0;

                END;




                //Net Pay
                ///Calculate Gross pay
                EarnRec.RESET;
                EarnRec.SETRANGE(EarnRec."Earning Type",EarnRec."Earning Type"::"Normal Earning");
                EarnRec.SETRANGE(EarnRec."Non-Cash Benefit",FALSE);
                EarnRec.SETRANGE(EarnRec."Pay Period Filter","Payroll PeriodX"."Starting Date");
                //EarnRec.SETRANGE(EarnRec."Payroll Grouping Filter",EarnRec."Payroll Grouping Filter"::Management);

                IF EarnRec.FIND('-') THEN BEGIN
                REPEAT
                EarnRec.CALCFIELDS(EarnRec."Total Amount");
                GrossPay:=GrossPay+EarnRec."Total Amount";
                UNTIL EarnRec.NEXT=0;
                END;

                Ded.RESET;
                Ded.SETRANGE(Ded."Pay Period Filter","Payroll PeriodX"."Starting Date");
                //Ded.SETRANGE(Ded."Payroll Grouping Filter",Ded."Payroll Grouping Filter"::Management);
                IF Ded.FIND('-') THEN BEGIN
                REPEAT
                Ded.CALCFIELDS(Ded."Total Amount");
                Totalded:=Totalded+Ded."Total Amount";
                UNTIL Ded.NEXT=0;
                END;

                NetPay:=-(GrossPay+Totalded);
                //MakeExcelDataBody3;

                GenJnlLine.INIT;
                GenJnlLine."Journal Template Name":='GENERALJOU';
                GenJnlLine."Journal Batch Name":='PAYROLL';
                GenJnlLine."Line No.":=LineNo;
                GenJnlLine."Account Type":=GenJnlLine."Account Type"::Vendor;
                GenJnlLine."Account No.":='V000171';
                GenJnlLine.VALIDATE(GenJnlLine."Account No.");
                GenJnlLine."Posting Date":="Payroll PeriodX"."Pay Date";
                GenJnlLine."Document No.":=DocNumber;
                GenJnlLine.Amount:=NetPay;

                GenJnlLine.VALIDATE(GenJnlLine.Amount);


                GenJnlLine.Description:=UPPERCASE("Payroll PeriodX".Name)+' '+
                FORMAT(DATE2DMY("Payroll PeriodX"."Starting Date", 3))+' PAYROLL-NET PAY';




                IF GenJnlLine.Amount<>0 THEN
                GenJnlLine.INSERT;

                LineNo:=LineNo+1000;






                //Other Deductions
                Ded.RESET;
                Ded.SETRANGE(Ded."Pay Period Filter","Payroll PeriodX"."Starting Date");
                //Ded.SETRANGE(Ded."Payroll Grouping Filter",Ded."Payroll Grouping Filter"::Management);
                //Ded.SETRANGE(Ded.Statutory,FALSE);


                Ded.SETFILTER(Ded.Code,'<>%1','D016');
                //Ded.SETFILTER(Ded.Code,'<>%1','D091');
                //Ded.SETFILTER(Ded.Code,'<>%1','D008');
                //Ded.SETFILTER(Ded.Code,'<>%1','D087');

                IF Ded.FIND('-') THEN BEGIN
                REPEAT

                IF  ((Ded.Code='D031') OR (Ded.Code='D091') OR (Ded.Code='D087')) THEN  BEGIN
                //CurrReport.SKIP;
                /*Ded.CALCFIELDS(Ded."Total Amount");
                IF Ded."Total Amount"<>0 THEN
                MakeExcelDataBody13;
                */
                END ELSE BEGIN
                Ded.CALCFIELDS(Ded."Total Amount");
                //IF Ded."Total Amount"<>0 THEN
                //MakeExcelDataBody13;

                //END;

                GenJnlLine.INIT;
                GenJnlLine."Journal Template Name":='GENERALJOU';
                GenJnlLine."Journal Batch Name":='PAYROLL';
                GenJnlLine."Line No.":=LineNo;
                GenJnlLine."Account Type":=Ded."Account Type";
                GenJnlLine."Account No.":=Ded."Account No.";
                GenJnlLine.VALIDATE(GenJnlLine."Account No.");
                GenJnlLine."Posting Date":="Payroll PeriodX"."Pay Date";
                GenJnlLine."Document No.":=DocNumber;
                GenJnlLine.Amount:=Ded."Total Amount";

                GenJnlLine.VALIDATE(GenJnlLine.Amount);


                GenJnlLine.Description:=UPPERCASE("Payroll PeriodX".Name)+' '+
                FORMAT(DATE2DMY("Payroll PeriodX"."Starting Date", 3))+' '+Ded.Description;



                IF GenJnlLine.Amount<>0 THEN
                GenJnlLine.INSERT;

                LineNo:=LineNo+1000;

                END;
                UNTIL Ded.NEXT=0;
                END;

                //MakeExcelDataBody9;


                //Pension and NSSF Company
                Ded.RESET;
                Ded.SETRANGE(Ded."Pay Period Filter","Payroll PeriodX"."Starting Date");
                Ded.SETRANGE(Ded."Pension Scheme",TRUE);
                //Ded.SETRANGE(Ded.Statutory,FALSE);


                IF Ded.FIND('-') THEN BEGIN
                REPEAT

                Ded.CALCFIELDS(Ded."Total Amount Employer");

                GenJnlLine.INIT;
                GenJnlLine."Journal Template Name":='GENERALJOU';
                GenJnlLine."Journal Batch Name":='PAYROLL';
                GenJnlLine."Line No.":=LineNo;
                GenJnlLine."Account Type":=Ded."Account Type";
                GenJnlLine."Account No.":=Ded."Account No.";
                GenJnlLine.VALIDATE(GenJnlLine."Account No.");
                GenJnlLine."Posting Date":="Payroll PeriodX"."Pay Date";
                GenJnlLine."Document No.":=DocNumber;
                GenJnlLine.Amount:=-Ded."Total Amount Employer";

                GenJnlLine.VALIDATE(GenJnlLine.Amount);


                GenJnlLine.Description:=UPPERCASE("Payroll PeriodX".Name)+' '+
                FORMAT(DATE2DMY("Payroll PeriodX"."Starting Date", 3))+' '+Ded.Description+'-COMPANY';



                IF GenJnlLine.Amount<>0 THEN
                GenJnlLine.INSERT;

                LineNo:=LineNo+1000;


                UNTIL Ded.NEXT=0;
                END;






                //gross pay

                /*
                TempDimBuf2.RESET;
                TempDimBuf2.DELETEALL;

                */

                "DimVal-Dep".RESET;
                "DimVal-Dep".SETRANGE("DimVal-Dep"."Dimension Code",'DEPARTMENT');
                IF "DimVal-Dep".FIND('-') THEN BEGIN
                REPEAT




                PostingGroup.RESET;
                IF PostingGroup.FIND('-') THEN BEGIN

                REPEAT
                //gross pay
                BranchGrossPay:=0;
                EarnRec.RESET;
                EarnRec.SETRANGE(EarnRec."Earning Type",EarnRec."Earning Type"::"Normal Earning");
                EarnRec.SETRANGE(EarnRec."Non-Cash Benefit",FALSE);
                EarnRec.SETRANGE(EarnRec."Pay Period Filter","Payroll PeriodX"."Starting Date");
                EarnRec.SETRANGE(EarnRec."Posting Group Filter",PostingGroup.Code);
                //EarnRec.SETRANGE(EarnRec."Region Filter","DimVal-Region".Code);
                //EarnRec.SETRANGE(EarnRec."Country Filter","DimVal-Country".Code);

                EarnRec.SETRANGE(EarnRec."Department Filter","DimVal-Dep".Code);
                //EarnRec.SETRANGE(EarnRec."Projects Filter","DimVal-Project".Code);



                IF EarnRec.FIND('-') THEN BEGIN
                REPEAT
                IF ((EarnRec.Code='E026') OR  (EarnRec.Code='E034')) THEN BEGIN
                //Do Nothing

                END ELSE BEGIN

                EarnRec.CALCFIELDS(EarnRec."Total Amount");
                BranchGrossPay:=BranchGrossPay+EarnRec."Total Amount";
                END;

                UNTIL EarnRec.NEXT=0;
                END;

                //IF BranchGrossPay>0 THEN
                //MakeExcelDataBody10;

                GenJnlLine.INIT;
                GenJnlLine."Journal Template Name":='GENERALJOU';
                GenJnlLine."Journal Batch Name":='PAYROLL';
                GenJnlLine."Line No.":=LineNo;
                GenJnlLine."Account Type":=PostingGroup."Account Type";
                GenJnlLine."Account No.":=PostingGroup."Salary Account";
                GenJnlLine.VALIDATE(GenJnlLine."Account No.");
                GenJnlLine."Posting Date":="Payroll PeriodX"."Pay Date";
                GenJnlLine."Document No.":=DocNumber;
                GenJnlLine.Amount:=BranchGrossPay;

                GenJnlLine.VALIDATE(GenJnlLine.Amount);


                GenJnlLine.Description:=UPPERCASE("Payroll PeriodX".Name)+' '+
                FORMAT(DATE2DMY("Payroll PeriodX"."Starting Date", 3))+' PAYROLL-Gross PaY '+PostingGroup.Description;


                //insert dimension
                TempDimBuf2.RESET;
                TempDimBuf2.DELETEALL;
                //IF TempDimSetEntry0.FINDSET THEN
                  //REPEAT

                   //MESSAGE('%1',TempDimSetEntry0."Dimension Code");
                    TempDimBuf2.INIT;
                    TempDimBuf2."Table ID" := 69009;
                    TempDimBuf2."Entry No." := 0;
                    TempDimBuf2."Dimension Code" := 'DEPARTMENT';
                    TempDimBuf2."Dimension Value Code" := "DimVal-Dep".Code;
                    TempDimBuf2.INSERT;

                 TempDimBuf2.INIT;
                    TempDimBuf2."Table ID" := 69009;
                    TempDimBuf2."Entry No." := 0;
                    TempDimBuf2."Dimension Code" := 'PROJECTS';
                    TempDimBuf2."Dimension Value Code" := 'NON-PROJECT';
                    TempDimBuf2.INSERT;

                 TempDimBuf2.INIT;
                    TempDimBuf2."Table ID" := 69009;
                    TempDimBuf2."Entry No." := 0;
                    TempDimBuf2."Dimension Code" := 'COUNTRY';
                    TempDimBuf2."Dimension Value Code" := 'KE';
                    TempDimBuf2.INSERT;

                    TempDimBuf2.INIT;
                    TempDimBuf2."Table ID" := 69009;
                    TempDimBuf2."Entry No." := 0;
                    TempDimBuf2."Dimension Code" := 'REGION';
                    TempDimBuf2."Dimension Value Code" := 'EA';
                    TempDimBuf2.INSERT;
                    //EXIT;
                // UNTIL TempDimSetEntry0.NEXT = 0;
                TempDimSetEntry.DELETEALL;
                TempDimBuf2.RESET;
                IF TempDimBuf2.FINDSET THEN BEGIN
                  REPEAT
                    DimVal.GET(TempDimBuf2."Dimension Code",TempDimBuf2."Dimension Value Code");
                    TempDimSetEntry."Dimension Code" := TempDimBuf2."Dimension Code";
                    TempDimSetEntry."Dimension Value Code" := TempDimBuf2."Dimension Value Code";
                    TempDimSetEntry."Dimension Value ID" := DimVal."Dimension Value ID";

                    TempDimSetEntry.INSERT(TRUE);
                  UNTIL TempDimBuf2.NEXT = 0;
                  GenJnlLine."Dimension Set ID" := Dmgt.GetDimensionSetID(TempDimSetEntry);
                   //MESSAGE('%1',GenJnlLine."Dimension Set ID" );
                   //EXIT;
                END;



                IF GenJnlLine.Amount<>0 THEN BEGIN
                GenJnlLine.INSERT;

                /*
                JLDim.INIT;
                JLDim."Table ID":=81;
                JLDim.VALIDATE("Table ID");
                JLDim."Journal Template Name":='GENERALJOU';
                JLDim.VALIDATE("Journal Template Name");
                JLDim."Journal Batch Name":='PAYROLL';
                JLDim.VALIDATE("Journal Batch Name");
                JLDim."Journal Line No.":=LineNo;
                JLDim.VALIDATE("Journal Line No.");

                JLDim."Allocation Line No.":=0;
                JLDim.VALIDATE(JLDim."Allocation Line No.");

                JLDim."Dimension Code":='DEPARTMENT';
                JLDim.VALIDATE("Dimension Code");
                JLDim."Dimension Value Code":="DimVal-Dep".Code;
                JLDim.VALIDATE("Dimension Value Code");
                JLDim."New Dimension Value Code":='';
                JLDim.VALIDATE(JLDim."New Dimension Value Code");
                JLDim.INSERT(TRUE);

                JLDim.INIT;
                JLDim."Table ID":=81;
                JLDim.VALIDATE("Table ID");
                JLDim."Journal Template Name":='GENERALJOU';
                JLDim.VALIDATE("Journal Template Name");
                JLDim."Journal Batch Name":='PAYROLL';
                JLDim.VALIDATE("Journal Batch Name");
                JLDim."Journal Line No.":=LineNo;
                JLDim.VALIDATE("Journal Line No.");

                JLDim."Allocation Line No.":=0;
                JLDim.VALIDATE(JLDim."Allocation Line No.");

                JLDim."Dimension Code":='PROJECTS';
                JLDim.VALIDATE("Dimension Code");
                JLDim."Dimension Value Code":='NON-PROJECT';
                //JLDim."Dimension Value Code":="DimVal-Project".Code;
                JLDim.VALIDATE("Dimension Value Code");
                JLDim."New Dimension Value Code":='';
                JLDim.VALIDATE(JLDim."New Dimension Value Code");
                JLDim.INSERT(TRUE);



                JLDim.INIT;
                JLDim."Table ID":=81;
                JLDim.VALIDATE("Table ID");
                JLDim."Journal Template Name":='GENERALJOU';
                JLDim.VALIDATE("Journal Template Name");
                JLDim."Journal Batch Name":='PAYROLL';
                JLDim.VALIDATE("Journal Batch Name");
                JLDim."Journal Line No.":=LineNo;
                JLDim.VALIDATE("Journal Line No.");

                JLDim."Allocation Line No.":=0;
                JLDim.VALIDATE(JLDim."Allocation Line No.");

                JLDim."Dimension Code":='COUNTRY';
                JLDim.VALIDATE("Dimension Code");
                JLDim."Dimension Value Code":='KE';
                //JLDim."Dimension Value Code":="DimVal-Country".Code;

                JLDim.VALIDATE("Dimension Value Code");
                JLDim."New Dimension Value Code":='';
                JLDim.VALIDATE(JLDim."New Dimension Value Code");
                JLDim.INSERT(TRUE);


                JLDim.INIT;
                JLDim."Table ID":=81;
                JLDim.VALIDATE("Table ID");
                JLDim."Journal Template Name":='GENERALJOU';
                JLDim.VALIDATE("Journal Template Name");
                JLDim."Journal Batch Name":='PAYROLL';
                JLDim.VALIDATE("Journal Batch Name");
                JLDim."Journal Line No.":=LineNo;
                JLDim.VALIDATE("Journal Line No.");

                JLDim."Allocation Line No.":=0;
                JLDim.VALIDATE(JLDim."Allocation Line No.");

                JLDim."Dimension Code":='REGION';
                JLDim.VALIDATE("Dimension Code");
                JLDim."Dimension Value Code":='EA';
                //JLDim."Dimension Value Code":="DimVal-Region".Code;

                JLDim.VALIDATE("Dimension Value Code");
                JLDim."New Dimension Value Code":='';
                JLDim.VALIDATE(JLDim."New Dimension Value Code");
                JLDim.INSERT(TRUE);
                */

                END;

                //IF GenJnlLine.Amount<>0 THEN
                //GenJnlLine.INSERT;

                LineNo:=LineNo+1000;



                //employer pension and nssf;



                Ded.RESET;
                Ded.SETRANGE(Ded."Pay Period Filter","Payroll PeriodX"."Starting Date");
                Ded.SETRANGE(Ded."Pension Scheme",TRUE);
                //Ded.SETRANGE(Ded.Statutory,FALSE);
                Ded.SETRANGE(Ded."Posting Group Filter",PostingGroup.Code);
                //Ded.SETRANGE(Ded."Region Filter","DimVal-Region".Code);
                //Ded.SETRANGE(Ded."Country Filter","DimVal-Country".Code);

                Ded.SETRANGE(Ded."Department Filter","DimVal-Dep".Code);
                //Ded.SETRANGE(Ded."Projects Filter","DimVal-Project".Code);



                IF Ded.FIND('-') THEN BEGIN
                REPEAT

                Ded.CALCFIELDS(Ded."Total Amount Employer");

                GenJnlLine.INIT;
                GenJnlLine."Journal Template Name":='GENERALJOU';
                GenJnlLine."Journal Batch Name":='PAYROLL';
                GenJnlLine."Line No.":=LineNo;
                GenJnlLine."Account Type":=GenJnlLine."Account Type"::"G/L Account";
                IF Ded.Code='D003' THEN
                GenJnlLine."Account No.":=PostingGroup."SSF Employer Account"
                ELSE
                GenJnlLine."Account No.":=PostingGroup."Pension Employer Acc";
                //GenJnlLine."Account No.":=Ded."Account No.";
                GenJnlLine.VALIDATE(GenJnlLine."Account No.");
                GenJnlLine."Posting Date":="Payroll PeriodX"."Pay Date";
                GenJnlLine."Document No.":=DocNumber;
                GenJnlLine.Amount:=Ded."Total Amount Employer";

                GenJnlLine.VALIDATE(GenJnlLine.Amount);


                GenJnlLine.Description:=UPPERCASE("Payroll PeriodX".Name)+' '+
                FORMAT(DATE2DMY("Payroll PeriodX"."Starting Date", 3))+' '+Ded.Description+'-COMPANY';



                //insert dimension
                TempDimBuf2.RESET;
                TempDimBuf2.DELETEALL;
                //IF TempDimSetEntry0.FINDSET THEN
                  //REPEAT

                   //MESSAGE('%1',TempDimSetEntry0."Dimension Code");
                    TempDimBuf2.INIT;
                    TempDimBuf2."Table ID" := 69009;
                    TempDimBuf2."Entry No." := 0;
                    TempDimBuf2."Dimension Code" := 'DEPARTMENT';
                    TempDimBuf2."Dimension Value Code" := "DimVal-Dep".Code;
                    TempDimBuf2.INSERT;

                 TempDimBuf2.INIT;
                    TempDimBuf2."Table ID" := 69009;
                    TempDimBuf2."Entry No." := 0;
                    TempDimBuf2."Dimension Code" := 'PROJECTS';
                    TempDimBuf2."Dimension Value Code" := 'NON-PROJECT';
                    TempDimBuf2.INSERT;

                 TempDimBuf2.INIT;
                    TempDimBuf2."Table ID" := 69009;
                    TempDimBuf2."Entry No." := 0;
                    TempDimBuf2."Dimension Code" := 'COUNTRY';
                    TempDimBuf2."Dimension Value Code" := 'KE';
                    TempDimBuf2.INSERT;

                    TempDimBuf2.INIT;
                    TempDimBuf2."Table ID" := 69009;
                    TempDimBuf2."Entry No." := 0;
                    TempDimBuf2."Dimension Code" := 'REGION';
                    TempDimBuf2."Dimension Value Code" := 'EA';
                    TempDimBuf2.INSERT;
                    //EXIT;
                // UNTIL TempDimSetEntry0.NEXT = 0;
                TempDimSetEntry.DELETEALL;
                TempDimBuf2.RESET;
                IF TempDimBuf2.FINDSET THEN BEGIN
                  REPEAT
                    DimVal.GET(TempDimBuf2."Dimension Code",TempDimBuf2."Dimension Value Code");
                    TempDimSetEntry."Dimension Code" := TempDimBuf2."Dimension Code";
                    TempDimSetEntry."Dimension Value Code" := TempDimBuf2."Dimension Value Code";
                    TempDimSetEntry."Dimension Value ID" := DimVal."Dimension Value ID";

                    TempDimSetEntry.INSERT(TRUE);
                  UNTIL TempDimBuf2.NEXT = 0;
                  GenJnlLine."Dimension Set ID" := Dmgt.GetDimensionSetID(TempDimSetEntry);
                   //MESSAGE('%1',GenJnlLine."Dimension Set ID" );
                   //EXIT;
                END;




                IF GenJnlLine.Amount<>0 THEN  BEGIN
                GenJnlLine.INSERT;


                /*

                JLDim.INIT;
                JLDim."Table ID":=81;
                JLDim.VALIDATE("Table ID");
                JLDim."Journal Template Name":='GENERALJOU';
                JLDim.VALIDATE("Journal Template Name");
                JLDim."Journal Batch Name":='PAYROLL';
                JLDim.VALIDATE("Journal Batch Name");
                JLDim."Journal Line No.":=LineNo;
                JLDim.VALIDATE("Journal Line No.");

                JLDim."Allocation Line No.":=0;
                JLDim.VALIDATE(JLDim."Allocation Line No.");

                JLDim."Dimension Code":='DEPARTMENT';
                JLDim.VALIDATE("Dimension Code");
                JLDim."Dimension Value Code":="DimVal-Dep".Code;
                JLDim.VALIDATE("Dimension Value Code");
                JLDim."New Dimension Value Code":='';
                JLDim.VALIDATE(JLDim."New Dimension Value Code");
                JLDim.INSERT(TRUE);


                JLDim.INIT;
                JLDim."Table ID":=81;
                JLDim.VALIDATE("Table ID");
                JLDim."Journal Template Name":='GENERALJOU';
                JLDim.VALIDATE("Journal Template Name");
                JLDim."Journal Batch Name":='PAYROLL';
                JLDim.VALIDATE("Journal Batch Name");
                JLDim."Journal Line No.":=LineNo;
                JLDim.VALIDATE("Journal Line No.");

                JLDim."Allocation Line No.":=0;
                JLDim.VALIDATE(JLDim."Allocation Line No.");

                JLDim."Dimension Code":='PROJECTS';
                JLDim.VALIDATE("Dimension Code");
                JLDim."Dimension Value Code":='NON-PROJECT';
                JLDim.VALIDATE("Dimension Value Code");
                JLDim."New Dimension Value Code":='';
                JLDim.VALIDATE(JLDim."New Dimension Value Code");
                JLDim.INSERT(TRUE);


                JLDim.INIT;
                JLDim."Table ID":=81;
                JLDim.VALIDATE("Table ID");
                JLDim."Journal Template Name":='GENERALJOU';
                JLDim.VALIDATE("Journal Template Name");
                JLDim."Journal Batch Name":='PAYROLL';
                JLDim.VALIDATE("Journal Batch Name");
                JLDim."Journal Line No.":=LineNo;
                JLDim.VALIDATE("Journal Line No.");

                JLDim."Allocation Line No.":=0;
                JLDim.VALIDATE(JLDim."Allocation Line No.");

                JLDim."Dimension Code":='COUNTRY';
                JLDim.VALIDATE("Dimension Code");
                JLDim."Dimension Value Code":='KE';
                //JLDim."Dimension Value Code":="DimVal-Country".Code;

                JLDim.VALIDATE("Dimension Value Code");
                JLDim."New Dimension Value Code":='';
                JLDim.VALIDATE(JLDim."New Dimension Value Code");
                JLDim.INSERT(TRUE);


                JLDim.INIT;
                JLDim."Table ID":=81;
                JLDim.VALIDATE("Table ID");
                JLDim."Journal Template Name":='GENERALJOU';
                JLDim.VALIDATE("Journal Template Name");
                JLDim."Journal Batch Name":='PAYROLL';
                JLDim.VALIDATE("Journal Batch Name");
                JLDim."Journal Line No.":=LineNo;
                JLDim.VALIDATE("Journal Line No.");

                JLDim."Allocation Line No.":=0;
                JLDim.VALIDATE(JLDim."Allocation Line No.");

                JLDim."Dimension Code":='REGION';
                JLDim.VALIDATE("Dimension Code");
                //JLDim."Dimension Value Code":="DimVal-Region".Code;
                JLDim."Dimension Value Code":='EA';

                JLDim.VALIDATE("Dimension Value Code");
                JLDim."New Dimension Value Code":='';
                JLDim.VALIDATE(JLDim."New Dimension Value Code");
                JLDim.INSERT(TRUE);

                */

                END;

                //IF GenJnlLine.Amount<>0 THEN
                //GenJnlLine.INSERT;

                //LineNo:=LineNo+1000;
                LineNo:=LineNo+1000;

                UNTIL Ded.NEXT=0;
                END;









                UNTIL PostingGroup.NEXT=0;
                END;
                /*
                UNTIL "DimVal-Project".NEXT=0;
                END;
                */

                UNTIL "DimVal-Dep".NEXT=0;
                END;

                /*
                UNTIL "DimVal-Country".NEXT=0;
                END;


                UNTIL "DimVal-Region".NEXT=0;
                END;

                 */
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/JournalExport.rdlc';
        }
    }

    var
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        Empl: Record Employee;
        AssMatrix: Record "Assignment Matrix-X";
        AmountX: array[2000] of Decimal;
        Dep: Code[20];
        ProfitCtr: Code[20];
        Branch1: Code[20];
        k: Integer;
        ExcelBuf: Record "Excel Buffer" temporary;
        GrossPay: Decimal;
        NetPay: Decimal;
        HRSetup: Record "Human Resources Setup";
        EarnRec: Record EarningsX;
        Ded: Record DeductionsX;
        Totalded: Decimal;
        PAYE: Decimal;
        NSSF: Decimal;
        "NSSF-Company": Decimal;
        "NSSF-Vol": Decimal;
        NHIF: Decimal;
        "DimVal-Region": Record "Dimension Value";
        "DimVal-Country": Record "Dimension Value";
        "DimVal-Dep": Record "Dimension Value";
        "DimVal-Project": Record "Dimension Value";
        BranchGrossPay: Decimal;
        NSSFCompany: Decimal;
        PensionComp: Decimal;
        DocNumber: Code[20];
        GenJnlLine: Record "Gen. Journal Line";
        LineNo: Integer;
        PostingGroup: Record "Employee Posting GroupX";
        Text002: Label 'PAYROLL JOURNAL';
        Text001: Label 'CIMBRIA';
        TempDimBuf2: Record "Dimension Buffer" temporary;
        TempDimSetEntry: Record "Dimension Set Entry" temporary;
        DimVal: Record "Dimension Value";
        Dmgt: Codeunit DimensionManagement;
        TempDimSetEntry0: Record "Dimension Set Entry" temporary;
}

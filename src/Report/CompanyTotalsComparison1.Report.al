report 99055 "Company Totals Comparison1"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(EarningsX; EarningsX)
        {
            DataItemTableView = sorting(Code) order(ascending) where("Earning Type" = filter(<> "Tax Relief"));
            PrintOnlyIfDetail = false;
            RequestFilterFields = "Pay Period Filter", "Posting Group Filter";
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY,0,4))
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PAGENO)
            {
            }
            column(USERID; USERID)
            {
            }
            column(STRSUBSTNO__PERIOD___1__UPPERCASE_FORMAT_Thismonth_0___month_text___year4_____; STRSUBSTNO('PERIOD: %1',UPPERCASE(FORMAT(Thismonth,0,'<month text> <year4>'))))
            {
            }
            column(EarningFilter; EarningFilter)
            {
            }
            column(EARNINGS_; 'EARNINGS')
            {
            }
            column(STRSUBSTNO___1__UPPERCASE_FORMAT_Thismonth_0___month_text___year4_____; STRSUBSTNO('%1',UPPERCASE(FORMAT(Thismonth,0,'<month text> <year4>'))))
            {
            }
            column(STRSUBSTNO___1__UPPERCASE_FORMAT_Lastmonth_0___month_text___year4_____; STRSUBSTNO('%1',UPPERCASE(FORMAT(Lastmonth,0,'<month text> <year4>'))))
            {
            }
            column(EarningsX_Code; Code)
            {
            }
            column(EarningsX_Description; Description)
            {
            }
            column(ThisMonthVal; ThisMonthVal)
            {
            }
            column(LastMonthVal; LastMonthVal)
            {
            }
            column(ThisMonthVal_LastMonthVal; ThisMonthVal-LastMonthVal)
            {
            }
            column(TOTAL_EARNINGS_; 'TOTAL EARNINGS')
            {
            }
            column(TotalEarnThisMonth; TotalEarnThisMonth)
            {
            }
            column(TotalEarnLastMonth; TotalEarnLastMonth)
            {
            }
            column(TotalEarnThisMonth_TotalEarnLastMonth; TotalEarnThisMonth-TotalEarnLastMonth)
            {
            }
            column(DEDUCTIONS_; 'DEDUCTIONS')
            {
            }
            column(PAYROLL_RECONCILIATIONCaption; PAYROLL_RECONCILIATIONCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(DIFFERENCECaption; DIFFERENCECaptionLbl)
            {
            }

            trigger OnPreDataItem()
            begin
                MakeExcelHeader;
            end;

            trigger OnAfterGetRecord()
            begin

                IF EarningsX."Non-Cash Benefit"=TRUE THEN
                CurrReport.SKIP;


                Earn.RESET;
                Earn.SETRANGE(Earn.Code,EarningsX.Code);
                Earn.SETRANGE(Earn."Pay Period Filter",Thismonth);
                IF EarningsX.GETFILTER(EarningsX."Posting Group Filter")<>'' THEN
                Earn.SETRANGE(Earn."Posting Group Filter",EarningsX.GETFILTER(EarningsX."Posting Group Filter"));
                IF Earn.FINDFIRST THEN
                Earn.CALCFIELDS(Earn."Total Amount");
                ThisMonthVal:=Earn."Total Amount";
                TotalEarnThisMonth:=TotalEarnThisMonth+ThisMonthVal;

                Earn.RESET;
                Earn.SETRANGE(Earn.Code,EarningsX.Code);
                Earn.SETRANGE(Earn."Pay Period Filter",Lastmonth);
                IF EarningsX.GETFILTER(EarningsX."Posting Group Filter")<>'' THEN
                Earn.SETRANGE(Earn."Posting Group Filter",EarningsX.GETFILTER(EarningsX."Posting Group Filter"));
                IF Earn.FINDFIRST THEN
                Earn.CALCFIELDS(Earn."Total Amount");

                LastMonthVal:=Earn."Total Amount";
                TotalEarnLastMonth:=TotalEarnLastMonth+LastMonthVal;

                IF  (ThisMonthVal=0) AND (LastMonthVal=0) THEN
                CurrReport.SKIP;

                MakeExcelDataBody;
            end;

            trigger OnPostDataItem()
            begin
                MakeExcelFooter
            end;
        }
        dataitem(DeductionsX; DeductionsX)
        {
            DataItemTableView = sorting(Code);
            PrintOnlyIfDetail = false;
            column(ThisMonthVal_LastMonthVal_Control1000000009; ThisMonthVal-LastMonthVal)
            {
            }
            column(LastMonthVal_Control1000000012; LastMonthVal)
            {
            }
            column(ThisMonthVal_Control1000000013; ThisMonthVal)
            {
            }
            column(DeductionsX_Description; Description)
            {
            }
            column(DeductionsX_Code; Code)
            {
            }
            column(TOTAL_DEDUCTIONS_; 'TOTAL DEDUCTIONS')
            {
            }
            column(TotalDedThisMonth; TotalDedThisMonth)
            {
            }
            column(TotalDedLastMonth; TotalDedLastMonth)
            {
            }
            column(TotalDedThisMonth_TotalDedLastMonth; TotalDedThisMonth-TotalDedLastMonth)
            {
            }
            column(NET_PAY_; 'NET PAY')
            {
            }
            column(TotalEarnThisMonth_TotalDedThisMonth; TotalEarnThisMonth+TotalDedThisMonth)
            {
            }
            column(TotalEarnLastMonth_TotalDedLastMonth; TotalEarnLastMonth+TotalDedLastMonth)
            {
            }
            column(TotalEarnThisMonth_TotalDedThisMonth__TotalEarnLastMonth_TotalDedLastMonth_; TotalEarnThisMonth+TotalDedThisMonth-(TotalEarnLastMonth+TotalDedLastMonth))
            {
            }

            trigger OnPreDataItem()
            begin
                MakeExcelHeaderDed
            end;

            trigger OnAfterGetRecord()
            begin
                 LastMonthVal:=0;
                ThisMonthVal:=0;
                Ded.RESET;
                Ded.SETRANGE(Ded.Code,DeductionsX.Code);
                Ded.SETRANGE(Ded."Pay Period Filter",Thismonth);
                IF EarningsX.GETFILTER(EarningsX."Posting Group Filter")<>'' THEN
                Ded.SETRANGE(Ded."Posting Group Filter",EarningsX.GETFILTER(EarningsX."Posting Group Filter"));
                IF Ded.FINDFIRST THEN
                Ded.CALCFIELDS(Ded."Total Amount");
                ThisMonthVal:=Ded."Total Amount";
                TotalDedThisMonth:=TotalDedThisMonth+ThisMonthVal;

                Ded.RESET;
                Ded.SETRANGE(Ded.Code,DeductionsX.Code);
                Ded.SETRANGE(Ded."Pay Period Filter",Lastmonth);
                IF EarningsX.GETFILTER(EarningsX."Posting Group Filter")<>'' THEN
                Ded.SETRANGE(Ded."Posting Group Filter",EarningsX.GETFILTER(EarningsX."Posting Group Filter"));
                IF Ded.FINDFIRST THEN
                Ded.CALCFIELDS(Ded."Total Amount");

                LastMonthVal:=Ded."Total Amount";
                TotalDedLastMonth:=TotalDedLastMonth+LastMonthVal;
                IF  (ThisMonthVal=0) AND (LastMonthVal=0) THEN
                CurrReport.SKIP;


                MakeExcelDataBodyDed;
            end;

            trigger OnPostDataItem()
            begin
                MakeExcelFooterDed;
            end;
        }
        dataitem(Employee; Employee)
        {
            PrintOnlyIfDetail = false;
            column(TOTAL_NUMBER_OF_EMPLOYEES_; 'TOTAL NUMBER OF EMPLOYEES')
            {
            }
            column(TotalEmployees; TotalEmployees)
            {
            }
            column(TotalEmployeesLastMonth; TotalEmployeesLastMonth)
            {
            }
            column(TotalEmployees_TotalEmployeesLastMonth; TotalEmployees-TotalEmployeesLastMonth)
            {
            }
            column(Employee_No_; "No.")
            {
            }

            trigger OnPreDataItem()
            begin
                TotalEmployees:=0;
            end;

            trigger OnAfterGetRecord()
            begin

                Assignmat.RESET;
                Assignmat.SETRANGE(Assignmat."Employee No",Employee."No.");
                Assignmat.SETRANGE(Assignmat."Payroll Period",Thismonth);
                Assignmat.SETRANGE(Assignmat."Non-Cash Benefit",FALSE);


                IF EarningsX.GETFILTER(EarningsX."Posting Group Filter")<>'' THEN
                Assignmat.SETRANGE(Assignmat."Posting Group Filter",EarningsX.GETFILTER(EarningsX."Posting Group Filter"));

                IF Assignmat.FIND('-') THEN
                TotalEmployees:=TotalEmployees+1;


                Assignmat.RESET;
                Assignmat.SETRANGE(Assignmat."Employee No",Employee."No.");
                Assignmat.SETRANGE(Assignmat."Payroll Period",Lastmonth);
                Assignmat.SETRANGE(Assignmat."Non-Cash Benefit",FALSE);
                IF EarningsX.GETFILTER(EarningsX."Posting Group Filter")<>'' THEN
                Assignmat.SETRANGE(Assignmat."Posting Group Filter",EarningsX.GETFILTER(EarningsX."Posting Group Filter"));

                IF Assignmat.FIND('-') THEN
                TotalEmployeesLastMonth:=TotalEmployeesLastMonth+1;


                 /*
                Assignmat.RESET;
                Assignmat.SETRANGE(Assignmat."Employee No",Employee."No.");
                Assignmat.SETRANGE(Assignmat."Payroll Period",Lastmonth);
                IF Assignmat.FIND('+') THEN
                //FoundLastmonth:=TRUE;


                Employee.SETRANGE(Employee."Pay Period Filter",Thismonth);
                Employee.CALCFIELDS(Employee."Total Allowances1");

                IF Employee."Total Allowances1">0 THEN
                TotalEmployees:=TotalEmployees+1;
                */
            end;

            trigger OnPostDataItem()
            begin
                MakeExcelFooterEmp;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/CompanyTotalsComparison1.rdlc';
        }
    }

    var
        EmpName: Text[230];
        Emp: Record Employee;
        Assignmat: Record "Assignment Matrix-X";
        Thismonth: Date;
        Lastmonth: Date;
        LastMonthVal: Decimal;
        Difference: Decimal;
        Earn: Record EarningsX;
        ThisMonthVal: Decimal;
        TotalEarnThisMonth: Decimal;
        TotalDedThisMonth: Decimal;
        TotalEarnLastMonth: Decimal;
        TotalDedLastMonth: Decimal;
        Ded: Record DeductionsX;
        EarningFilter: Text[200];
        TotalEmployees: Integer;
        TotalEmployeesLastMonth: Integer;
        PAYROLL_RECONCILIATIONCaptionLbl: Label 'PAYROLL RECONCILIATION';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        DIFFERENCECaptionLbl: Label 'DIFFERENCE';
        ExcelBuf: Record "Excel Buffer" temporary;
        Text002: Label 'PAYROLL RECONCILIATION';
        Text001: Label 'KKSL';
        MASTER_ROLLCaptionLbl: Label 'MASTER ROLL';

    procedure CreateExcelbook()
    begin
        /*
        ExcelBuf.CreateBook;
        ExcelBuf.CreateSheet(Text002,Text001,COMPANYNAME,USERID);
        ExcelBuf.GiveUserControl;
        ERROR('');

        */

        //ExcelBuf.CreateBookAndOpenExcel(Text002,Text001,COMPANYNAME,USERID);
        //ERROR('');
    end;

    procedure MakeExcelDataBody()
    var
        BlankFiller: Text[250];
    begin
        BlankFiller := PADSTR(' ',MAXSTRLEN(BlankFiller),' ');

        ExcelBuf.NewRow;
        ExcelBuf.AddColumn(EarningsX.Code,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(EarningsX.Description,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(ThisMonthVal,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn(LastMonthVal,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn(ThisMonthVal-LastMonthVal,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Number);
    end;

    procedure MakeExcelHeader()
    var
        BlankFiller: Text[250];
    begin
        BlankFiller := PADSTR(' ',MAXSTRLEN(BlankFiller),' ');
        ExcelBuf.NewRow;

        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        //ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(UPPERCASE(COMPANYNAME),FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);

        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        //ExcelBuf.AddColumn('PERIOD: '+UPPERCASE(FORMAT(DateSpecified,0,'<month text> <year4>')),FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);

        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        //ExcelBuf.AddColumn('POSTING GROUP: '+Employee.GETFILTER(Employee."Posting Group"),FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);


        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        //ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('GENERATED ON: '+FORMAT(CURRENTDATETIME),FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);

        ExcelBuf.NewRow;
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('EARNINGS',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(STRSUBSTNO('%1',UPPERCASE(FORMAT(Thismonth,0,'<month text> <year4>'))),FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(STRSUBSTNO('%1',UPPERCASE(FORMAT(Lastmonth,0,'<month text> <year4>'))),FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('DIFFERENCE',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
    end;

    procedure MakeExcelFooter()
    var
        BlankFiller: Text[250];
    begin
        BlankFiller := PADSTR(' ',MAXSTRLEN(BlankFiller),' ');

        /*

        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn(TotalNet,FALSE,'',FALSE,FALSE,FALSE,'');

        */


        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('TOTAL EARNINGS',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(TotalEarnThisMonth,FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn(TotalEarnLastMonth,FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn(TotalEarnThisMonth-TotalEarnLastMonth,FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Number);
    end;

    procedure MakeExcelDataBodyDed()
    var
        BlankFiller: Text[250];
    begin
        BlankFiller := PADSTR(' ',MAXSTRLEN(BlankFiller),' ');


        ExcelBuf.NewRow;
        ExcelBuf.AddColumn(DeductionsX.Code,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(DeductionsX.Description,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(ThisMonthVal,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn(LastMonthVal,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn(ThisMonthVal-LastMonthVal,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Number);
    end;

    procedure MakeExcelHeaderDed()
    var
        BlankFiller: Text[250];
    begin
        ExcelBuf.NewRow;
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('DEDUCTIONS',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        //ExcelBuf.AddColumn(STRSUBSTNO('%1',UPPERCASE(FORMAT(Thismonth,0,'<month text> <year4>'))),FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        //ExcelBuf.AddColumn(STRSUBSTNO('%1',UPPERCASE(FORMAT(Lastmonth,0,'<month text> <year4>'))),FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        //ExcelBuf.AddColumn('DIFFERENCE',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
    end;

    procedure MakeExcelFooterDed()
    var
        BlankFiller: Text[250];
    begin
        BlankFiller := PADSTR(' ',MAXSTRLEN(BlankFiller),' ');

        /*

        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn(TotalNet,FALSE,'',FALSE,FALSE,FALSE,'');

        */


        ExcelBuf.NewRow;

        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('TOTAL DEDUCTIONS',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(TotalDedThisMonth,FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn(TotalDedLastMonth,FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn(TotalDedThisMonth-TotalDedLastMonth,FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Number);


        ExcelBuf.NewRow;
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('NET PAY',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(TotalEarnThisMonth+TotalDedThisMonth,FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn(TotalEarnLastMonth+TotalDedLastMonth,FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn(TotalEarnThisMonth+TotalDedThisMonth-(TotalEarnLastMonth+TotalDedLastMonth),FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Number);
    end;

    procedure MakeExcelFooterEmp()
    var
        BlankFiller: Text[250];
    begin
        BlankFiller := PADSTR(' ',MAXSTRLEN(BlankFiller),' ');

        /*

        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn(TotalNet,FALSE,'',FALSE,FALSE,FALSE,'');

        */
        ExcelBuf.NewRow;
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('TOTAL NUMBER OF EMPLOYEES',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(TotalEmployees,FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn(TotalEmployeesLastMonth,FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn(TotalEmployees-TotalEmployeesLastMonth,FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Number);
    end;

    trigger OnPreReport()
    begin
         Thismonth:=EarningsX.GETRANGEMIN(EarningsX."Pay Period Filter");
         Lastmonth:=CALCDATE('-1M',Thismonth);
          EarningFilter:=EarningsX.GETFILTERS;

        /*
        IF UserRole.GET(USERID,'PAYROLLVIEW',' ')=FALSE THEN
        ERROR('You do not have permissions to view this form');
        */
    end;

    trigger OnPostReport()
    begin
        CreateExcelbook;
    end;
}

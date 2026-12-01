report 69084 "Detailed E/D Report"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("Assignment Matrix-X"; "Assignment Matrix-X")
        {
            DataItemTableView = sorting(Type, Code);
            RequestFilterHeading = 'Detailed Earnings and Deductions';
            RequestFilterFields = "Payroll Period", Type, Code, "Posting Group Filter";
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY,0,4))
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(USERID; USERID)
            {
            }
            column(UPPERCASE_FORMAT_DateSpecified_0___month_text___year4____; UPPERCASE(FORMAT(DateSpecified,0,'<month text> <year4>')))
            {
            }
            column(CurrReport_PAGENO; CurrReport.PAGENO)
            {
            }
            column(ReportCaption; ReportCaption)
            {
            }
            column(GroupHeader; GroupHeader)
            {
            }
            column(Assignment_Matrix_X_Code; Code)
            {
            }
            column(Assignment_Matrix_X__Employee_No_; "Employee No")
            {
            }
            column(Name; Name)
            {
            }
            column(ABS_Amount_; ABS(Amount))
            {
            }
            column(Assignment_Matrix_X__Employer_Amount_; "Employer Amount")
            {
            }
            column(GroupHeader______Total_; GroupHeader + '  Total')
            {
            }
            column(ABS_Amount__Control20; ABS(Amount))
            {
            }
            column(Assignment_Matrix_X__Employer_Amount__Control1000000002; "Employer Amount")
            {
            }
            column(Page_Caption; Page_CaptionLbl)
            {
            }
            column(PERIODCaption; PERIODCaptionLbl)
            {
            }
            column(UserCaption; UserCaptionLbl)
            {
            }
            column(No_Caption; No_CaptionLbl)
            {
            }
            column(NameCaption; NameCaptionLbl)
            {
            }
            column(AmountCaption; AmountCaptionLbl)
            {
            }
            column(Assignment_Matrix_X__Employer_Amount_Caption; FIELDCAPTION("Employer Amount"))
            {
            }
            column(Assignment_Matrix_X_Type; Type)
            {
            }
            column(Assignment_Matrix_X_Payroll_Period; "Payroll Period")
            {
            }
            column(Assignment_Matrix_X_Reference_No; "Reference No")
            {
            }

            trigger OnPreDataItem()
            begin
                LastFieldNo := FIELDNO(Code);
                TotalCum:=0;
                CurrReport.CREATETOTALS(Cumulative);
                 MakeExcelHeader;
            end;

            trigger OnAfterGetRecord()
            begin
                // IF ("Assignment Matrix-X".Amount =0) AND ("Assignment Matrix-X"."Outstanding Amount" =0) THEN
                // CurrReport.SKIP;

                 IF Emp.GET("Employee No") THEN BEGIN
                 Name:=Emp."First Name"+ ' '+Emp."Middle Name"+' '+Emp."Last Name";
                IDNo:=Emp."ID Number";
                END;

                 IF "Assignment Matrix-X".Type="Assignment Matrix-X".Type::Payment THEN
                 BEGIN
                 IF Payment.GET("Assignment Matrix-X".Code) THEN
                 BEGIN
                 GroupHeader:= Payment.Description;
                 Payment.SETRANGE(Payment."Employee Filter","Employee No");
                 Payment.CALCFIELDS(Payment."Total Amount");
                 Cumulative:=Payment."Total Amount";
                 END;
                 END;

                 IF "Assignment Matrix-X".Type="Assignment Matrix-X".Type::Deduction THEN
                 BEGIN
                 IF Deduction.GET("Assignment Matrix-X".Code) THEN
                 BEGIN
                 GroupHeader:=Deduction.Description;
                 Deduction.SETRANGE(Deduction."Employee Filter","Assignment Matrix-X"."Employee No");
                 Deduction.CALCFIELDS(Deduction."Total Amount");
                 Cumulative:=Deduction."Total Amount";
                 END;

                 END;
                 CodeHolder:="Assignment Matrix-X".Code;
                TotalEmployee:=TotalEmployee+"Assignment Matrix-X".Amount;
                TotalEmployer:=TotalEmployer+"Assignment Matrix-X"."Employer Amount";
                TotalBalance:=TotalBalance+"Assignment Matrix-X"."Closing Balance";
                Counter:=Counter+1;
                IF PrintToExcel=TRUE THEN
                  MakeExcelDataBody;
            end;

            trigger OnPostDataItem()
            begin

                IF PrintToExcel=TRUE THEN BEGIN
                MakeExcelFooter;
                CreateExcelbook;
                END;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(Content)
            {
                group(Control1000000000)
                {
                    Caption = 'Options';
                    field(PrintToExcel; PrintToExcel)
                    {
                        Caption = 'Print To Excel';
                    }
                }
            }
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/DetailedEDReport.rdlc';
        }
    }

    var
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        TotalFor: Label 'Total for ';
        Emp: Record Employee;
        Name: Text[50];
        Payment: Record EarningsX;
        Deduction: Record DeductionsX;
        TypeFilter: Text[80];
        GroupHeader: Text[80];
        PayPeriod: Record "Payroll PeriodX";
        PayPeriodText: Text[80];
        ReportCaption: Text[80];
        DateSpecified: Date;
        PdCode: Code[10];
        Cumulative: Decimal;
        TotalCum: Decimal;
        CodeHolder: Code[10];
        GetGroup: Codeunit Payroll1;
        GroupCode: Code[20];
        CUser: Code[20];
        ExcelBuf: Record "Excel Buffer" temporary;
        Text002: Label 'DEDUCTION';
        Text001: Label 'KS';
        Counter: Decimal;
        TotalEmployee: Decimal;
        TotalEmployer: Decimal;
        TotalBalance: Decimal;
        PrintToExcel: Boolean;
        Page_CaptionLbl: Label 'Page ';
        PERIODCaptionLbl: Label 'PERIOD';
        UserCaptionLbl: Label 'User';
        No_CaptionLbl: Label 'No.';
        NameCaptionLbl: Label 'Name';
        AmountCaptionLbl: Label 'Amount';
        IDNo: Code[20];

    procedure GetPayperiod()
    begin
        PayPeriod.SETRANGE(PayPeriod.Closed,FALSE);
        IF PayPeriod.FIND('-') THEN
        PayPeriodText:=PayPeriod.Name;
    end;

    procedure CreateExcelbook()
    begin
        /*
        ExcelBuf.CreateBook;
        ExcelBuf.CreateSheet(Text002,Text001,COMPANYNAME,USERID);
        ExcelBuf.GiveUserControl;
        ERROR('');
        */

        ExcelBuf.CreateBookAndOpenExcel('Earn/Ded',Text002,Text001,COMPANYNAME,USERID);
        ERROR('');
    end;

    procedure MakeExcelDataBody()
    var
        BlankFiller: Text[250];
    begin

        BlankFiller := PADSTR(' ',MAXSTRLEN(BlankFiller),' ');

        ExcelBuf.NewRow;
        //ExcelBuf.AddColumn(counter,FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn(Emp."No.",FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        //ExcelBuf.AddColumn(Employee."Last Name",FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn(Name,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(IDNo,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn("Assignment Matrix-X".Code,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn("Assignment Matrix-X".Description,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        //ExcelBuf.AddColumn(NhifNo,FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn(ABS("Assignment Matrix-X".Amount),FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(ABS("Assignment Matrix-X"."Employer Amount"),FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(ABS("Assignment Matrix-X"."Closing Balance"),FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
    end;

    procedure MakeExcelHeader()
    var
        BlankFiller: Text[250];
    begin


        BlankFiller := PADSTR(' ',MAXSTRLEN(BlankFiller),' ');
        //ExcelBuf.NewRow;
        //ExcelBuf.AddColumn('EMPLOYER CODE: 16437',FALSE,'',TRUE,FALSE,FALSE,'@');
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('EMPLOYER NAME:'+UPPERCASE(COMPANYNAME),FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('DEDUCTION:'+
        UPPERCASE(FORMAT(DateSpecified,0,'<month text> <year4>')),FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow;
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('PAYROLL NO',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('EMPLOYEE NAME',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('ID NUMBER',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('CODE',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('DESCRIPTION',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        //ExcelBuf.AddColumn('FIRST NAMES',FALSE,'',TRUE,FALSE,FALSE,'@');
        //ExcelBuf.AddColumn('I.D NO',FALSE,'',TRUE,FALSE,FALSE,'@');
        //ExcelBuf.AddColumn('N.H.I.F NO.',FALSE,'',TRUE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('AMOUNT',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('COMPANY',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('BALANCE',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        //ExcelBuf.NewRow;
    end;

    procedure MakeExcelFooter()
    var
        BlankFiller: Text[250];
    begin

        BlankFiller := PADSTR(' ',MAXSTRLEN(BlankFiller),' ');

        //ExcelBuf.NewRow;
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        //ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('Employees :'+FORMAT(Counter),FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);

        ExcelBuf.AddColumn(ABS(TotalEmployee),FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        //ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        //ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(TotalEmployer,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        //ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn(TotalBalance,FALSE,'',FALSE,FALSE,FALSE,'',ExcelBuf."Cell Type"::Text);
    end;

    trigger OnPreReport()
    begin
         ReportCaption:='';
         TypeFilter:="Assignment Matrix-X".GETFILTER("Assignment Matrix-X".Type);

         IF TypeFilter='Payment' THEN
         ReportCaption:='ALLOWANCES REPORT';
         IF TypeFilter='Deduction' THEN
         ReportCaption:='DEDUCTIONS REPORT';
         IF TypeFilter='' THEN
         ReportCaption:='ALLOWANCES AND DEDUCTIONS';
         IF TypeFilter='Saving Scheme' THEN
         ReportCaption:='DEDUCTIONS REPORT';

         DateSpecified:="Assignment Matrix-X".GETRANGEMIN("Assignment Matrix-X"."Payroll Period");
         IF PayPeriod.GET(DateSpecified) THEN
         PayPeriodText:=PayPeriod.Name;
         /*
        IF UserRole.GET(USERID,'PAYROLLVIEW',' ')=FALSE THEN
        ERROR('You do not have permissions to view this form');

        */
    end;
}

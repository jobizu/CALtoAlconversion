report 69031 "NSSF Reporting"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("Assignment Matrix-X"; "Assignment Matrix-X")
        {
            DataItemTableView = sorting("Employee No", Type, Code, "Payroll Period", "Reference No") order(ascending) where(Type = const(Deduction));
            RequestFilterHeading = 'NSSF';
            RequestFilterFields = "Payroll Period", Code, "Payroll Grouping";
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY,0,4))
            {
            }
            column(NATIONAL_SOCIAL_SECURITY_FUND__; 'NATIONAL SOCIAL SECURITY FUND ')
            {
            }
            column(CurrReport_PAGENO; CurrReport.PAGENO)
            {
            }
            column(USERID; USERID)
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(CoNssf; CoNssf)
            {
            }
            column(UPPERCASE_FORMAT_DateSpecified_0___Month_Text___year4____; UPPERCASE(FORMAT(DateSpecified,0,'<Month Text> <year4>')))
            {
            }
            column(NATIONAL_SOCIAL_SECURITY_FUND___Control28; 'NATIONAL SOCIAL SECURITY FUND ')
            {
            }
            column(P_O__BOX_30599__; 'P.O. BOX 30599 ')
            {
            }
            column(NAIROBI__; 'NAIROBI ')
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
            column(ABS__Employer_Amount___; ABS("Employer Amount" ))
            {
            }
            column(Emp__Social_Security_No__; Emp."NSSF No.")
            {
            }
            column(ABS__Employer_Amount____ABS_Amount_; ABS("Employer Amount" )+ABS(Amount))
            {
            }
            column(EmployeeTotal; EmployeeTotal)
            {
            }
            column(EmployerTotal; EmployerTotal)
            {
            }
            column(SumTotal; SumTotal)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(COMPANY_NSSF_No_Caption; COMPANY_NSSF_No_CaptionLbl)
            {
            }
            column(UserCaption; UserCaptionLbl)
            {
            }
            column(CONTRIBUTIONS_RETURN_FORMCaption; CONTRIBUTIONS_RETURN_FORMCaptionLbl)
            {
            }
            column(PERIODCaption; PERIODCaptionLbl)
            {
            }
            column(No_Caption; No_CaptionLbl)
            {
            }
            column(NameCaption; NameCaptionLbl)
            {
            }
            column(Total_AmountCaption; Total_AmountCaptionLbl)
            {
            }
            column(Employer_AmountCaption; Employer_AmountCaptionLbl)
            {
            }
            column(Employee_AmountCaption; Employee_AmountCaptionLbl)
            {
            }
            column(NSSF_No_Caption; NSSF_No_CaptionLbl)
            {
            }
            column(TotalCaption; TotalCaptionLbl)
            {
            }
            column(Certified_correct_by_Company_Authorised_Officer_Caption; Certified_correct_by_Company_Authorised_Officer_CaptionLbl)
            {
            }
            column(NAME_________________________________________________________________________Caption; NAME_________________________________________________________________________CaptionLbl)
            {
            }
            column(SIGNATURE___________________________________________________________Caption; SIGNATURE___________________________________________________________CaptionLbl)
            {
            }
            column(DESIGNATION____________________________________________________________Caption; DESIGNATION____________________________________________________________CaptionLbl)
            {
            }
            column(DATE_____________________________________________________________________Caption; DATE_____________________________________________________________________CaptionLbl)
            {
            }
            column(Assignment_Matrix_X_Type; Type)
            {
            }
            column(Assignment_Matrix_X_Code; Code)
            {
            }
            column(Assignment_Matrix_X_Payroll_Period; "Payroll Period")
            {
            }
            column(Assignment_Matrix_X_Reference_No; "Reference No")
            {
            }
            column(Picture_CompanyInformation; CompRec.Picture)
            {
            }

            trigger OnPreDataItem()
            begin
                LastFieldNo := FIELDNO(Code);
                //"Assignment Matrix-X".SETRANGE("Assignment Matrix-X".Retirement,TRUE);
                "Assignment Matrix-X".SETRANGE("Assignment Matrix-X".Type,"Assignment Matrix-X".Type::Deduction);
                 MakeExcelHeader;
            end;

            trigger OnAfterGetRecord()
            begin
                 Voluntary:=0;//476390
                 EmpTotal:=0;

                IF Emp.GET("Employee No") THEN
                BEGIN
                 Name:=Emp."First Name"+ ' '+Emp."Middle Name"+' '+Emp."Last Name";
                 Id:=Emp."ID Number";
                 Emp.SETRANGE(Emp."Pay Period Filter","Assignment Matrix-X"."Payroll Period");
                 Emp.CALCFIELDS(Emp."Cumm. Basic Pay");
                 IF BeginDate=DateSpecified THEN
                  BasicPay:=Emp."Basic Pay"
                 ELSE
                  BasicPay:=Emp."Cumm. Basic Pay";
                SSFNo:=Emp."Social Security No.";
                END;
                IF "Assignment Matrix-X".Type="Assignment Matrix-X".Type::Payment THEN BEGIN
                IF Payment.GET("Assignment Matrix-X".Code) THEN
                GroupHeader:=Payment.Description;
                END;

                IF "Assignment Matrix-X".Type="Assignment Matrix-X".Type::Deduction THEN BEGIN
                IF Deduction.GET("Assignment Matrix-X".Code) THEN
                GroupHeader:=Deduction.Description;
                END;
                 TotalBasic:=TotalBasic+BasicPay;
                 EmployerTotal:=EmployerTotal+ABS("Assignment Matrix-X"."Employer Amount");
                 EmployeeTotal:=EmployeeTotal+ABS("Assignment Matrix-X".Amount);

                //Employee No,Type,Code,Payroll Period,Reference No

                IF AssMatrix.GET("Assignment Matrix-X"."Employee No","Assignment Matrix-X".Type::Deduction,'D031',
                "Assignment Matrix-X"."Payroll Period") THEN BEGIN
                Voluntary:=ABS(AssMatrix.Amount);
                TotalVoluntary:=TotalVoluntary+Voluntary;
                END;

                EmpTotal:=ABS("Assignment Matrix-X"."Employer Amount")+ABS("Assignment Matrix-X".Amount)+Voluntary;
                 SumTotal:=SumTotal+ABS("Assignment Matrix-X"."Employer Amount")+ABS("Assignment Matrix-X".Amount)+Voluntary;

                Counter:=Counter+1;
                 IF PrintToExcel THEN
                MakeExcelDataBody;

                IF Counter>1 THEN
                  CLEAR(CompRec.Picture);
            end;

            trigger OnPostDataItem()
            begin
                 IF PrintToExcel THEN BEGIN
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
                group(Control1000000001)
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
            LayoutFile = './src/Report/Layouts/NSSFReporting.rdlc';
        }
    }

    var
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        TotalFor: Label 'Total for ';
        Emp: Record Employee;
        Name: Text[250];
        Payment: Record EarningsX;
        Deduction: Record DeductionsX;
        TypeFilter: Text[30];
        GroupHeader: Text[30];
        BasicPay: Decimal;
        SSFNo: Code[30];
        TotalBasic: Decimal;
        PayPeriod: Record "Payroll PeriodX";
        PayPeriodText: Text[30];
        Title: Text[30];
        DateSpecified: Date;
        BeginDate: Date;
        CompRec: Record "Company Information";
        CoNssf: Text[30];
        SumTotal: Decimal;
        EmployeeTotal: Decimal;
        EmployerTotal: Decimal;
        GetGroup: Codeunit Payroll3;
        GroupCode: Code[20];
        CUser: Code[20];
        nssfcode: Code[10];
        ExcelBuf: Record "Excel Buffer" temporary;
        Text002: Label 'NSSF';
        Text001: Label 'KS';
        Id: Code[20];
        Counter: Integer;
        AssMatrix: Record "Assignment Matrix-X";
        Voluntary: Decimal;
        TotalVoluntary: Decimal;
        EmpTotal: Decimal;
        PrintToExcel: Boolean;
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        COMPANY_NSSF_No_CaptionLbl: Label 'COMPANY NSSF No.';
        UserCaptionLbl: Label 'User';
        CONTRIBUTIONS_RETURN_FORMCaptionLbl: Label 'CONTRIBUTIONS RETURN FORM';
        PERIODCaptionLbl: Label 'PERIOD';
        No_CaptionLbl: Label 'No.';
        NameCaptionLbl: Label 'Name';
        Total_AmountCaptionLbl: Label 'Total Amount';
        Employer_AmountCaptionLbl: Label 'Employer Amount';
        Employee_AmountCaptionLbl: Label 'Employee Amount';
        NSSF_No_CaptionLbl: Label 'NSSF No.';
        TotalCaptionLbl: Label 'Total';
        Certified_correct_by_Company_Authorised_Officer_CaptionLbl: Label 'Certified correct by Company Authorised Officer ';
        NAME_________________________________________________________________________CaptionLbl: Label 'NAME  .......................................................................';
        SIGNATURE___________________________________________________________CaptionLbl: Label 'SIGNATURE ..........................................................';
        DESIGNATION____________________________________________________________CaptionLbl: Label 'DESIGNATION ...........................................................';
        DATE_____________________________________________________________________CaptionLbl: Label 'DATE ....................................................................';
        Text003: Label 'NSSF';

    procedure GetPayPeriod()
    begin
        PayPeriod.SETRANGE(PayPeriod.Closed,FALSE);
          IF PayPeriod.FIND('-') THEN
             BeginDate:=PayPeriod."Starting Date";
    end;

    procedure PayrollRounding(var Amount: Decimal) PayrollRounding: Decimal
    var
        HRsetup: Record "Human Resources Setup";
    begin

          HRsetup.GET;
          IF HRsetup."Payroll Rounding Precision"=0 THEN
             ERROR('You must specify the rounding precision under HR setup');

        IF HRsetup."Payroll Rounding Type"=HRsetup."Payroll Rounding Type"::Nearest THEN
          PayrollRounding:=ROUND(Amount,HRsetup."Payroll Rounding Precision",'=');

        IF HRsetup."Payroll Rounding Type"=HRsetup."Payroll Rounding Type"::Up THEN
          PayrollRounding:=ROUND(Amount,HRsetup."Payroll Rounding Precision",'>');

        IF HRsetup."Payroll Rounding Type"=HRsetup."Payroll Rounding Type"::Down THEN
          PayrollRounding:=ROUND(Amount,HRsetup."Payroll Rounding Precision",'<');
    end;

    procedure CreateExcelbook()
    begin
        /*
        ExcelBuf.CreateBook;
        ExcelBuf.CreateSheet(Text002,Text001,COMPANYNAME,USERID);
        ExcelBuf.GiveUserControl;
        ERROR('');

        */

        //ExcelBuf.CreateBookAndOpenExcel(Text003,Text002,Text001,COMPANYNAME,USERID);
        //ERROR('');
        //ExcelBuf.CreateBookAndOpenExcel(Text002,Text001,COMPANYNAME,USERID);
        ExcelBuf.CreateBookAndOpenExcel('C:\Payroll\MASTER ROLL.xlsx',Text002,Text001,COMPANYNAME,USERID);
        //ERROR('');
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
        ExcelBuf.AddColumn(Name,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(SSFNo,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(ABS("Assignment Matrix-X".Amount)+ABS("Assignment Matrix-X"."Employer Amount"),FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(Voluntary,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(EmpTotal,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);


        ExcelBuf.AddColumn(Id,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        //ExcelBuf.AddColumn('CONTRIBUTIONS',FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        //ExcelBuf.AddColumn(ABS("Assignment Matrix-X".Amount),FALSE,'',FALSE,FALSE,FALSE,'@');
    end;

    procedure MakeExcelHeader()
    var
        BlankFiller: Text[250];
    begin


        BlankFiller := PADSTR(' ',MAXSTRLEN(BlankFiller),' ');
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('NSSF CONTRIBUTIONS',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);

        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('EMPLOYER NUMBER',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('319686',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow;
        //ExcelBuf.AddColumn('EMPLOYER NAME:'+UPPERCASE(COMPANYNAME),FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);

        ExcelBuf.AddColumn('EMPLOYER NAME',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('NATIONAL WATER CONSERVATION & PIPELINE CORPORATION',FALSE,'',TRUE,FALSE,FALSE,'',ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow;
        //ExcelBuf.AddColumn('MONTH OF CONTRIBUTION:'+UPPERCASE(FORMAT(DateSpecified,0,'<month text> <year4>')),FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Contributions Period',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(UPPERCASE(FORMAT(DateSpecified,0,'<month text> <year4>')),FALSE,'',TRUE,FALSE,FALSE,'',ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow;
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('PAYROLL NO',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('EMPLOYEE''S NAME',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('NSSF NO',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('STD AMT',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('VOL AMT',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('TOT AMT',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('I.D NO',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        //ExcelBuf.AddColumn('REMARKS',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
    end;

    procedure MakeExcelFooter()
    var
        BlankFiller: Text[250];
    begin


        BlankFiller := PADSTR(' ',MAXSTRLEN(BlankFiller),' ');

        ExcelBuf.NewRow;
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Employees :'+FORMAT(Counter),FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(EmployeeTotal+EmployerTotal,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);

        ExcelBuf.AddColumn(TotalVoluntary,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(EmployeeTotal+EmployerTotal+TotalVoluntary,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        //ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        //ExcelBuf.AddColumn(SumTotal,FALSE,'',FALSE,FALSE,FALSE,'');
    end;

    trigger OnPreReport()
    begin

        CompRec.GET;
        CompRec.CALCFIELDS(Picture);
        //CoNssf:=CompRec."Revenue Authority Name";
        GetPayPeriod;
        DateSpecified:="Assignment Matrix-X".GETRANGEMIN("Assignment Matrix-X"."Payroll Period");
        IF PayPeriod.GET(DateSpecified) THEN
        PayPeriodText:=PayPeriod.Name;
        nssfcode:="Assignment Matrix-X".GETRANGEMIN("Assignment Matrix-X".Code);
    end;
}

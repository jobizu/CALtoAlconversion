report 69062 "Summar Gratuity Balances"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("Assignment Matrix-X"; "Assignment Matrix-X")
        {
            DataItemTableView = sorting("Employee No", Type, Code, "Payroll Period", "Reference No") where(Type = const(Payment));
            RequestFilterHeading = 'GRPY';
            RequestFilterFields = "Payroll Period", Code, "Payroll Grouping";
            CalcFields = "Total Amount";
            column(CurrReport_PAGENO; CurrReport.PAGENO)
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(UPPERCASE_FORMAT_DateSpecified_0___Month_Text___year4____; UPPERCASE(FORMAT(DateSpecified,0,'<Month Text> <year4>')))
            {
            }
            column(EmployerNHIFNo; EmployerNHIFNo)
            {
            }
            column(Address; Address)
            {
            }
            column(Tel; Tel)
            {
            }
            column(CompPINNo; CompPINNo)
            {
            }
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY,0,4))
            {
            }
            column(CurrReport_PAGENO_Control42; CurrReport.PAGENO)
            {
            }
            column(USERID; USERID)
            {
            }
            column(COMPANYNAME_Control1000000006; COMPANYNAME)
            {
            }
            column(EmployerNHIFNo_Control1000000007; EmployerNHIFNo)
            {
            }
            column(UPPERCASE_FORMAT_DateSpecified_0___Month_Text___year4_____Control1000000009; UPPERCASE(FORMAT(DateSpecified,0,'<Month Text> <year4>')))
            {
            }
            column(ABS__Assignment_Matrix_X__Amount_; ABS("Assignment Matrix-X".Amount))
            {
            }
            column(Emp__NHIF_No__; Emp."N.H.I.F No")
            {
            }
            column(FirstName_____Emp__Middle_Name______LastName; FirstName+' '+Emp."Middle Name"+' '+LastName)
            {
            }
            column(Assignment_Matrix_X__Assignment_Matrix_X___Employee_No_; "Assignment Matrix-X"."Employee No")
            {
            }
            column(YEAR; YEAR)
            {
            }
            column(Emp__ID_Number_; Emp."ID Number")
            {
            }
            column(TotalAmount; TotalAmount)
            {
            }
            column(Counter; Counter)
            {
            }
            column(AmountCaption; AmountCaptionLbl)
            {
            }
            column(ID_PassportCaption; ID_PassportCaptionLbl)
            {
            }
            column(Date_of_BirthCaption; Date_of_BirthCaptionLbl)
            {
            }
            column(PageCaption; PageCaptionLbl)
            {
            }
            column(NHIF_No_Caption; NHIF_No_CaptionLbl)
            {
            }
            column(MONTHLY_PAYROLL__BY_PRODUCT__RETURNS_TO_NHIFCaption; MONTHLY_PAYROLL__BY_PRODUCT__RETURNS_TO_NHIFCaptionLbl)
            {
            }
            column(Name_of_EmployeeCaption; Name_of_EmployeeCaptionLbl)
            {
            }
            column(EMPLOYER_NOCaption; EMPLOYER_NOCaptionLbl)
            {
            }
            column(Payroll_No_Caption; Payroll_No_CaptionLbl)
            {
            }
            column(PERIODCaption; PERIODCaptionLbl)
            {
            }
            column(EMPLOYERCaption; EMPLOYERCaptionLbl)
            {
            }
            column(ADDRESSCaption; ADDRESSCaptionLbl)
            {
            }
            column(EMPLOYER_PIN_NOCaption; EMPLOYER_PIN_NOCaptionLbl)
            {
            }
            column(TEL_NOCaption; TEL_NOCaptionLbl)
            {
            }
            column(PageCaption_Control44; PageCaption_Control44Lbl)
            {
            }
            column(UserCaption; UserCaptionLbl)
            {
            }
            column(NATIONAL_HOSPITAL_INSURANCE_FUND_REPORTCaption; NATIONAL_HOSPITAL_INSURANCE_FUND_REPORTCaptionLbl)
            {
            }
            column(EMPLOYER_NOCaption_Control1000000008; EMPLOYER_NOCaption_Control1000000008Lbl)
            {
            }
            column(PERIODCaption_Control1000000010; PERIODCaption_Control1000000010Lbl)
            {
            }
            column(Payroll_No_Caption_Control1000000056; Payroll_No_Caption_Control1000000056Lbl)
            {
            }
            column(Name_of_EmployeeCaption_Control1000000055; Name_of_EmployeeCaption_Control1000000055Lbl)
            {
            }
            column(NHIF_No_Caption_Control1000000053; NHIF_No_Caption_Control1000000053Lbl)
            {
            }
            column(Date_of_BirthCaption_Control1000000051; Date_of_BirthCaption_Control1000000051Lbl)
            {
            }
            column(ID_PassportCaption_Control1000000049; ID_PassportCaption_Control1000000049Lbl)
            {
            }
            column(AmountCaption_Control1000000005; AmountCaption_Control1000000005Lbl)
            {
            }
            column(Total_AmountCaption; Total_AmountCaptionLbl)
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
            column(Picture_CompanyInformation; CompInfo.Picture)
            {
            }
            column(TotalAmount_AssignmentMatrixX; "Assignment Matrix-X"."Total Amount")
            {
            }

            trigger OnPreDataItem()
            begin
                MakeExcelHeader;
                CompInfo.GET();
                CompInfo.CALCFIELDS(Picture);
                  //EmployerNHIFNo:=CompInfoSetup."N.H.I.F No";
                 // CompPINNo:=CompInfoSetup."Company P.I.N";
                 // Address:=CompInfoSetup."Maximum limit";
                  //Tel:=CompInfoSetup."Repayment Period";
            end;

            trigger OnAfterGetRecord()
            begin
                  Id:='';
                  NhifNo:='';
                 IF Emp.GET("Assignment Matrix-X"."Employee No")  THEN
                 BEGIN
                  NhifNo:=Emp."N.H.I.F No";


                IF Emp."Last Name"='' THEN BEGIN
                 LastName:=Emp."Middle Name";
                  FirstName:=Emp."First Name";
                END ELSE BEGIN
                  LastName:=Emp."Last Name";
                   FirstName:=Emp."First Name"+' '+Emp."Middle Name";
                END;

                  Id:=Emp."ID Number";
                  YEAR:=Emp."Date Of Birth";
                  TotalAmount:=TotalAmount+ABS("Assignment Matrix-X".Amount);
                  END;
                 Counter:=Counter+1;
                 IF PrintToExcel THEN
                 MakeExcelDataBody;
                IF Counter>1 THEN
                  CLEAR(CompInfo.Picture)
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
            LayoutFile = './src/Report/Layouts/SummarGratuityBalances.rdlc';
        }
    }

    var
        DateSpecified: Date;
        NhifNo: Code[20];
        Emp: Record Employee;
        Id: Code[20];
        FirstName: Text[30];
        LastName: Text[30];
        TotalAmount: Decimal;
        Count: Integer;
        Deductions: Record "Assignment Matrix-X";
        EmployerNHIFNo: Code[20];
        DOB: Date;
        CompInfoSetup: Record "Loans transactionsX";
        "HR Details": Record Employee;
        CompPINNo: Code[20];
        YEAR: Date;
        Address: Text[90];
        Tel: Text[30];
        Counter: Integer;
        LastFieldNo: Integer;
        BeginDate: Date;
        NHIFCODE: Code[10];
        ExcelBuf: Record "Excel Buffer" temporary;
        Text002: Label 'NHIF';
        Text001: Label 'CIMBRIA';
        PrintToExcel: Boolean;
        AmountCaptionLbl: Label 'Amount';
        ID_PassportCaptionLbl: Label 'ID/Passport';
        Date_of_BirthCaptionLbl: Label 'Date of Birth';
        PageCaptionLbl: Label 'Page';
        NHIF_No_CaptionLbl: Label 'NHIF No.';
        MONTHLY_PAYROLL__BY_PRODUCT__RETURNS_TO_NHIFCaptionLbl: Label 'MONTHLY PAYROLL (BY-PRODUCT) RETURNS TO NHIF';
        Name_of_EmployeeCaptionLbl: Label 'Name of Employee';
        EMPLOYER_NOCaptionLbl: Label 'EMPLOYER NO';
        Payroll_No_CaptionLbl: Label 'Payroll No.';
        PERIODCaptionLbl: Label 'PERIOD';
        EMPLOYERCaptionLbl: Label 'EMPLOYER';
        ADDRESSCaptionLbl: Label 'ADDRESS';
        EMPLOYER_PIN_NOCaptionLbl: Label 'EMPLOYER PIN NO';
        TEL_NOCaptionLbl: Label 'TEL NO';
        PageCaption_Control44Lbl: Label 'Page';
        UserCaptionLbl: Label 'User';
        NATIONAL_HOSPITAL_INSURANCE_FUND_REPORTCaptionLbl: Label 'NATIONAL HOSPITAL INSURANCE FUND REPORT';
        EMPLOYER_NOCaption_Control1000000008Lbl: Label 'EMPLOYER NO';
        PERIODCaption_Control1000000010Lbl: Label 'PERIOD';
        Payroll_No_Caption_Control1000000056Lbl: Label 'Payroll No.';
        Name_of_EmployeeCaption_Control1000000055Lbl: Label 'Name of Employee';
        NHIF_No_Caption_Control1000000053Lbl: Label 'NHIF No.';
        Date_of_BirthCaption_Control1000000051Lbl: Label 'Date of Birth';
        ID_PassportCaption_Control1000000049Lbl: Label 'ID/Passport';
        AmountCaption_Control1000000005Lbl: Label 'Amount';
        Total_AmountCaptionLbl: Label 'Total Amount';
        Text003: Label 'NHIF Report';
        CompInfo: Record "Company Information";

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

        ExcelBuf.CreateBookAndOpenExcel('C:\bd\NHIF.xlsx',Text002,Text001,COMPANYNAME,USERID);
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
        ExcelBuf.AddColumn(LastName,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(FirstName,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(Id,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(NhifNo,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(ABS("Assignment Matrix-X".Amount),FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Number);
    end;

    procedure MakeExcelHeader()
    var
        BlankFiller: Text[250];
    begin

        BlankFiller := PADSTR(' ',MAXSTRLEN(BlankFiller),' ');
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('EMPLOYER CODE',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('00737',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('EMPLOYER NAME:'+UPPERCASE(COMPANYNAME),FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('NATIONAL WATER CONSERVATION & PIPELINE CORPORATION',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('MONTH OF CONTRIBUTION:',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(UPPERCASE(FORMAT(DateSpecified,0,'<year4>-0<month>')),FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow;
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('PAYROLL NO',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('LAST NAME',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('FIRST NAME',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('ID NO',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('NHIF NO',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('AMOUNT',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        //ExcelBuf.NewRow;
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
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Employees :'+FORMAT(Counter),FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);


        ExcelBuf.AddColumn('TOTAL',FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        //ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn(TotalAmount,FALSE,'',FALSE,FALSE,FALSE,'',ExcelBuf."Cell Type"::Number);
    end;

    trigger OnPreReport()
    begin
        DateSpecified:="Assignment Matrix-X".GETRANGEMIN("Assignment Matrix-X"."Payroll Period");
        NHIFCODE:="Assignment Matrix-X".GETRANGEMIN("Assignment Matrix-X".Code);
        Counter:=0;
    end;
}

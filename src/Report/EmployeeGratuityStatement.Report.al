report 69061 "Employee Gratuity Statement"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Employee; Employee)
        {
            RequestFilterFields = "No.";
            column(No_Employee; Employee."No.")
            {
            }
            column(FirstName_Employee; Employee."First Name")
            {
            }
            column(MiddleName_Employee; Employee."Middle Name")
            {
            }
            column(LastName_Employee; Employee."Last Name")
            {
            }
            column(GlobalDimension1Code_Employee; Employee."Global Dimension 1 Code")
            {
            }
            column(Logo; CompInfo.Picture)
            {
            }
            column(GlobalDimension2Code_Employee; Employee."Department Name")
            {
            }
            dataitem("Assignment Matrix-X"; "Assignment Matrix-X")
            {
                DataItemTableView = sorting("Employee No", Type, Code, "Payroll Period", "Reference No") where(Type = const(Payment), Code = const('GRATUITY'));
                RequestFilterFields = "Payroll Period";
                CalcFields = "Total Amount";
                DataItemLink = "Employee No" = field("No.");
                column(PayrollPeriod_AssignmentMatrixX; "Assignment Matrix-X"."Payroll Period")
                {
                }
                column(Amount_AssignmentMatrixX; "Assignment Matrix-X".Amount)
                {
                }
                column(Description_AssignmentMatrixX; "Assignment Matrix-X".Description)
                {
                }
                column(PayPeriod_AssignmentMatrixX; PeriodName)
                {
                }
                column(BasicSalary_AssignmentMatrixX; TotalAmount)
                {
                }
                column(TotalGratuity_AssignmentMatrixX; TotalGratuity)
                {
                }

                trigger OnPreDataItem()
                begin
                    MakeExcelHeader;
                    CompInfo.GET();
                    CompInfo.CALCFIELDS(Picture);
                end;

                trigger OnAfterGetRecord()
                begin
                    //get basic salary for that month
                    TotalAmount:=0;
                    PeriodName:='';
                    AssignmentMatrixX.RESET;
                    AssignmentMatrixX.SETRANGE("Employee No","Assignment Matrix-X"."Employee No");
                    AssignmentMatrixX.SETRANGE("Payroll Period","Assignment Matrix-X"."Payroll Period");
                    AssignmentMatrixX.SETRANGE("Basic Salary Code",TRUE);
                    IF AssignmentMatrixX.FINDFIRST THEN BEGIN
                      TotalAmount:=AssignmentMatrixX.Amount;
                      PeriodName:=AssignmentMatrixX."Pay Period";
                    END;
                    //get total gratuity
                    TotalGratuity:=0;
                    AssignmentMatrixX.RESET;
                    AssignmentMatrixX.SETRANGE("Employee No","Assignment Matrix-X"."Employee No");
                    AssignmentMatrixX.SETRANGE(Code,"Assignment Matrix-X".Code);
                    AssignmentMatrixX.SETFILTER("Payroll Period",'..%1',"Assignment Matrix-X"."Payroll Period");
                    IF AssignmentMatrixX.FINDSET THEN BEGIN
                      REPEAT
                     TotalGratuity:=TotalGratuity+AssignmentMatrixX.Amount;
                        UNTIL AssignmentMatrixX.NEXT=0;
                    END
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
            LayoutFile = './src/Report/Layouts/EmployeeGratuityStatement.rdlc';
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
        AssignmentMatrixX: Record "Assignment Matrix-X";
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
        PeriodName: Text;
        TotalGratuity: Decimal;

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
}

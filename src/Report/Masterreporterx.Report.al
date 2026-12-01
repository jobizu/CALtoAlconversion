report 69012 "Master reporterx"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("Assignment Matrix-X"; "Assignment Matrix-X")
        {
            RequestFilterFields = "Payroll Period", Type, Code, "Posting Group Filter", Status;
            column(EmployeeNo_AssignmentMatrixX; "Assignment Matrix-X"."Employee No")
            {
            }
            column(Code_AssignmentMatrixX; "Assignment Matrix-X".Code)
            {
            }
            column(Description_AssignmentMatrixX; "Assignment Matrix-X".Description)
            {
            }
            column(Amount_AssignmentMatrixX; "Assignment Matrix-X".Amount)
            {
            }
            column(EmployerAmount_AssignmentMatrixX; "Assignment Matrix-X"."Employer Amount")
            {
            }
            column(EmployeeName_AssignmentMatrixX; "Assignment Matrix-X"."Employee Name")
            {
            }
            column(PayrollPeriod_AssignmentMatrixX; "Assignment Matrix-X"."Payroll Period")
            {
            }
            column(Totalpension; totalpension)
            {
            }
            column(Name; Name)
            {
            }
            column(ClosingBalance_AssignmentMatrixX; "Assignment Matrix-X"."Closing Balance")
            {
            }
            column(ReferenceNo_AssignmentMatrixX; "Assignment Matrix-X"."Reference No")
            {
            }
            dataitem("Company Information"; "Company Information")
            {
                column(Name_CompanyInformation; "Company Information".Name)
                {
                }
                column(Picture_CompanyInformation; "Company Information".Picture)
                {
                }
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
                //totalpension:="Assignment Matrix-X"."Employer Amount"+"Assignment Matrix-X".Amount;
                 IF Emp.GET("Employee No") THEN BEGIN
                 Name:=Emp."First Name"+ ' '+Emp."Middle Name"+' '+Emp."Last Name";
                 Id:=Emp."ID Number";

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
                totalpension:=("Assignment Matrix-X"."Employer Amount"+"Assignment Matrix-X".Amount);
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
                field(PrintToExcel; PrintToExcel)
                {
                    Caption = 'Print To Excel?';
                }
            }
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/Masterreporterx.rdlc';
        }
    }

    var
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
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
        GroupCode: Code[20];
        CUser: Code[20];
        ExcelBuf: Record "Excel Buffer" temporary;
        Counter: Decimal;
        TotalEmployee: Decimal;
        TotalEmployer: Decimal;
        TotalBalance: Decimal;
        PrintToExcel: Boolean;
        Id: Text[30];
        TotalFor: Label 'Total for ';
        Text002: Label 'DEDUCTION';
        Text001: Label 'KS';
        employeename: Text[100];
        PayrollMonth: Date;
        PayrollMonthText: Text[30];
        Text0001: Label 'Please specify payperiod for the report';
        totalpension: Decimal;

    procedure GetPayperiod()
    begin
        PayPeriod.SETRANGE(PayPeriod.Closed,FALSE);
        IF PayPeriod.FIND('-') THEN
        PayPeriodText:=PayPeriod.Name;
    end;

    procedure CreateExcelbook()
    begin
        /*
        ExcelBuf.CreateBook('','');
        //ExcelBuf.CreateSheet(Text002,Text001,COMPANYNAME,USERID);
        ExcelBuf.GiveUserControl;
        ERROR('');
        */
        ExcelBuf.CreateBookAndOpenExcel('C:\bd\iTAX.xlsx',Text002,Text001,COMPANYNAME,USERID);
        ERROR('');
    end;

    procedure MakeExcelDataBody()
    var
        BlankFiller: Text[250];
    begin
        BlankFiller := PADSTR(' ',MAXSTRLEN(BlankFiller),' ');

        ExcelBuf.NewRow;
        //ExcelBuf.AddColumn(Id,FALSE,'',FALSE,FALSE,FALSE,'@');
        //ExcelBuf.AddColumn(counter,FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn(Emp."No.",FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        //ExcelBuf.AddColumn(Employee."Last Name",FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn(Name,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        //ExcelBuf.AddColumn(FirstName,FALSE,'',FALSE,FALSE,FALSE,'@');
        //ExcelBuf.AddColumn(Id,FALSE,'',FALSE,FALSE,FALSE,'@');
        //ExcelBuf.AddColumn(NhifNo,FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn(ABS("Assignment Matrix-X".Amount),FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Number);
        //ExcelBuf.AddColumn(ABS("Assignment Matrix-X"."Employer Amount"),FALSE,'',FALSE,FALSE,FALSE,'@');
        //ExcelBuf.AddColumn(ABS("Assignment Matrix-X"."Closing Balance"),FALSE,'',FALSE,FALSE,FALSE,'@');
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
        UPPERCASE(FORMAT(DateSpecified,0,'<month text> <year4>')),FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Date);
        ExcelBuf.NewRow;
        //ExcelBuf.AddColumn('ID NO',FALSE,'',TRUE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('PAYROLL NO',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('EMPLOYEE NAME',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        //ExcelBuf.AddColumn('FIRST NAMES',FALSE,'',TRUE,FALSE,FALSE,'@');
        //ExcelBuf.AddColumn('I.D NO',FALSE,'',TRUE,FALSE,FALSE,'@');
        //ExcelBuf.AddColumn('N.H.I.F NO.',FALSE,'',TRUE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('AMOUNT',FALSE,'',TRUE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Number);
        //ExcelBuf.AddColumn('COMPANY',FALSE,'',TRUE,FALSE,FALSE,'@');
        //ExcelBuf.AddColumn('BALANCE',FALSE,'',TRUE,FALSE,FALSE,'@');
        ExcelBuf.NewRow;
    end;

    procedure MakeExcelFooter()
    var
        BlankFiller: Text[250];
    begin
        BlankFiller := PADSTR(' ',MAXSTRLEN(BlankFiller),' ');

        ExcelBuf.NewRow;
        ExcelBuf.NewRow;
        //ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Employees :'+FORMAT(Counter),FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn(ABS(TotalEmployee),FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Number);


        ExcelBuf.AddColumn(TotalEmployer,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Number);
        //ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn(TotalBalance,FALSE,'',FALSE,FALSE,FALSE,'',ExcelBuf."Cell Type"::Number);
    end;

    trigger OnPreReport()
    begin
        //totalpension:="Assignment Matrix-X"."Employer Voluntary"+"Assignment Matrix-X"."Employee Voluntary";
    end;
}

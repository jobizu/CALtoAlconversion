report 69110 "Monthly PAYE Export"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Employee; Employee)
        {
            column(No_Employee; Employee."No.")
            {
            }
            column(Employee_Name; Employee."First Name"+' '+Employee."Middle Name"+' '+Employee."Last Name")
            {
            }
            column(PIN_Employee; Employee."P.I.N")
            {
            }
            column(TaxableIncome_Employee; Employee."Taxable Income")
            {
            }
            column(CummPAYE_Employee; ABS(Employee."Cumm. PAYE"))
            {
            }
            column(DateSpecified; UPPERCASE(FORMAT(DateSpecified,0,'<Month Text> <year4>')))
            {
            }
            column(CompInfo_Picture; CompInfo.Picture)
            {
            }

            trigger OnPreDataItem()
            begin

                CompInfo.GET;
                CoName:=CompInfo.Name;
                CompInfo.CALCFIELDS(Picture);
                IF BeginDate=DateSpecified THEN
                //Employee.SETRANGE(Status,Employee.Status::Active);
                NoOfRecords := COUNT;
                DeptFilter:='';
                ProjFilter:='';
                SecLocFilter:='';
                NoFilter:='';
                IF Employee.GETFILTER("Global Dimension 1 Code") <> '' THEN
                 DeptFilter :='Dept ' + Employee.GETFILTER("Global Dimension 1 Code");
                IF Employee.GETFILTER("No.") <> '' THEN
                 NoFilter:='No ' + Employee.GETFILTER("No.") ;
                IF Employee.GETFILTER("Global Dimension 2 Code") <> '' THEN
                 ProjFilter:='Proj '+ Employee.GETFILTER("Global Dimension 2 Code");
                IF Employee.GETFILTER(Branch) <> '' THEN
                 SecLocFilter:='Sec/Loc ' + Employee.GETFILTER(Branch);

                SortBy:=NoFilter+DeptFilter+ProjFilter+SecLocFilter;
                /*CUser:=USERID;
                GetGroup.GetUserGroup(CUser,GroupCode);
                SETRANGE(Employee."Posting Group",GroupCode);*/
                //

                MakeExcelHeader;
            end;

            trigger OnAfterGetRecord()
            begin

                CfMpr:=0;


                 /*

                  IF EmpBank.GET("Employee's Bank","Bank Branch") THEN              Tax Deductible Amount
                     BankName:=EmpBank.Name;

                 */

                 Employee.CALCFIELDS("Taxable Allowance","Tax Deductible Amount",Employee."Cumm. PAYE");
                 Employee.CALCFIELDS(Employee."Total Allowances",Employee."Total Deductions",Employee."Taxable Income");
                 Employee.CALCFIELDS("Benefits-Non Cash","Total Savings","Retirement Contribution","Basic Salary","House Allowance1",
                 "Transport Allowance");

                 //Employee.CALCFIELDS("Leave Allowance","Overtime Allowance","Directors Fees","Lump Sum","Other Allowance",
                //"Non Cash Benefit",MPR,"Insurance Relief","Days Worked per week");


                 IF Employee."Cumm. PAYE" =0 THEN
                 BEGIN

                 CurrReport.SKIP
                 END;
                 TotalPaye:=TotalPaye+Employee."Cumm. PAYE";
                 TotalTaxable:=TotalTaxable+Employee."Taxable Income";
                RecordNo := RecordNo + 1;
                Counter:=Counter+1;
                 IF PrintToExcel THEN
                MakeExcelDataBody;

                IF Counter>1 THEN
                CLEAR(CompInfo.Picture);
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
            LayoutFile = './src/Report/Layouts/MonthlyPAYEExport.rdlc';
        }
    }

    labels
    {
        MonthlyPaye = 'MONTHLY PAYE REPORT';
        Period = 'PERIOD';
        PageCaption = 'Page';
    }

    var
        Addr: array[10,30] of Text[250];
        NoOfRecords: Integer;
        RecordNo: Integer;
        NoOfColumns: Integer;
        ColumnNo: Integer;
        i: Integer;
        Transactions: Record "Assignment Matrix-X";
        AmountRemaining: Decimal;
        IncomeTax: Decimal;
        PayPeriod: Record "Payroll PeriodX";
        PayPeriodtext: Text[30];
        BeginDate: Date;
        DateSpecified: Date;
        EndDate: Date;
        EmpBank: Record "Employee Bank AccountX";
        BankName: Text[30];
        BasicSalary: Decimal;
        TaxableAmt: Decimal;
        RightBracket: Boolean;
        NetPay: Decimal;
        PayPeriodRec: Record "Employee Bank AccountX";
        PayDeduct: Record "Assignment Matrix-X";
        EmpRec: Record Employee;
        EmpNo: Code[10];
        TaxableAmount: Decimal;
        PAYE: Decimal;
        ArrEarnings: array[10,50] of Text[250];
        ArrDeductions: array[10,50] of Text[250];
        Index: Integer;
        Index1: Integer;
        j: Integer;
        ArrEarningsAmt: array[10,50] of Text[250];
        ArrDeductionsAmt: array[10,50] of Text[250];
        Year: Integer;
        EmpArray: array[10,15] of Decimal;
        HoldDate: Date;
        DenomArray: array[3,11] of Text[50];
        NoOfUnitsArray: array[3,11] of Integer;
        AmountArray: array[3,11] of Decimal;
        PayModeArray: array[3] of Text[30];
        HoursArray: array[10,50] of Decimal;
        CompRec: Record "Human Resources Setup";
        HseLimit: Decimal;
        ExcessRetirement: Decimal;
        CfMpr: Decimal;
        relief: Decimal;
        CompInfo: Record "Company Information";
        CoName: Text[80];
        TotalTaxable: Decimal;
        TotalPaye: Decimal;
        TaxCode: Code[10];
        SortBy: Text[30];
        NoFilter: Text[40];
        DeptFilter: Text[30];
        ProjFilter: Text[30];
        SecLocFilter: Text[30];
        GrossPay: Decimal;
        RetireCont: Decimal;
        retirecontribution: Decimal;
        TotalBenefits: Decimal;
        TaxablePay: Decimal;
        TotalQuarters: Decimal;
        GroupCode: Code[20];
        CUser: Code[20];
        ExcelBuf: Record "Excel Buffer" temporary;
        PrintToExcel: Boolean;
        Counter: Integer;
        Text002: Label 'PAYE';
        Text001: Label 'GMKH';

    procedure GetTaxBracket(var TaxableAmount: Decimal)
    var
        TaxTable: Record BracketsX;
        TotalTax: Decimal;
        Tax: Decimal;
        EndTax: Boolean;
    begin
        AmountRemaining:=TaxableAmount;
        AmountRemaining:=ROUND(AmountRemaining,0.01);
        EndTax:=FALSE;

        TaxTable.SETRANGE("Table Code",TaxCode);

        IF TaxTable.FIND('-') THEN
        BEGIN
          REPEAT
           IF AmountRemaining<=0 THEN
              EndTax:=TRUE
           ELSE
            BEGIN
             IF ROUND((TaxableAmount),0.01)>TaxTable."Upper Limit" THEN
              Tax:=TaxTable."Taxable Amount"*TaxTable.Percentage/100
             ELSE
             BEGIN
              Tax:=AmountRemaining*TaxTable.Percentage/100;
              TotalTax:=TotalTax+Tax;
              EndTax:=TRUE;
             END;
             IF NOT EndTax THEN
             BEGIN
             AmountRemaining:=AmountRemaining-TaxTable."Taxable Amount";
             TotalTax:=TotalTax+Tax;
             END;
            END;
          UNTIL (TaxTable.NEXT=0) OR EndTax=TRUE;
        END;
        TotalTax:=TotalTax;
        TotalTax:=PayrollRounding(TotalTax);
        IncomeTax:=-TotalTax;
        IF NOT Employee."Pays tax?" THEN
        IncomeTax:=0;
    end;

    procedure GetPayPeriod()
    begin
        PayPeriod.SETRANGE(PayPeriod."Close Pay",FALSE);
        IF PayPeriod.FIND('-') THEN
        BEGIN
         PayPeriodtext:=PayPeriod.Name;
         BeginDate:=PayPeriod."Starting Date";
        END;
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
        ExcelBuf.CreateBook('iTAX',Text002);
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
        //ExcelBuf.AddColumn(counter,FALSE,'',FALSE,FALSE,FALSE,'@');
        //ExcelBuf.AddColumn(Employee."No.",FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn(Employee."P.I.N",FALSE,'',FALSE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn(Employee."First Name"+' '+Employee."Middle Name"+' '+Employee."Last Name",FALSE,'',FALSE,FALSE,FALSE,'@',1);

        ExcelBuf.AddColumn('Resident',FALSE,'',FALSE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('Primary Employee',FALSE,'',FALSE,FALSE,FALSE,'@',1);

        ExcelBuf.AddColumn(ABS(Employee."Basic Salary"),FALSE,'',FALSE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn(ABS(Employee."House Allowance1"),FALSE,'',FALSE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn(ABS(Employee."Transport Allowance"),FALSE,'',FALSE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn(Employee."Leave Allowance",FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn(Employee."Overtime Allowance",FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn(Employee."Directors Fees",FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn(Employee."Lump Sum",FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn(Employee."Other Allowance",FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn(Employee."Non Cash Benefit",FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('0',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('Benefit not given',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        //ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn(ABS(Employee."Days Worked per week"),FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('0',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('0',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn(Employee.MPR,FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn(Employee."Insurance Relief",FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        //ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@');

        ExcelBuf.AddColumn(ABS(Employee."Cumm. PAYE"),FALSE,'',FALSE,FALSE,FALSE,'@',1);
        //ExcelBuf.AddColumn(EmpTotal,FALSE,'',FALSE,FALSE,FALSE,'@');


        //ExcelBuf.AddColumn(Id,FALSE,'',FALSE,FALSE,FALSE,'@');
        //ExcelBuf.AddColumn('CONTRIBUTIONS',FALSE,'',FALSE,FALSE,FALSE,'@');
        //ExcelBuf.AddColumn(ABS("Assignment Matrix-X".Amount),FALSE,'',FALSE,FALSE,FALSE,'@');
    end;

    procedure MakeExcelHeader()
    var
        BlankFiller: Text[250];
    begin
        /*
        BlankFiller := PADSTR(' ',MAXSTRLEN(BlankFiller),' ');
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('MONTHLY P.A.Y.E ',FALSE,'',TRUE,FALSE,FALSE,'@');

        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('EMPLOYER PIN:'+Company."VAT Registration No.",FALSE,'',TRUE,FALSE,FALSE,'@');
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('EMPLOYER NAME:'+UPPERCASE(COMPANYNAME),FALSE,'',TRUE,FALSE,FALSE,'@');
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('MONTH:'+
        UPPERCASE(FORMAT(DateSpecified,0,'<month text> <year4>')),FALSE,'',TRUE,FALSE,FALSE,'@');
        ExcelBuf.NewRow;

        */

        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('P.I.N NO',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('EMPLOYEE''S NAME',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('RESIDENTIAL STATUS',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('TYPE OF EMPLOYEE',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('BASIC SALARY',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('HOUSE ALLOWANCE',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('TRANSPORT ALLOWANCE',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('LEAVE PAY',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('OVERTIME ALLOWANCE',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        //ExcelBuf.AddColumn('TRANSPORT ALLOWANCE',FALSE,'',TRUE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('DIRECTOR''S FEE',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        //ExcelBuf.AddColumn('TRANSPORT ALLOWANCE',FALSE,'',TRUE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('LUMPSUM PAYMENT',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('OTHER ALLOWANCE',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('CAR BENEFIT',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('NON CASH BENEFIT',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        //ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('PERSONAL RELIEF',FALSE,'',TRUE,FALSE,FALSE,'@',1);

        ExcelBuf.AddColumn('INSURANCE RELIEF',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('',FALSE,'',TRUE,FALSE,FALSE,'@',1);
        ExcelBuf.AddColumn('SELF ASSESSED PAYE TAX',FALSE,'',TRUE,FALSE,FALSE,'@',1);


        //ExcelBuf.AddColumn('PAYE AMOUNT',FALSE,'',TRUE,FALSE,FALSE,'@');
        //ExcelBuf.AddColumn('I.D NO',FALSE,'',TRUE,FALSE,FALSE,'@');
        //ExcelBuf.AddColumn('REMARKS',FALSE,'',TRUE,FALSE,FALSE,'@');
    end;

    procedure MakeExcelFooter()
    var
        BlankFiller: Text[250];
    begin
        BlankFiller := PADSTR(' ',MAXSTRLEN(BlankFiller),' ');
        /*
        ExcelBuf.NewRow;
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        //ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('Employees :'+FORMAT(Counter),FALSE,'',FALSE,FALSE,FALSE,'@');
        //ExcelBuf.AddColumn(EmployeeTotal+EmployerTotal,FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn(TotalTaxable,FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn(ABS(TotalPaye),FALSE,'',FALSE,FALSE,FALSE,'@');
        //ExcelBuf.AddColumn(TotalVoluntary,FALSE,'',FALSE,FALSE,FALSE,'@');
        //ExcelBuf.AddColumn(EmployeeTotal+EmployerTotal+TotalVoluntary,FALSE,'',FALSE,FALSE,FALSE,'@');
        //ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        //ExcelBuf.AddColumn(SumTotal,FALSE,'',FALSE,FALSE,FALSE,'');
        */
    end;

    trigger OnPreReport()
    begin
        DateSpecified:=Employee.GETRANGEMIN("Pay Period Filter");
    end;
}

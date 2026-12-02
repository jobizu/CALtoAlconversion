report 69063 "EFT/SFI-Admin"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Employee; Employee)
        {
            DataItemTableView = sorting("No.") where("Pay Mode" = const(Bank));
            RequestFilterFields = "Pay Period Filter";

            trigger OnPreDataItem()
            begin
                LastFieldNo := FIELDNO("No.");
                //MakeExcelHeader;
            end;

            trigger OnAfterGetRecord()
            begin



                 //PayPeriod.GET("Pay Period Filter");
                 //PayPeriod.TESTFIELD(PayPeriod."Pay Date");

                PayPeriod.GET(PayPeriodDate);
                PayPeriod.TESTFIELD(PayPeriod."Pay Date");
                PayDate:=PayPeriod."Pay Date";


                 Employee.CALCFIELDS(Employee."Total Allowances1",Employee."Total Deductions");
                 NetPay:=0;
                 NetPay:=Employee."Total Allowances1"+Employee."Total Deductions";

                IF NetPay=0 THEN
                CurrReport.SKIP;
                Name:=Employee."First Name"+ ' '+Employee."Middle Name"+' '+Employee."Last Name";

                BankName:='';

                BranchName:='';

                //filter Non-Agents Banks

                EmpBank.GET(Employee."Employee's Bank",Employee."Bank Branch");
                //IF EmpBank.FIND('-') THEN
                //BEGIN
                BankName:=EmpBank."Bank Name";
                BranchName:=EmpBank."Branch Name";
                IF EmpBank.Agent=TRUE THEN
                CurrReport.SKIP;
                //END;


                //
                NetPay:=PayrollMgt.PayrollRounding(NetPay);
                BankCode:='';
                RefNo:='';
                Amount:='';
                EVALUATE(Amount,FORMAT(NetPay));
                Amount:=DELCHR(Amount,'=',',');
                BankCode:=Employee."Employee's Bank";
                BranchCode:=Employee."Bank Branch";
                RefNo:=Employee."No.";

                Amtlen:=STRLEN(Amount);
                Space:='';
                i:=0;
                j:=0;
                i:=12-(Amtlen+1);
                IF j<i THEN
                 REPEAT
                   Space:=Space+' ';
                  j:=j+1;
                 UNTIL j=i;
                Amount:=Space+Amount;

                Amtlen2:=STRLEN(Employee."Bank Account Number");
                Space2:='';
                i:=0;
                j:=0;
                i:=14-(Amtlen2);
                IF j<i THEN
                 REPEAT
                   IF i=1 THEN
                    Space2:=' '
                   ELSE
                   Space2:=Space2+' ';

                  j:=j+1;
                 UNTIL j=i;

                BankAcc:=Space2+DELCHR(Employee."Bank Account Number",'=',' ');

                IF NetPay<0 THEN
                ERROR('Employee %1 %2 has a negative pay',Employee."No.",Employee."First Name"+' '+Employee."Middle Name"+' '+Employee."Last Name");



                /*
                IF NetPay<501 THEN
                 CurrDataport.SKIP;

                */

                MakeExcelDataBody;
                TotalNet:=TotalNet+NetPay;
            end;

            trigger OnPostDataItem()
            begin
                MakeExcelFooter;
                CreateExcelbook;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/EFTSFIAdmin.rdlc';
        }
    }

    var
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        Name: Text[250];
        NetPay: Decimal;
        BankCode: Code[20];
        RefNo: Code[50];
        Amount: Text[30];
        PayrollMgt: Codeunit Payroll3;
        Amtlen: Integer;
        Space: Text[12];
        i: Integer;
        j: Integer;
        BankAcc: Text[20];
        Amtlen2: Integer;
        Space2: Text[15];
        BankName: Text[50];
        BranchName: Text[50];
        EmpBank: Record "Employee Bank AccountX";
        ExcelBuf: Record "Excel Buffer" temporary;
        TotalNet: Decimal;
        Text002: Label 'PAYROLLEFT';
        Text001: Label 'CIMBRIA';
        BranchCode: Code[10];
        PayPeriod: Record "Payroll PeriodX";
        PayDate: Date;
        PayPeriodDate: Date;
        PayPeriodtext: Text[30];

    procedure CreateExcelbook()
    begin
        /*

        ExcelBuf.CreateBook;
        ExcelBuf.CreateSheet(Text002,Text001,COMPANYNAME,USERID);
        ExcelBuf.GiveUserControl;
        ERROR('');

        */

        //ExcelBuf.CreateBookAndOpenExcel('EFT',Text002,Text001,COMPANYNAME,USERID);
        ExcelBuf.CreateBookAndOpenExcel('C:\Payroll\EFT.xlsx',Text002,Text001,COMPANYNAME,USERID);
        ERROR('');
    end;

    procedure MakeExcelDataBody()
    var
        BlankFiller: Text[250];
    begin


        BlankFiller := PADSTR(' ',MAXSTRLEN(BlankFiller),' ');
        ExcelBuf.NewRow;

        ExcelBuf.AddColumn(PayDate,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(BankCode,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(BranchCode,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(BankAcc,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(Name,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        //ExcelBuf.AddColumn(BranchName,FALSE,'',FALSE,FALSE,FALSE,'@');

        ExcelBuf.AddColumn(Amount,FALSE,'',FALSE,FALSE,FALSE,'',ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn(RefNo,FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
    end;

    procedure MakeExcelHeader()
    var
        BlankFiller: Text[250];
    begin
        /*

        BlankFiller := PADSTR(' ',MAXSTRLEN(BlankFiller),' ');
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('PAY DATE',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('BANK CODE',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('BANK BRANCH',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('EMPLOYEE NAME',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('A/C NUMBER',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn('AMOUNT KSHS',FALSE,'',FALSE,FALSE,FALSE,'');
        ExcelBuf.AddColumn('EMP NO.',FALSE,'',FALSE,FALSE,FALSE,'@');
        */
    end;

    procedure MakeExcelFooter()
    var
        BlankFiller: Text[250];
    begin

        BlankFiller := PADSTR(' ',MAXSTRLEN(BlankFiller),' ');
        ExcelBuf.NewRow;
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@',ExcelBuf."Cell Type"::Text);
        //ExcelBuf.AddColumn('',FALSE,'',FALSE,FALSE,FALSE,'@');
        ExcelBuf.AddColumn(TotalNet,FALSE,'',FALSE,FALSE,FALSE,'',ExcelBuf."Cell Type"::Number);
    end;

    trigger OnPreReport()
    begin

          PayPeriodtext:=Employee.GETFILTER("Pay Period Filter");
          IF PayPeriodtext='' THEN
          ERROR('Pay period must be specified for this report');
          EVALUATE(PayPeriodDate,FORMAT(PayPeriodtext));

        /*

        IF UserRole.GET(USERID,'PAYROLLVIEW',' ')=FALSE THEN
        ERROR('You do not have permissions to view this form');

        */
    end;
}

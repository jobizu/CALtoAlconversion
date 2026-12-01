report 69049 "Send PDF Payslips"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Employee; Employee)
        {
            RequestFilterFields = "No.", "Pay Period Filter";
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
            column(Counter; Counter)
            {
            }

            trigger OnAfterGetRecord()
            begin
                IF Employee."Send Payslip By E-mail?"=TRUE THEN BEGIN

                  CompInfo.GET;
                  HRSetup.GET;



                FileDirectory :=  'C:\DOCS\';
                //FileName := 'example.pdf';
                //FileName := 'Payslip'+Employee."No."+FORMAT(TODAY, 0, '_<Day,2>_<Month,2>_<Year,2>')+'.pdf';
                //FileName := 'Payslip_'+Employee."No."+FORMAT(PayPeriod."Pay Date", 0, '_<Day,2>_<Month,2>_<Year,2>')+'.pdf';

                FileName := 'Payslip_'+Employee."No."+'_'+UPPERCASE(FORMAT(PayrollMonth,0,'<month text> <year4>'))+'.pdf';
                //Window.OPEN('processing');
                Window.OPEN('PROCESSING EMPLOYEE ######################1##');
                  Window.UPDATE(1,Employee."No."+'-'+Employee."First Name"+' '+Employee."Last Name");

                WindowisOpen := TRUE;
                IF FileName = '' THEN
                  ERROR('Please specify what the file should be saved as');

                //
                // PDFCreator.cStart('/NoProcessingAtStartup',TRUE);
                 Emp.RESET;
                 ///Emp.SETRANGE(Emp."No.",Employee."No.");
                 //Emp.SETRANGE(Emp."Pay Period Filter",Employee."Pay Period Filter");
                 Emp.SETFILTER(Emp."No.",Employee."No.");
                 Emp.SETFILTER(Emp."Pay Period Filter",FORMAT(Employee.GETFILTER("Pay Period Filter")));
                 REPORT.SAVEASPDF(69027,FileDirectory+FileName,Emp);




                IF EXISTS(FileDirectory+FileName) THEN BEGIN
                    //   MESSAGE('Nimeiona!!!');
                Counter:=Counter+1;


                //Create message

                //IF UserSetup.GET(USERID) THEN
                //SenderAddress:=UserSetup."E-Mail";
                IF HRSetup."HR E-mail Address"='' THEN
                  ERROR('Please specify HR email address under HR setup page!!');
                SenderAddress:=HRSetup."HR E-mail Address";;
                CustEmail:=Employee."Company E-Mail";
                //MESSAGE('Wow');
                cu400.Create(CustEmail, 'Payslip==>'+'Employee No : '+Employee."No."+'-'+UPPERCASE(FORMAT(PayrollMonth,0,'<month text> <year4>')), 'Dear '+Employee."First Name"+',<BR><BR>'+
                'Please find attached your payslip for '+UPPERCASE(FORMAT(PayrollMonth,0,'<month text> <year4>'))+'.<BR>'+
                'Kindly use Acrobat Reader Version 6.0 or above to open the attachment.<BR><BR>', TRUE);



                cu400.AppendToBody('<BR><BR>Kind Regards,'+
                '<BR><BR>HR Department.<BR>');


                cu400.AppendToBody('<BR>'+CompInfo.Name);

                //cu400.AddAttachment('Payslip',FileDirectory+FileName);
                EmailHelper.AddFileAttachment(cu400, FileDirectory+FileName, FileName);
                //cu400.AddCC('ericmuchoki@kksecurity.com');
                //cu400.AddBCC('johnmacharia@kksecurity.com');
                //Send email
                cu400Email.Send(cu400, Enum::"Email Scenario"::Default);
                //MESSAGE('sent');
                SendingDate:=TODAY;
                SendingTime:=TIME;



                //record sending details



                DocLog.INIT;
                DocLog."Entry No":=0;
                DocLog."Customer No":=Employee."No.";
                DocLog."E-mailed To":=Employee."E-Mail";
                DocLog.Date:=SendingDate;
                DocLog."Document Type":=DocLog."Document Type"::Payslip;
                DocLog."File Extension":=FileDirectory+FileName;
                DocLog.Time:=SendingTime;
                DocLog."S/no":=Counter;
                DocLog."Profit Centre":=Employee."Global Dimension 1 Code";
                DocLog."Branch code":=Employee."Global Dimension 2 Code";
                DocLog."Sender ID":=USERID;
                DocLog.INSERT(TRUE);


                //END ELSE

                //CurrReport.SKIP;
                //SLEEP(1000);
                IF EXISTS(FileDirectory+FileName) THEN
                ERASE(FileDirectory+FileName);
                FileDirectory := '';
                FileName := '';






                 SLEEP(1000);
                 Window.CLOSE;

                END ELSE
                CurrReport.SKIP;



                END ELSE
                CurrReport.SKIP;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/SendPDFPayslips.rdlc';
        }
    }

    var
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        FileDirectory: Text[100];
        FileName: Text[100];
        ReportID: Integer;
        Object: Record Object;
        Window: Dialog;
        RunOnceFile: Text[1000];
        TimeOut: Integer;
        Customer2: Record Customer;
        Cust: Record Customer;
        cr: Integer;
        lf: Integer;
        EmailBody: array[2] of Text[30];
        BodyText: Text[250];
        mymail: Codeunit Mail;
        DefaultPrinter: Text[200];
        WindowisOpen: Boolean;
        SendingDate: Date;
        SendingTime: Time;
        Counter: Integer;
        cu400: Codeunit "Email Message";
        cu400Email: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        DocLog: Record "Document E-mail Log";
        BranchName: Code[80];
        DimValue: Record "Dimension Value";
        SenderAddress: Text[100];
        CustEmail: Text[100];
        UserSetup: Record "User Setup";
        HRSetup: Record "Human Resources Setup";
        Customer_Statements_Sent_By_E_mailCaptionLbl: Label 'Customer Statements Sent By E-mail';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        CUST_NO_CaptionLbl: Label 'CUST NO.';
        CUSTOMER_NAMECaptionLbl: Label 'CUSTOMER NAME';
        BRANCHCaptionLbl: Label 'BRANCH';
        DATECaptionLbl: Label 'DATE';
        TIMECaptionLbl: Label 'TIME';
        S_NO_CaptionLbl: Label 'S/NO.';
        Emp: Record Employee;
        PayrollMonth: Date;
        PayrollMonthText: Text[30];
        PayPeriodtext: Text;
        PayPeriod: Record "Payroll PeriodX";
        CompInfo: Record "Company Information";

    trigger OnPreReport()
    begin
        PayPeriodtext:=Employee.GETFILTER("Pay Period Filter");
          EVALUATE(PayrollMonth,FORMAT(PayPeriodtext));
          PayrollMonthText:=FORMAT(PayrollMonth,1,4);
          PayPeriod.GET(PayrollMonth);
          IF PayPeriod."Pay Date"=0D THEN
          ERROR('Please specify Pay date on Pay period setup!!');

        //MESSAGE('%1',PayrollMonthText);
    end;
}

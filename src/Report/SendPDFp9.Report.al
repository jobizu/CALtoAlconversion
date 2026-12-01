report 69060 "Send PDF p9"
{
    ProcessingOnly = true;
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Employee; Employee)
        {
            RequestFilterFields = "No.";
            column(No_Employee; Employee."No.")
            {
            }
            column(Counter; Counter)
            {
            }
            column(Name_Employee; Employee."First Name")
            {
            }

            trigger OnAfterGetRecord()
            begin

                 Emp.RESET;
                Emp.SETRANGE(Emp."No.","No.");
                IF Emp.FIND('-') THEN BEGIN
                //REPEAT
                  CompInfo.GET;
                  HRSetup.GET;



                FileDirectory :=  'C:\DOCS\';
                //FileName := 'example.pdf';
                //FileName := 'Payslip'+vendor."No."+FORMAT(TODAY, 0, '_<Day,2>_<Month,2>_<Year,2>')+'.pdf';
                //FileName := 'Payslip_'+vendor."No."+FORMAT(PayPeriod."Pay Date", 0, '_<Day,2>_<Month,2>_<Year,2>')+'.pdf';

                //FileName := 'Statement_'+Vendor."No."+'_'+UPPERCASE(FORMAT(PayrollMonth,0,'<month text> <year4>'))+'.pdf';
                FileName := 'P9_'+Employee."No."+'.pdf';
                //Window.OPEN('processing');
                Window.OPEN('PROCESSING Employee ######################1##');
                  Window.UPDATE(1,Employee."No."+'-'+Employee."First Name");

                WindowisOpen := TRUE;
                IF FileName = '' THEN
                  ERROR('Please specify what the file should be saved as');

                //
                // PDFCreator.cStart('/NoProcessingAtStartup',TRUE);
                 //Emp.RESET;
                 ///Emp.SETRANGE(Emp."No.",vendor."No.");
                 //Emp.SETRANGE(Emp."Pay Period Filter",vendor."Pay Period Filter");

                  FromDate:=StartDate;
                 ToDate:=EndDAte;
                 EVALUATE(FromDateS,FORMAT(FromDate));
                 EVALUATE(ToDateS,FORMAT(ToDate));
                DateFilter:=FromDateS  +'..'+ ToDateS;
                 Emp.SETFILTER(Emp."No.",Employee."No.");
                 Emp.SETFILTER(Emp."Date Filter",FORMAT(DateFilter));


                 REPORT.SAVEASPDF(69019,FileDirectory+FileName,Emp);




                IF EXISTS(FileDirectory+FileName) THEN BEGIN
                    //   MESSAGE('Nimeiona!!!');
                Counter:=Counter+1;


                //Create message

                //IF UserSetup.GET(USERID) THEN
                //SenderAddress:=UserSetup."E-Mail";
                IF HRSetup."HR E-mail Address"='' THEN
                  ERROR('Please specify Hr Admin email address under Human Resource setup page!!');
                SenderAddress:=HRSetup."HR E-mail Address";;
                CustEmail:=Employee."Company E-Mail";
                IF CustEmail='' THEN
                  CurrReport.SKIP;

                cu400.Create(CustEmail, 'P9 -'+'Employee No : '+Employee."No."+'-', 'Dear '+Employee."First Name"+',<BR><BR>'+
                'Please find attached your P9 for Period ('+FORMAT(StartDate)+'...'+ FORMAT(EndDAte)+' )'+'.<BR>'+
                'Kindly be Compliant.<BR><BR>', TRUE);



                cu400.AppendToBody('<BR><BR>Kind Regards,');


                cu400.AppendToBody('<BR>'+CompInfo.Name);


                EmailHelper.AddFileAttachment(cu400, FileDirectory+FileName, FileName);

                //Send email
                cu400Email.Send(cu400, Enum::"Email Scenario"::Default);
                //MESSAGE('sent');
                SendingDate:=TODAY;
                SendingTime:=TIME;



                //record sending details

                /*

                DocLog.INIT;
                DocLog."Entry No":=0;
                DocLog."Customer No":=Vendor."No.";
                DocLog."E-mailed To":=Vendor."E-Mail";
                DocLog.Date:=SendingDate;
                DocLog."Document Type":=DocLog."Document Type"::Payslip;
                DocLog."File Extension":=FileDirectory+FileName;
                DocLog.Time:=SendingTime;
                DocLog."S/no":=Counter;
                DocLog."Profit Centre":=Vendor."Global Dimension 1 Code";
                DocLog."Branch code":=Vendor."Global Dimension 2 Code";
                DocLog."Sender ID":=USERID;
                DocLog.INSERT(TRUE);
                */

                //END ELSE

                //CurrReport.SKIP;
                //SLEEP(1000);
                IF EXISTS(FileDirectory+FileName) THEN
                ERASE(FileDirectory+FileName);
                FileDirectory := '';
                FileName := '';






                 SLEEP(1000);
                 Window.CLOSE;
                 END;
                //UNTIL vend.NEXT=0;

                END ELSE
                CurrReport.SKIP;



                //END ELSE
                //CurrReport.SKIP;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(Content)
            {
                field("Start Date"; StartDate)
                {
                }
                field("End Date"; EndDAte)
                {
                }
            }
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/SendPDFp9.rdlc';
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
        DateFilter: Text;
        FromDate: Date;
        ToDate: Date;
        FromDateS: Text;
        ToDateS: Text;
        Employer: Record Employee;
        StartDate: Date;
        EndDAte: Date;

    trigger OnPreReport()
    begin

        PayPeriodtext:=Employee.GETFILTER("Date Filter");
        //PayPeriodtext:='010116';
          EVALUATE(PayrollMonth,FORMAT(PayPeriodtext));
          PayrollMonthText:=FORMAT(PayrollMonth,1,4);
          /*
          PayPeriod.GET(PayrollMonth);
          IF PayPeriod."Pay Date"=0D THEN
          ERROR('Please specify Pay date on Pay period setup!!');
          */
        //MESSAGE('%1',PayrollMonthText);
    end;
}

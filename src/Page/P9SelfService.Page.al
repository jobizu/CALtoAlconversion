page 69046 "P9 Self Service"
{
    SourceTable = "Payroll PeriodX";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("P9 Start Date"; "P9 Start Date")
                {
                }
                field("P9 End Date"; "P9 End Date")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Send P9 to my Company Email")
            {
                Promoted = true;
                PromotedIsBig = true;
                Image = Currencies;
                PromotedCategory = Process;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    CompanyInfo.GET();
                    smtpmailsetScenario.GetDefaultEmailAccount(SMTPMailSet);
                    SenderAddress := SMTPMailSet."Email Address";
                    SenderName :=CompanyInfo.Name+'  PAYROLL';
                    Subject := STRSUBSTNO('Employee P9');

                       Emp.RESET;
                       Emp.SETRANGE(Emp."User ID",USERID);
                       IF Emp.FINDFIRST THEN BEGIN
                          FileDirectory :=  'C:\DOCS\';
                          FileName := 'P9_'+Emp."No."+'.pdf';
                          //Window.OPEN('processing');
                          Window.OPEN('PROCESSING Employee ######################1##');
                            Window.UPDATE(1,Emp."No."+'-'+Emp."First Name");

                          WindowisOpen := TRUE;
                          IF FileName = '' THEN
                            ERROR('Please specify what the file should be saved as');


                           FromDate:="P9 Start Date";
                           ToDate:="P9 End Date";
                           EVALUATE(FromDateS,FORMAT(FromDate));
                           EVALUATE(ToDateS,FORMAT(ToDate));
                           DateFilter:=FromDateS  +'..'+ ToDateS;
                           Emp.SETFILTER(Emp."No.",Emp."No.");
                           Emp.SETFILTER(Emp."Date Filter",FORMAT(DateFilter));


                           REPORT.SAVEASPDF(69036,FileDirectory+FileName,Emp);




                          IF EXISTS(FileDirectory+FileName) THEN BEGIN
                          Counter:=Counter+1;

                          smtpmailsetScenario.GetDefaultEmailAccount(SMTPMailSet);
                          SenderAddress := SMTPMailSet."Email Address";
                        IF Emp."Company E-Mail" <> '' THEN BEGIN
                          Recipients :=Emp."Company E-Mail";


                          cu400.Create(Recipients, 'P9 -'+'Employee No : '+Emp."No."+'-', 'Dear '+Emp."First Name"+',<BR><BR>'+
                          'Please find attached your P9 for Period ('+FORMAT(FromDateS)+'...'+ FORMAT(ToDateS)+' )'+'.<BR>'+
                          'Kindly be Compliant.<BR><BR>', TRUE);



                          cu400.AppendToBody('<BR><BR>Kind Regards,');


                          cu400.AppendToBody('<BR>'+CompInfo.Name);


                          EmailHelper.AddFileAttachment(cu400, FileDirectory+FileName, FileName);

                          //Send email
                          cu400Email.Send(cu400, Enum::"Email Scenario"::Default);
                          MESSAGE('sent');
                          //SendingDate:=TODAY;
                          //SendingTime:=TIME;
                          SLEEP(1000);
                          Window.CLOSE;
                        END;
                      END;
                    END;
                end;
            }
        }
    }

    var
        SMTPSetup: Codeunit "Email Message";
        smtpsetupEmail: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        CompanyInfo: Record "Company Information";
        UserSetup: Record "User Setup";
        SenderAddress: Text[80];
        Recipients: Text[80];
        SenderName: Text[70];
        Body: Text[250];
        Subject: Text[80];
        Emp: Record Employee;
        FileName: Text;
        FileMangement: Codeunit "File Management";
        AssignmentMatrixX: Record "Assignment Matrix-X";
        ProgressWindow: Dialog;
        SMTPMailSet: Record "Email Account" temporary;
        smtpmailsetScenario: Codeunit "Email Scenario";
        FileDirectory: Text[100];
        Window: Dialog;
        WindowisOpen: Boolean;
        FromDate: Date;
        ToDate: Date;
        FromDateS: Text;
        ToDateS: Text;
        Employer: Record Employee;
        StartDate: Date;
        EndDAte: Date;
        DateFilter: Text;
        Counter: Integer;
        cu400: Codeunit "Email Message";
        cu400Email: Codeunit Email;
        DocLog: Record "Document E-mail Log";
        BranchName: Code[80];
        DimValue: Record "Dimension Value";
        CustEmail: Text[100];
        HRSetup: Record "Human Resources Setup";
        CompInfo: Record "Company Information";
}

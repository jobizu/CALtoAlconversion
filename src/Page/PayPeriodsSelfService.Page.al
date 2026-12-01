page 69028 "Pay Periods-Self Service"
{
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    SourceTable = "Payroll PeriodX";
    SourceTableView = where(Closed = const(true));
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Starting Date"; "Starting Date")
                {
                }
                field(Name; Name)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control6; Outlook)
            {
            }
            systempart(Control7; Notes)
            {
            }
            systempart(Control8; MyNotes)
            {
            }
            systempart(Control9; Links)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Send Payslip to my Company Email")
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
                    Subject := STRSUBSTNO('Employee Payslip');

                       Emp.RESET;
                       Emp.SETRANGE(Emp."User ID",USERID);
                       Emp.SETFILTER(Emp."Pay Period Filter",FORMAT("Starting Date"));
                       IF Emp.FINDFIRST THEN BEGIN
                        Body := STRSUBSTNO('Dear %2,<br><br>Please find attached your Payslip for the month starting: %1',Rec."Starting Date",Emp."First Name");
                        ProgressWindow.OPEN('Sending Payslip to your email #1#######');
                         ProgressWindow.UPDATE(1,Emp."Company E-Mail");
                        FileName:=FileMangement.ServerTempFileName('.pdf');
                        REPORT.SAVEASPDF(REPORT::"New Payslip Self Service",FileName,Emp);

                        IF Emp."Company E-Mail" <> '' THEN BEGIN
                        Recipients :=Emp."Company E-Mail";
                        SMTPSetup.Create(Recipients, Subject, Body, TRUE);
                        EmailHelper.AddFileAttachment(SMTPSetup, FileName, Rec.Name+' Payslip.PDF');
                        SMTPSetup.AppendToBody('<br><br>');
                        SMTPSetup.AppendToBody('This email is system generated. Please do not reply to this email ID.');
                        if not smtpsetupEmail.Send(SMTPSetup, Enum::"Email Scenario"::Default) then
                            Error(GetLastErrorText());
                         ProgressWindow.CLOSE;
                        MESSAGE('Your Payslip for period %1 Send to %2',Name,Emp."Company E-Mail");

                        END ELSE
                          ERROR('Employee number: %1 do not have an email address ',Emp."No.");
                        END ELSE
                          ERROR('The user do not have a valid Employee setup');
                       //CurrReport.QUIT;
                end;
            }
            action(Action12)
            {
                Ellipsis = true;
                Caption = '&Print Payslip';
                Promoted = true;
                Visible = false;
                PromotedIsBig = true;
                Image = Report;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    StdGenJnl: Record "Standard General Journal";
                begin
                    //IM.GenerateAcquisitionJournal(Rec);
                    Emp.RESET;
                    Emp.SETRANGE(Emp."User ID",USERID);
                    //Emp.SETRANGE(Employee."No.","No.");
                    /*
                    PayPeriod.RESET;
                    PayPeriod.SETRANGE(PayPeriod.Closed,FALSE);
                    IF PayPeriod.FIND('-') THEN
                     CurrentMonth:=PayPeriod."Starting Date";
                       Employee.SETRANGE(Employee."No.","No.");
                       Employee.SETRANGE(Employee."Pay Period Filter",CurrentMonth);
                       */
                        //REPORT.RUN(50053,TRUE,FALSE,Employee);
                       // REPORT.RUN(69045,TRUE,FALSE,Employee);
                     REPORT.RUN(89028,TRUE,FALSE,Employee);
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
        Employee: Record Employee;
}

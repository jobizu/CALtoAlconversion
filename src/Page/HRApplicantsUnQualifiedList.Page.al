page 69258 "HR Applicants UnQualified List"
{
    SourceTable = "HR Job Applications";
    SourceTableView = where(Qualified = filter(false));
    PageType = List;
    CardPageId = "HR Applicants UnQualified Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Application No"; "Application No")
                {
                }
                field("First Name"; "First Name")
                {
                }
                field("Middle Name"; "Middle Name")
                {
                }
                field("Last Name"; "Last Name")
                {
                }
                field("Job Applied for Description"; "Job Applied for Description")
                {
                }
                field("Regret Notice Sent"; "Regret Notice Sent")
                {
                }
                field("Interview Type"; "Interview Type")
                {
                }
                field("Job Applied For"; "Job Applied For")
                {
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action15)
            {
                Caption = 'Applicant';
                action("Send Regret Alert")
                {
                    Caption = 'Send Regret Alert';
                    Promoted = true;
                    Image = SendMail;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin

                        //IF CONFIRM('Send this Requisition for Approval?',TRUE)=FALSE THEN EXIT;
                        IF NOT CONFIRM(Text002,FALSE) THEN EXIT;

                        TESTFIELD(Qualified,Qualified::"0");
                        HRJobApplications.SETRANGE(HRJobApplications."Application No","Application No");
                        CurrPage.SETSELECTIONFILTER(HRJobApplications);
                        IF HRJobApplications.FIND('-') THEN
                        //GET E-MAIL PARAMETERS FOR JOB APPLICATIONS
                        HREmailParameters.RESET;
                        HREmailParameters.SETRANGE(HREmailParameters."Associate With",HREmailParameters."Associate With"::"Regret Notification");
                        IF HREmailParameters.FIND('-') THEN
                        BEGIN
                             REPEAT
                             HRJobApplications.TESTFIELD(HRJobApplications."E-Mail");
                             SMTP.Create(HRJobApplications."E-Mail", HREmailParameters.Subject, 'Dear'+' '+HRJobApplications."First Name"+' '+HREmailParameters.Body+' '+HRJobApplications."Job Applied for Description"+' '+'applied on'+' '+FORMAT("Date Applied")+' '+HREmailParameters."Body 2", TRUE);
                             //HREmailParameters."Body 2"+' '+ FORMAT("Date Applied")+'. '+
                            // HREmailParameters.Body,TRUE);
                             if not smtpEmail.Send(SMTP, Enum::"Email Scenario"::Default) then
                                 Error(GetLastErrorText());
                             UNTIL HRJobApplications.NEXT=0;

                        MESSAGE('All Unqualified  candidates have been sent regret alerts');
                        END;
                    end;
                }
                action(Action13)
                {
                    RunObject = page "HR Job Applications Card";
                    Caption = 'Card';
                    RunPageLink = "Application No" = field("Application No");
                    Promoted = false;
                    Image = Card;
                    PromotedCategory = Report;
                }
                action(Action12)
                {
                    RunObject = page "HR Applicant Qualifications";
                    Caption = 'Qualifications';
                    RunPageLink = "Application No" = field("Application No");
                    Promoted = false;
                    Image = QualificationOverview;
                    PromotedCategory = Report;
                }
                action(Action11)
                {
                    RunObject = page "HR Applicant Referees";
                    Caption = 'Referees';
                    RunPageLink = "Job Application No" = field("Application No");
                    Promoted = false;
                    Image = ContactReference;
                    PromotedCategory = Report;
                }
                action(Action10)
                {
                    RunObject = page "HR Applicant Hobbies";
                    Caption = 'Hobbies';
                    RunPageLink = Field1 = field("Application No");
                    Promoted = false;
                    Image = Holiday;
                    PromotedCategory = Report;
                }
            }
            group(Action9)
            {
                Caption = 'Print';
                action(Action8)
                {
                    Caption = '&Print';
                    Promoted = true;
                    Image = PrintReport;
                    PromotedCategory = Category6;

                    trigger OnAction()
                    begin
                        HRJobApplications.RESET;
                        HRJobApplications.SETRANGE(HRJobApplications."Application No","Application No");
                        IF HRJobApplications.FIND('-') THEN
                        REPORT.RUN(53925,TRUE,TRUE,HRJobApplications);
                    end;
                }
            }
        }
    }

    var
        Text001: Label 'Are you sure you want to Upload Applicants Details to the Employee Card?';
        Text002: Label 'Are you sure you want to Send this Interview invitation?';
        HRJobApplications: Record "HR Job Applications";
        SMTP: Codeunit "Email Message";
        smtpEmail: Codeunit Email;
        CTEXTURL: Text[30];
        HREmailParameters: Record "Hr E-Mail Parameters";
}

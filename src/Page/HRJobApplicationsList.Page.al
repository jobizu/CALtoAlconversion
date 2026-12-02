page 69257 "HR Job Applications List"
{
    SourceTable = "HR Job Applications";
    PageType = List;
    CardPageId = "HR Job Applications Card";
    PromotedActionCategories = 'New,Process,Report,Applicant,Functions,Print';

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                Editable = false;
                field("Application No"; "Application No")
                {
                    Importance = Promoted;
                    StyleExpr = TRUE;
                }
                field("Date Applied"; "Date Applied")
                {
                    StyleExpr = TRUE;
                }
                field("Job Applied For"; "Job Applied For")
                {
                }
                field("First Name"; "First Name")
                {
                    Importance = Promoted;
                }
                field("Middle Name"; "Middle Name")
                {
                    Importance = Promoted;
                }
                field("Last Name"; "Last Name")
                {
                    Importance = Promoted;
                }
                field(Qualified; Qualified)
                {
                }
                field("Interview Invitation Sent"; "Interview Invitation Sent")
                {
                }
                field(Status; Status)
                {
                }
            }
        }
        area(FactBoxes)
        {
            part(Control1102755009; "HR Job Applications Factbox")
            {
                SubPageLink = "Application No" = field("Application No");
            }
            systempart(Control1; Links)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1102755002)
            {
                Caption = 'Applicant';
                action(Action1102755003)
                {
                    RunObject = page "HR Job Applications Card";
                    Caption = 'Card';
                    RunPageLink = "Application No" = field("Application No");
                    Promoted = true;
                    Image = Card;
                    PromotedCategory = Category4;
                }
                action(Action1102755008)
                {
                    Caption = '&Upload to Employee Card';
                    Promoted = true;
                    Image = Export;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        IF NOT CONFIRM(Text001,FALSE) THEN EXIT;
                          IF "Employee No" = '' THEN BEGIN
                          //IF NOT CONFIRM('Are you sure you want to Upload Applications Information to the Employee Card',FALSE) THEN EXIT;
                          HRJobApplications.SETFILTER(HRJobApplications."Application No","Application No");
                          REPORT.RUN(55600,TRUE,FALSE,HRJobApplications);
                          END ELSE BEGIN
                          MESSAGE('This applicants information already exists in the employee card');
                          END;
                    end;
                }
                action("Send Interview Invitation")
                {
                    Caption = 'Send Interview Invitation';
                    Promoted = true;
                    Image = SendMail;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        IF NOT CONFIRM(Text002,FALSE) THEN EXIT;

                        HRJobApplications.RESET;
                        HRJobApplications.SETFILTER(HRJobApplications."Application No","Application No");
                        HRJobApplications.SETRANGE(HRJobApplications.Qualified,TRUE);
                        //REPORT.RUN(53940,TRUE,FALSE,HRJobApplications);
                        IF HRJobApplications.FIND('-') THEN
                        BEGIN
                         REPEAT


                          MESSAGE('Invitation Email sent to '+FORMAT(HRJobApplications."Application No"));
                         UNTIL HRJobApplications.NEXT=0;
                        END;
                    end;
                }
                action(Action1000000011)
                {
                    RunObject = page "HR Applicant Qualifications";
                    Caption = 'Qualifications';
                    RunPageLink = "Application No" = field("Application No");
                    Promoted = true;
                    Image = QualificationOverview;
                    PromotedCategory = Category5;
                }
                action(Action1000000010)
                {
                    RunObject = page "HR Applicant Referees";
                    Caption = 'Referees';
                    RunPageLink = "Job Application No" = field("Application No");
                    Promoted = true;
                    Image = ContactReference;
                    PromotedCategory = Category5;
                }
                // BC29: Page 'HR Applicant Hobbies' is missing
                // action(Action1000000009)
                // {
                    // RunObject = page "HR Applicant Hobbies";
                    // Caption = 'Hobbies';
                    // RunPageLink = Field1 = field("Application No");
                    // Promoted = true;
                    // Image = Holiday;
                    // PromotedCategory = Category5;
                // }
                action(Action1000000008)
                {
                    Caption = 'Attachments';
                    Promoted = true;
                    Visible = false;
                    Image = Attachments;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    begin
                        HRJobApplications.RESET;
                        HRJobApplications.SETRANGE(HRJobApplications."Application No","Application No");
                        IF HRJobApplications.FIND('-') THEN
                        REPORT.RUN(53925,TRUE,TRUE,HRJobApplications);
                    end;
                }
                // BC29: Report 'Missing Report 55606' is missing
                // action(Action1102755015)
                // {
                    // RunObject = report "Missing Report 55606";
                    // Caption = 'Generate Offer Letter';
                    // Promoted = true;
                // }
                action(Action1102755014)
                {
                    RunObject = page "HR Employee Attachments SF";
                    Caption = 'Upload Attachments';
                    RunPageLink = "Employee No" = field("Application No");
                    Promoted = true;
                    Image = Attachments;
                    PromotedCategory = Category6;
                }
            }
            group(Action1000000006)
            {
                Caption = 'Print';
                action(Action1000000001)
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
        area(Reporting)
        {
            // BC29: Report 'Missing Report 55592' is missing
            // action(Action1102755012)
            // {
                // RunObject = report "Missing Report 55592";
                // Caption = 'Job Applications';
                // Promoted = true;
                // Image = Report;
                // PromotedCategory = Report;
            // }
            // BC29: Report 'Missing Report 55593' is missing
            // action(Action1102755013)
            // {
                // RunObject = report "Missing Report 55593";
                // Caption = 'Shortlisted Candidates';
                // Promoted = true;
                // Image = Report;
                // PromotedCategory = Report;
            // }
        }
    }

    var
        HRJobApplications: Record "HR Job Applications";
        Text001: Label 'Are you sure you want to Upload Applicants Details to the Employee Card?';
        Text002: Label 'Are you sure you want to Send an Interview Application?';
}

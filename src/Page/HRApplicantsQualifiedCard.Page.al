page 69250 "HR Applicants Qualified Card"
{
    SourceTable = "HR Job Applications";
    SourceTableView = where(Qualified = const(true));
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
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
                field("Job Applied For"; "Job Applied For")
                {
                }
                field("Home Phone Number"; "Home Phone Number")
                {
                }
                field("E-Mail"; "E-Mail")
                {
                }
                field("ID Number"; "ID Number")
                {
                }
                field("Marital Status"; "Marital Status")
                {
                }
                field("PIN Number"; "PIN Number")
                {
                }
                field("Total Score"; "Total Score")
                {
                }
                field("Total Score After Interview"; "Total Score After Interview")
                {
                }
                field("Total Score After Shortlisting"; "Total Score After Shortlisting")
                {
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action26)
            {
                Caption = 'Other Details';
                action(Action25)
                {
                    RunObject = page "HR Applicant Qualifications";
                    Caption = 'Qualifications';
                    RunPageLink = "Application No" = field("Application No");
                    Promoted = true;
                    Image = QualificationOverview;
                    PromotedCategory = Category5;
                }
                // BC29: Page 'Missing Page 51516208' is missing
                // action("Page HR Training Needs Card")
                // {
                    // RunObject = page "Missing Page 51516208";
                    // Caption = 'Training Need';
                    // Promoted = true;
                    // PromotedCategory = Category5;
                // }
                action(Action23)
                {
                    RunObject = page "HR Applicant Referees";
                    Caption = 'Referees';
                    RunPageLink = "Job Application No" = field("Application No");
                    Promoted = true;
                    Image = ContactReference;
                    PromotedCategory = Category5;
                }
                // BC29: Page 'Missing Page 51516231' is missing
                // action(Action22)
                // {
                    // RunObject = page "Missing Page 51516231";
                    // Caption = 'Hobbies';
                    // RunPageLink = Field1 = field("Application No");
                    // Promoted = true;
                    // Image = Holiday;
                    // PromotedCategory = Category5;
                // }
                // BC29: Report 'Missing Report 55606' is missing
                // action(Action21)
                // {
                    // RunObject = report "Missing Report 55606";
                    // Caption = 'Generate Offer Letter';
                    // Promoted = true;
                // }
                action(Action20)
                {
                    RunObject = page "HR Employee Attachments SF";
                    Caption = 'Upload Attachments';
                    RunPageLink = "Employee No" = field("Application No");
                    Promoted = true;
                    Visible = false;
                    Image = Attachments;
                    PromotedCategory = Category6;
                }
            }
            group(Action19)
            {
                Caption = '&Functions';
                action(Action18)
                {
                    Caption = '&Send Interview Invitation';
                    Promoted = true;
                    Visible = false;
                    Image = SendMail;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        TESTFIELD(Qualified);


                        HRJobApplications.SETFILTER(HRJobApplications."Application No","Application No");
                        REPORT.RUN(53940,FALSE,FALSE,HRJobApplications);
                    end;
                }
                action(Action17)
                {
                    Caption = '&Upload to Employee Card';
                    Promoted = true;
                    Image = ImportDatabase;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        IF "Employee No" = '' THEN BEGIN
                        //IF NOT CONFIRM('Are you sure you want to Upload Applicants information to the Employee Card',FALSE) THEN EXIT;
                        HRJobApplications.SETFILTER(HRJobApplications."Application No","Application No");
                        REPORT.RUN(55600,TRUE,FALSE,HRJobApplications);
                        END ELSE BEGIN
                        MESSAGE('This applicants information already exists in the employee card');
                        END;
                    end;
                }
                action(Action16)
                {
                    Caption = '&Print';
                    Promoted = true;
                    Visible = false;
                    Image = PrintReport;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        HRJobApplications.RESET;
                        HRJobApplications.SETRANGE(HRJobApplications."Application No","Application No");
                        IF HRJobApplications.FIND('-') THEN
                        REPORT.RUN(55523,TRUE,TRUE,HRJobApplications);
                    end;
                }
            }
        }
    }

    var
        HRJobApplications: Record "HR Job Applications";
}

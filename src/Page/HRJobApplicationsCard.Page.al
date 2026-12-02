page 69251 "HR Job Applications Card"
{
    SourceTable = "HR Job Applications";
    PageType = Card;
    PromotedActionCategories = 'New,Process,Reports,Functions,Other Details';

    layout
    {
        area(Content)
        {
            group(Control1000000000)
            {
                Caption = 'General';
                field("Application No"; "Application No")
                {
                    Importance = Promoted;
                    Editable = false;
                }
                field("Date Applied"; "Date Applied")
                {
                    Importance = Promoted;
                    Editable = false;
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
                field(Initials; Initials)
                {
                }
                field("First Language (R/W/S)"; "First Language (R/W/S)")
                {
                    Caption = '1st Language (R/W/S)';
                    Importance = Promoted;
                }
                field("First Language Read"; "First Language Read")
                {
                    Caption = '1st Language Read';
                }
                field("First Language Write"; "First Language Write")
                {
                    Caption = '1st Language Write';
                }
                field("First Language Speak"; "First Language Speak")
                {
                    Caption = '1st Language Speak';
                }
                field("Second Language (R/W/S)"; "Second Language (R/W/S)")
                {
                    Caption = '2nd Language (R/W/S)';
                    Importance = Promoted;
                }
                field("Second Language Read"; "Second Language Read")
                {
                }
                field("Second Language Write"; "Second Language Write")
                {
                }
                field("Second Language Speak"; "Second Language Speak")
                {
                }
                field("Additional Language"; "Additional Language")
                {
                }
                field("Applicant Type"; "Applicant Type")
                {
                    Enabled = true;
                    Editable = true;
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field("Employee No"; "Employee No")
                {
                    Caption = 'Internal';
                    Editable = true;
                }
                field("ID Number"; "ID Number")
                {
                }
                field(Gender; Gender)
                {
                    Importance = Promoted;
                }
                field(Citizenship; Citizenship)
                {
                }
                field("Country Details"; "Citizenship Details")
                {
                    Editable = false;
                }
                field("Employee Requisition No"; "Employee Requisition No")
                {
                    Caption = 'Application Reff No.';
                    Importance = Promoted;
                }
                field("Job Applied For"; "Job Applied For")
                {
                    Caption = 'Position Applied For';
                    Importance = Promoted;
                    Enabled = true;
                    Editable = true;
                }
                field(Qualified; Qualified)
                {
                    Visible = false;
                }
                field("Shortlist For Written"; Shortlist)
                {
                }
                field(Expatriate; Expatriate)
                {
                }
                field("Interview Invitation Sent"; "Interview Invitation Sent")
                {
                    Editable = false;
                    Style = StrongAccent;
                    StyleExpr = TRUE;
                }
            }
            group(Control1901160401)
            {
                Caption = 'Personal';
                field(Status; Status)
                {
                    Importance = Promoted;
                }
                field("Marital Status"; "Marital Status")
                {
                    Importance = Promoted;
                }
                field("Ethnic Origin"; "Ethnic Origin")
                {
                }
                field(Disabled; Disabled)
                {
                }
                field("Health Assesment?"; "Health Assesment?")
                {
                }
                field("Health Assesment Date"; "Health Assesment Date")
                {
                }
                field("Date Of Birth"; "Date Of Birth")
                {

                    trigger OnValidate()
                    begin

                        IF "Date Of Birth" >= TODAY THEN BEGIN
                          ERROR('Invalid Entry');
                        END;
                        DAge:= Dates.DetermineAge("Date Of Birth",TODAY);
                         Age:=DAge;
                    end;
                }
                field(Age; Age)
                {
                    Importance = Promoted;
                    Editable = false;
                }
            }
            group(Control1902768601)
            {
                Caption = 'Communication';
                field("Home Phone Number"; "Home Phone Number")
                {
                    Importance = Promoted;
                }
                field("Postal Address"; "Postal Address")
                {
                    Importance = Promoted;
                }
                field("Postal Address2"; "Postal Address2")
                {
                    Caption = 'Postal Address 2';
                }
                field("Postal Address3"; "Postal Address3")
                {
                    Caption = 'Postal Address 3';
                }
                field("Post Code"; "Post Code")
                {
                }
                field("Residential Address"; "Residential Address")
                {
                }
                field("Residential Address2"; "Residential Address2")
                {
                }
                field("Residential Address3"; "Residential Address3")
                {
                }
                field("Post Code2"; "Post Code2")
                {
                    Caption = 'Post Code 2';
                }
                field("Cell Phone Number"; "Cell Phone Number")
                {
                    Importance = Promoted;
                }
                field("Work Phone Number"; "Work Phone Number")
                {
                }
                field("Ext."; "Ext.")
                {
                }
                field("E-Mail"; "E-Mail")
                {
                    Importance = Promoted;
                }
                field("Fax Number"; "Fax Number")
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
            systempart(Control1102755008; Outlook)
            {
            }
            systempart(Control3; Links)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1102755014)
            {
                Caption = 'Other Details';
                action(Action1102755015)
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
                action(Action1102755019)
                {
                    RunObject = page "HR Applicant Referees";
                    Caption = 'Referees';
                    RunPageLink = "Job Application No" = field("Application No");
                    Promoted = true;
                    Image = ContactReference;
                    PromotedCategory = Category5;
                }
                // BC29: Page 'Missing Page 51516231' is missing
                // action(Action1102755016)
                // {
                    // RunObject = page "Missing Page 51516231";
                    // Caption = 'Hobbies';
                    // RunPageLink = Field1 = field("Application No");
                    // Promoted = true;
                    // Image = Holiday;
                    // PromotedCategory = Category5;
                // }
                // BC29: Report 'Missing Report 55606' is missing
                // action(Action1102755017)
                // {
                    // RunObject = report "Missing Report 55606";
                    // Caption = 'Generate Offer Letter';
                    // Promoted = true;
                // }
                action(Action1102755013)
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
            group(Action1102755005)
            {
                Caption = '&Functions';
                action(Action1102755006)
                {
                    Caption = '&Send Interview Invitation';
                    Promoted = true;
                    Image = SendMail;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        TESTFIELD(Qualified);


                        HRJobApplications.SETFILTER(HRJobApplications."Application No","Application No");
                        REPORT.RUN(53940,FALSE,FALSE,HRJobApplications);
                    end;
                }
                action(Action1102755007)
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
                action(Action1102755011)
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
        SMTP: Codeunit "Email Message";
        smtpEmail: Codeunit Email;
        HREmailParameters: Record "Hr E-Mail Parameters";
        Employee: Record Employee;
        Text19064672: Label 'Shortlisting Summary';
        Dates: Codeunit "HR Dates";
        DAge: Text[100];
}

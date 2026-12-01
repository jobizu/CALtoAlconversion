page 69271 "HR Shortlisting Oral Lines"
{
    Editable = true;
    Caption = 'Shorlisted Candidates';
    SourceTable = "HR Shortlisted Applicants";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                field("Qualified for Oral Interview"; "Qualified for Oral Interview")
                {
                }
                field("Job Application No"; "Job Application No")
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
                field("ID No"; "ID No")
                {
                }
                field("Stage Score"; "Stage Score")
                {
                }
                field(Position; Position)
                {
                }
                field(Employ; Employ)
                {
                    Caption = 'Employed';
                }
                field("Reporting Date"; "Reporting Date")
                {
                }
                field("Manual Change"; "Manual Change")
                {
                    Caption = 'Manual Change';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Action3)
            {
                Caption = '&Send Interview Invitation';
                Promoted = true;
                Image = SendMail;
                PromotedCategory = Category4;

                trigger OnAction()
                begin
                    TESTFIELD("Qualified for Written Intervie");


                    HRJobApplications.SETFILTER(HRJobApplications."Application No","Job Application No");
                    REPORT.RUN(53940,FALSE,FALSE,HRJobApplications);
                end;
            }
            action(Action2)
            {
                Caption = '&Print1';
                Promoted = true;
                Visible = false;
                Image = PrintReport;
                PromotedCategory = Category4;

                trigger OnAction()
                begin
                    HRJobApplications.RESET;
                    HRJobApplications.SETRANGE(HRJobApplications."Application No","Job Application No");
                    IF HRJobApplications.FIND('-') THEN
                    REPORT.RUN(55523,TRUE,TRUE,HRJobApplications);
                end;
            }
        }
    }

    var
        MyCount: Integer;
        HRJobApplications: Record "HR Job Applications";

    procedure GetApplicantNo() AppicantNo: Code[20]
    begin
        //AppicantNo:=Applicant;
    end;
}

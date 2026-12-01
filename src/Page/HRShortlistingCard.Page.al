page 69246 "HR Shortlisting Card"
{
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = true;
    SourceTable = "Employee Requisitions";
    SourceTableView = where(Status = const(Approved), Closed = const(false));
    PageType = Card;
    PromotedActionCategories = 'New,Process,Reports,Shortlist';

    layout
    {
        area(Content)
        {
            group(Control1000000000)
            {
                Caption = 'Job Details';
                Editable = true;
                field("Job ID"; "Job ID")
                {
                    Importance = Promoted;
                    Enabled = false;
                    Editable = true;
                    Style = StrongAccent;
                    StyleExpr = TRUE;
                }
                field("Job Description"; "Job Description")
                {
                    Importance = Promoted;
                    Enabled = false;
                    Editable = true;
                }
                field("Requisition Date"; "Requisition Date")
                {
                    Importance = Promoted;
                    Enabled = false;
                    Editable = "Requisition DateEditable";
                }
                field(Priority; Priority)
                {
                    Importance = Promoted;
                    Enabled = false;
                    Editable = PriorityEditable;
                }
                field("Vacant Positions"; "Vacant Positions")
                {
                    Importance = Promoted;
                    Enabled = false;
                }
                field("Required Positions"; "Required Positions")
                {
                    Importance = Promoted;
                    Enabled = false;
                    Editable = "Required PositionsEditable";
                }
                field(Status; Status)
                {
                    Importance = Promoted;
                    Enabled = false;
                    Style = StrongAccent;
                    StyleExpr = TRUE;
                }
            }
            part(Shortlisted; "HR Shortlisting Lines")
            {
                SubPageLink = "Employee Requisition No" = field("Requisition No."), "Job Application No" = field("Job ID");
            }
        }
        area(FactBoxes)
        {
            part(Control1102755003; "HR Jobs Factbox")
            {
                SubPageLink = "Job ID" = field("Job ID");
            }
            systempart(Control1102755001; Outlook)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1000000022)
            {
                Caption = 'Applicants';
                action(Action1102755014)
                {
                    Caption = '&ShortList Applicants';
                    Promoted = true;
                    Image = SelectField;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        HRJobRequirements.RESET;
                        HRJobRequirements.SETRANGE(HRJobRequirements."Job Id","Job ID");
                        /*IF HRJobRequirements.COUNT=0 THEN BEGIN
                        MESSAGE('Job Requirements for the job '+ "Job ID" +' have not been setup');
                        EXIT;
                        END ELSE */BEGIN

                        //GET JOB REQUIREMENTS
                        HRJobRequirements.RESET;
                        HRJobRequirements.SETRANGE(HRJobRequirements."Job Id","Job ID");
                        //DELETE ALL RECORDS FROM THE SHORTLISTED APPLICANTS TABLE
                        HRShortlistedApplicants.RESET;
                        HRShortlistedApplicants.SETRANGE(HRShortlistedApplicants."Employee Requisition No","Requisition No.");
                        HRShortlistedApplicants.DELETEALL;


                        //GET JOB APPLICANTS
                        HRJobApplications.RESET;
                        HRJobApplications.SETRANGE(HRJobApplications."Employee Requisition No","Requisition No.");
                        IF HRJobApplications.FIND('-') THEN BEGIN
                        REPEAT

                              Qualified:= TRUE;
                              IF HRJobRequirements.FIND('-') THEN BEGIN
                              StageScore:=0;
                              Score:=0;
                              REPEAT
                              //GET THE APPLICANTS QUALIFICATIONS AND COMPARE THEM WITH THE JOB REQUIREMENTS
                              AppQualifications.RESET;
                              AppQualifications.SETRANGE(AppQualifications."Application No",HRJobApplications."Application No");
                              AppQualifications.SETRANGE(AppQualifications."Qualification Code",HRJobRequirements."Qualification Code");
                              IF AppQualifications.FIND('-') THEN BEGIN
                                Score:=Score + AppQualifications."Score ID";
                                IF AppQualifications."Score ID" < HRJobRequirements."Desired Score" THEN
                                    Qualified:= FALSE;
                              END ELSE BEGIN
                                Qualified:= TRUE;
                              END;

                              UNTIL HRJobRequirements.NEXT = 0;
                        END;

                        HRShortlistedApplicants."Employee Requisition No":="Requisition No.";
                        HRShortlistedApplicants."Job Application No":=HRJobApplications."Application No";
                        HRShortlistedApplicants."Stage Score":=Score;
                        HRShortlistedApplicants."Qualified for Written Intervie":=Qualified;
                        HRShortlistedApplicants."First Name":=HRJobApplications."First Name";
                        HRShortlistedApplicants."Middle Name":=HRJobApplications."Middle Name";
                        HRShortlistedApplicants."Last Name":=HRJobApplications."Last Name";
                        HRShortlistedApplicants."ID No":=HRJobApplications."ID Number";
                        HRShortlistedApplicants.Gender:=HRJobApplications.Gender;
                        HRShortlistedApplicants."Marital Status":=HRJobApplications."Marital Status";
                        HRShortlistedApplicants.INSERT;

                        UNTIL HRJobApplications.NEXT = 0;
                        END;
                        //MARK QUALIFIED APPLICANTS AS QUALIFIED
                        HRShortlistedApplicants.SETRANGE(HRShortlistedApplicants."Qualified for Written Intervie",TRUE);
                        IF HRShortlistedApplicants.FIND('-') THEN
                        REPEAT
                          HRJobApplications.GET(HRShortlistedApplicants."Job Application No");
                          HRJobApplications.Qualified:=TRUE;
                          HRJobApplications.MODIFY;
                        UNTIL HRShortlistedApplicants.NEXT=0;
                        /*
                        RecCount:= 0;
                        MyCount:=0;
                        StageShortlist.RESET;
                        StageShortlist.SETRANGE(StageShortlist."Need Code","Need Code");
                        StageShortlist.SETRANGE(StageShortlist."Stage Code","Stage Code");

                        IF StageShortlist.FIND('-') THEN BEGIN
                        RecCount:=StageShortlist.COUNT ;
                        StageShortlist.SETCURRENTKEY(StageShortlist."Stage Score");
                        StageShortlist.ASCENDING;
                        REPEAT
                        MyCount:=MyCount + 1;
                        StageShortlist.Position:=RecCount - MyCount;
                        StageShortlist.MODIFY;
                        UNTIL StageShortlist.NEXT = 0;
                        END;
                        */
                        MESSAGE('%1','Shortlisting Competed Successfully.');

                        END;
                        //END ELSE
                        //MESSAGE('%1','You must select the stage you would like to shortlist.');
                    end;
                }
                action(Action1102755016)
                {
                    Caption = '&Print';
                    Image = PrintReport;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        HREmpReq.RESET;
                        HREmpReq.SETRANGE(HREmpReq."Requisition No.","Requisition No.");
                        IF HREmpReq.FIND('-') THEN
                        REPORT.RUN(53926,TRUE,TRUE,HREmpReq);
                    end;
                }
                action(Action2)
                {
                    Caption = '&Send Interview Invitation';
                    Promoted = true;
                    Image = SendMail;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        TESTFIELD(Qualified);

                        /*//REPEAT
                        HRJobApplications.SETFILTER(HRJobApplications."Application No","Application No");
                        REPORT.RUN(53940,FALSE,FALSE,HRJobApplications);*/
                    end;
                }
                action(Action1)
                {
                    Caption = '&Print1';
                    Promoted = true;
                    Visible = false;
                    Image = PrintReport;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        /*HRJobApplications.RESET;
                        HRJobApplications.SETRANGE(HRJobApplications."Application No","Application No");
                        IF HRJobApplications.FIND('-') THEN
                        REPORT.RUN(55523,TRUE,TRUE,HRJobApplications);*/
                    end;
                }
            }
        }
    }

    var
        HRJobRequirements: Record "HR Job Requirements";
        AppQualifications: Record "HR Applicant Qualifications";
        HRJobApplications: Record "HR Job Applications";
        Qualified: Boolean;
        StageScore: Decimal;
        HRShortlistedApplicants: Record "HR Shortlisted Applicants";
        MyCount: Integer;
        RecCount: Integer;
        HREmpReq: Record "Employee Requisitions";
        "Job IDEditable": Boolean;
        "Requisition DateEditable": Boolean;
        ShortlistedEditable: Boolean;
        PriorityEditable: Boolean;
        "Required PositionsEditable": Boolean;
        Text19057439: Label 'Short Listed Candidates';

    procedure UpdateControls()
    begin

        IF Status=Status::New THEN BEGIN
        "Job IDEditable" :=TRUE;
        "Requisition DateEditable" :=TRUE;
        ShortlistedEditable :=TRUE;
        PriorityEditable :=TRUE;
        "Required PositionsEditable" :=TRUE;
        END ELSE BEGIN
        "Job IDEditable" :=FALSE;
        "Requisition DateEditable" :=FALSE;
        ShortlistedEditable :=FALSE;
        PriorityEditable :=FALSE;
        "Required PositionsEditable" :=FALSE;
        END;
    end;

    local procedure OnAfterGetCurrRecord()
    begin
        xRec := Rec;

        UpdateControls;
    end;

    trigger OnInit()
    begin
        /*
        "Required PositionsEditable" := TRUE;
        PriorityEditable := TRUE;
        ShortlistedEditable := TRUE;
        "Requisition DateEditable" := TRUE;
        "Job IDEditable" := TRUE;
        */
    end;

    trigger OnAfterGetRecord()
    begin
        OnAfterGetCurrRecord;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        OnAfterGetCurrRecord;
    end;
}

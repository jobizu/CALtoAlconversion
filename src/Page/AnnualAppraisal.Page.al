page 56209 "Annual Appraisal"
{
    SourceTable = "Annual Appraisal";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(No; No)
                {
                }
                field("Date created"; "Date created")
                {
                }
                field("Time Created"; "Time Created")
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Employee No"; "Employee No")
                {
                    Editable = false;
                }
                field("Employee Name"; "Employee Name")
                {
                    Editable = false;
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                }
                field("Department Name"; "Department Name")
                {
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                }
                field("Depot Name"; "Depot Name")
                {
                }
                field(Mission; Mission)
                {
                }
                field(Vision; Vision)
                {
                }
                field("Core Values"; "Core Values")
                {
                }
                field("Current Designation"; "Current Designation")
                {
                }
                field("Terms of service"; "Terms of service")
                {
                }
                field("Appraisal Period"; "Appraisal Period")
                {
                }
                field("From Date"; "From Date")
                {
                }
                field("To Date"; "To Date")
                {
                }
                field("Acting Appointment"; "Acting Appointment")
                {
                }
                field("Length of service"; "Length of service")
                {
                }
                field("Duration in present position"; "Duration in present position")
                {
                }
                field("Additional Assignment"; ObjText)
                {
                    Visible = false;
                    MultiLine = true;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CALCFIELDS("Additional Assignment");
                        "Additional Assignment".CREATEINSTREAM(ObjInstr);
                        Obj.READ(ObjInstr);

                        IF ObjText<>FORMAT(Obj) THEN
                        BEGIN
                         CLEAR("Additional Assignment");
                         CLEAR(Obj);
                         Obj.ADDTEXT(ObjText);
                         "Additional Assignment".CREATEOUTSTREAM(ObjOutStr);
                         Obj.WRITE(ObjOutStr);
                         //MODIFY;
                        END;
                    end;
                }
                field(Remarks; ObjText2)
                {
                    Visible = false;
                    Editable = false;
                    MultiLine = true;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CALCFIELDS(Remarks);
                        Remarks.CREATEINSTREAM(ObjInstr2);
                        Obj2.READ(ObjInstr2);

                        IF ObjText2<>FORMAT(Obj2) THEN
                        BEGIN
                         CLEAR(Remarks);
                         CLEAR(Obj2);
                         Obj2.ADDTEXT(ObjText2);
                         Remarks.CREATEOUTSTREAM(ObjOutStr2);
                         Obj2.WRITE(ObjOutStr2);
                         //MODIFY;
                        END;
                    end;
                }
                field(ApproverID; ApproverID)
                {
                    Editable = false;
                }
                field("Supervisor Code"; "Supervisor Code")
                {
                    Editable = false;
                }
                field("Supervisor Name"; "Supervisor Name")
                {
                    Editable = false;
                }
                field("Supervisor Designation"; "Supervisor Designation")
                {
                    Editable = false;
                }
                field("Second ApproverID"; "Second ApproverID")
                {
                    Editable = false;
                }
                field("Second Supervisor Code"; "Second Supervisor Code")
                {
                    Editable = false;
                }
                field("Second Supervisor Name"; "Second Supervisor Name")
                {
                    Editable = false;
                }
                field("Second Supervisor Designation"; "Second Supervisor Designation")
                {
                    Editable = false;
                }
                field("Total score self rating"; "Total score self rating")
                {
                }
                field("Total score Supervisor"; "Total score Supervisor")
                {
                    Editable = false;
                }
                field("Mean Appraisal score"; "Mean Appraisal score")
                {
                    Editable = false;
                }
                field("Actual of Eighty"; "Actual of Eighty")
                {
                }
                field("Competency/skill Total"; "Competency/skill Total")
                {
                }
                field("Previous score"; "Previous score")
                {
                    Editable = false;
                }
                field("CompetenceTotal Overall rating"; "CompetenceTotal Overall rating")
                {
                }
                field(Status; Status)
                {
                }
            }
            part(Control22; "Departmental Objectives App")
            {
                SubPageLink = "Appraisal No" = field(No);
                Editable = true;
            }
            part(Control60; "Annual Appraisal Lines")
            {
                SubPageLink = "Appraisal No" = field(No);
            }
            part(Control62; "Rating Appraisal")
            {
                SubPageLink = "Appraisal No" = field(No);
            }
            part(Control39; "Appraisal Values")
            {
                SubPageLink = "Appraisal No" = field(No);
                Caption = 'Appraisal Values (1 = Fails to Meet, 2 = meets minimum requirements, 3 = Meets requirements, 4 = Meets and exceeds requirements, 5 = Clearly exceeds requirements)';
            }
            part(Control28; "Training & Development Needs")
            {
                SubPageLink = "Appraisal No" = field(No);
            }
            part(Control47; "Appraisee coments")
            {
                SubPageLink = "Appraisal No" = field(No);
                Caption = 'Appraissee┬s comments on performance (based on 3a & b)';
            }
            part(Control41; "Superviser coments")
            {
                SubPageLink = "Appraisal No" = field(No);
                Caption = 'Supervisor┬s comments on performance (based on 3a & b)';
            }
            part(Control72; "Second Superviser comments")
            {
                SubPageLink = "Appraisal No" = field(No);
            }
            part(Control29; "Helpdesk Requisition Allocatio")
            {
                SubPageLink = "Job No." = field(No);
            }
            part(Control38; "Superviser comentsMid")
            {
                SubPageLink = "Appraisal No" = field(No);
            }
            part(Control48; "Mid-Year Review")
            {
                SubPageLink = "Appraisal No" = field(No);
                Caption = 'Targets Varied Mid-Year ';
            }
            group("Appraisee comments on appraisal")
            {
                Caption = 'Appraisee comments on appraisal';
                field("Discussion help you"; "Discussion help you")
                {
                }
                field("Discussion take place"; "Discussion take place")
                {
                }
            }
            part(Control70; "Appraisee comentsO")
            {
                SubPageLink = "Appraisal No" = field(No);
                Caption = 'General Comments on your overall performance';
            }
            part(Control71; "Superviser comentsO")
            {
                SubPageLink = "Appraisal No" = field(No);
                Caption = 'Supervisors┬ General Comments on overall performance:';
            }
            part(Control37; "Superviser comentsO")
            {
                SubPageLink = "Appraisal No" = field(No);
                Caption = 'Comments on the consistency and reasonableness of the comments given by the supervisor and any significant statements made by the appraisee ';
            }
            group(Recommendations)
            {
                field("Recommended reward or sanction"; "Recommended reward or sanction")
                {
                }
                field("Other recommendation"; "Other recommendation")
                {
                }
                field(Recommendation; Recommendation)
                {
                }
                field("Meeting held on"; "Meeting held on")
                {
                }
                field("Minutes No."; "Minutes No.")
                {
                }
            }
            part(Control13; "Managing Director comments")
            {
                SubPageLink = "Appraisal No" = field(No);
            }
        }
        area(FactBoxes)
        {
            systempart(Control21; Notes)
            {
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action("Send to the Supervisor")
            {
                Promoted = true;
                Image = SendElectronicDocument;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Status := Status::"Sent to supervisor";
                    MODIFY;
                end;
            }
            action(Action11)
            {
                Ellipsis = true;
                Caption = '&Print';
                Promoted = true;
                Image = Print;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    SETRANGE(No,No);
                    REPORT.RUN(56205,TRUE,TRUE,Rec);
                end;
            }
        }
    }

    var
        Obj: BigText;
        ObjInstr: InStream;
        ObjOutStr: OutStream;
        ObjText: Text;
        Obj2: BigText;
        ObjInstr2: InStream;
        ObjOutStr2: OutStream;
        ObjText2: Text;
}

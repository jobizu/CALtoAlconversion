page 56234 "Annual Appraisal Status Card"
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
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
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
                SubPageLink = "Appraisal No" = field(No), Rate = filter(false);
                Editable = false;
            }
            part(Control60; "Annual Appraisal Lines")
            {
                SubPageLink = "Appraisal No" = field(No);
            }
            part(Control62; "Rating Appraisal")
            {
            }
            part(Control39; "Appraisal Values")
            {
                SubPageLink = "Appraisal No" = field(No);
                Caption = 'Appraisal Values (1 = Fails to Meet, 2 = meets minimum requirements, 3 = Meets requirements, 4 = Meets and exceeds requirements, 5 = Clearly exceeds requirements)';
            }
            group(Comments)
            {
                field("Appraisee comments"; "Appraisee comments")
                {
                }
                field("Supervisor Comments"; "Supervisor Comments")
                {
                }
            }
            part(Control28; "Training & Development Needs")
            {
                SubPageLink = "Appraisal No" = field(No);
            }
            group("Second supervisor comments")
            {
                field("Supervisor comments on targets"; "Supervisor comments on targets")
                {
                }
            }
            part(Control29; "Helpdesk Requisition Allocatio")
            {
                SubPageLink = "Job No." = field(No);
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
                field("General comments by Appraisee"; "General comments by Appraisee")
                {
                }
                field("General comments by supervisor"; "General comments by supervisor")
                {
                }
                group("Comments Second supervisor")
                {
                }
                field("Comments by second supervisor"; "Comments by second supervisor")
                {
                }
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
                field("Comments by Managing Director"; "Comments by Managing Director")
                {
                }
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
                Visible = false;
                Image = Print;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    SETRANGE(No,No);
                    REPORT.RUN(56205,TRUE,TRUE,Rec)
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

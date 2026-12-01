page 69225 "Training Evaluation Page"
{
    DeleteAllowed = false;
    SourceTable = "Training Evaluation Header";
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
                field("Emp No."; "Emp No.")
                {
                }
                field(Name; Name)
                {
                    Editable = false;
                }
                field("Department Code"; "Department Code")
                {
                }
                field("Department Name"; "Department Name")
                {
                    Editable = false;
                }
                field("Training Code"; "Training Code")
                {
                    TableRelation = "Training Needs";
                }
                field("Training Description"; "Training Description")
                {
                    Editable = false;
                }
                field("Start Date"; "Start Date")
                {
                    Editable = false;
                }
                field("End Date"; "End Date")
                {
                    Editable = false;
                }
            }
            group(Training)
            {
                field("Training Objectives Achieved?"; "Training Objectives Achieved?")
                {
                }
                field(Objectives; Objectives)
                {
                }
                field("Any Challenge Encountered?"; "Any Challenge Encountered?")
                {
                }
                field(Challenges; Challenges)
                {
                }
                field("Training Gaps Adressed?"; "Training Gaps Adressed?")
                {
                }
                field("Training Gaps"; "Training Gaps")
                {
                }
                field("Course content"; "Course content")
                {
                }
                field("Presentation match"; "Presentation match")
                {
                }
                field("Topics delivered as stated"; "Topics delivered as stated")
                {
                }
                field("Material Relevance"; "Material Relevance")
                {
                }
                field("Adequate training aids"; "Adequate training aids")
                {
                }
                field("What did you Learn"; "What did you Learn")
                {
                    MultiLine = true;
                }
                field("What did you not undestand"; "What did you not undestand")
                {
                    MultiLine = true;
                }
                field("Give suggestions"; "Give suggestions")
                {
                }
                field(Comments; Comments)
                {
                    MultiLine = true;
                }
            }
            group(Facilitators)
            {
                field("Knowledge and adherence"; "Knowledge and adherence")
                {
                }
                field("Preparation for each class"; "Preparation for each class")
                {
                }
                field("Communicated material"; "Communicated material")
                {
                }
                field("Responded well"; "Responded well")
                {
                }
                field("Positive rapport"; "Positive rapport")
                {
                }
                field("Comments About the Facilitator"; "Comments About the Facilitator")
                {
                }
            }
            part(Control1000000010; "Training Evaluation Lines")
            {
                SubPageLink = "Document No." = field(No);
                Visible = false;
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000008; Links)
            {
            }
            systempart(Control1000000009; Notes)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Action1000000012)
            {
                Caption = 'Load Evaluation Sections';
                Promoted = true;
                Visible = false;
                PromotedIsBig = true;
                Image = Journal;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    //DELETE LINES IF EXISTS;
                    EvaluationLines.RESET;
                    EvaluationLines.SETRANGE(EvaluationLines."Document No.",No);
                    IF EvaluationLines.FIND('-') THEN EvaluationLines.DELETEALL;

                     EvaluationAreas.RESET;
                     EvaluationAreas.SETRANGE(EvaluationAreas.Type,EvaluationAreas.Type::"Training Evaluation");
                     EvaluationAreas.SETCURRENTKEY(EvaluationAreas.Code);
                     EvaluationAreas.FIND('-');

                       REPEAT
                             EvaluationLines."Document No." := No;
                             EvaluationLines."Evaluation Area" := EvaluationAreas.Description;
                             EvaluationLines.INSERT;
                       UNTIL EvaluationAreas.NEXT = 0;
                end;
            }
            action(Submit)
            {
                Promoted = true;
                Image = SendTo;

                trigger OnAction()
                begin
                    IF CONFIRM('Are you sure you want to submit this evaluation?')=FALSE THEN
                    EXIT ELSE
                    Submitted:=TRUE;
                    MODIFY
                end;
            }
        }
    }

    var
        EvaluationAreas: Record "HR Models";
        EvaluationLines: Record "Training Evaluation Lines";

    trigger OnModifyRecord(): Boolean
    begin
        IF Submitted=TRUE THEN
        ERROR('You cannot modify a submitted evaluation')
    end;
}

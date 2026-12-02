page 69220 "Training Application List"
{
    Editable = false;
    DeleteAllowed = false;
    SourceTable = "Training Requests";
    PageType = List;
    CardPageId = "Training Application Card";

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                field(Code; Code)
                {
                }
                field("Course Title"; "Course Title")
                {
                    StyleExpr = TRUE;
                }
                field(Description; Description)
                {
                }
                field("Start DateTime"; "Start DateTime")
                {
                }
                field("End DateTime"; "End DateTime")
                {
                }
                field(Cost; Cost)
                {
                    Caption = 'Estimated Cost';
                }
                field("Approved Cost"; "Approved Cost")
                {
                }
                field(Provider; "Provider Name")
                {
                }
                field("No. of Participants"; "No. of Participants")
                {
                }
                field(Status; Status)
                {
                    Style = Strong;
                    StyleExpr = TRUE;
                }
            }
        }
        area(FactBoxes)
        {
            part(Control1102755002; "Trainings Factbox")
            {
                SubPageLink = Code = field(Code);
            }
        }
    }

    actions
    {
        area(Reporting)
        {
            // BC29: Report 'Missing Report 39005603' is missing
            // action(Action1102755005)
            // {
                // RunObject = report "Missing Report 39005603";
                // Caption = 'Training Applications List';
                // Promoted = true;
                // Image = Report;
                // PromotedCategory = Report;
            // }
            // BC29: Report 'Missing Report 39005580' is missing
            // action(Action1102755007)
            // {
                // RunObject = report "Missing Report 39005580";
                // Caption = 'Training Applications';
                // Promoted = true;
                // Image = Report;
                // PromotedCategory = Report;
            // }
        }
    }
}

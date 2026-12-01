page 69202 "HR Models Card"
{
    SourceTable = "HR Models";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(Control1102755000)
            {
                Caption = 'General';
                field(Type; Type)
                {
                }
                field(Code; Code)
                {
                }
                field("Previous Appraisal Code"; "Previous Appraisal Code")
                {
                }
                field(Description; Description)
                {
                }
                field("Supervisor Only"; "Supervisor Only")
                {
                }
                field(Remarks; Remarks)
                {
                }
                field("Notice Period"; "Notice Period")
                {
                }
                field(Closed; Closed)
                {
                }
                field("Contract Length"; "Contract Length")
                {
                }
                // TODO: field control 1102755023 has no SourceExpr
                field(Score; Score)
                {
                }
                field("Current Appraisal Period"; "Current Appraisal Period")
                {
                }
                field("Disciplinary Case Rating"; "Disciplinary Case Rating")
                {
                }
                field("Disciplinary Action"; "Disciplinary Action")
                {
                }
                field(From; From)
                {
                }
                field("To"; "To")
                {
                }
                field("Basic Salary"; "Basic Salary")
                {
                }
                field("To be cleared by"; "To be cleared by")
                {
                }
                field("Last Date Modified"; "Last Date Modified")
                {
                    Editable = false;
                }
            }
        }
    }

    var
        Text19024457: Label 'Months';
}

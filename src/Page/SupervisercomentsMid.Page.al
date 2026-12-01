page 56240 "Superviser comentsMid"
{
    Caption = 'Supervisor Comments Mid Year';
    SourceTable = "Appraisal Comments";
    SourceTableView = where(Type = filter("First Supervisor"));
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Appraisal No"; "Appraisal No")
                {
                }
                field("Line No."; "Line No.")
                {
                }
                field(Comment; Comment)
                {
                }
                field("Comment By"; "Comment By")
                {
                }
                field("Commment date"; "Commment date")
                {
                }
                field("Comment time"; "Comment time")
                {
                }
            }
        }
    }

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Type := Type::"First Supervisor";
        "Comment By":= USERID;
        "Comment time" := TIME;
        "Commment date" := TODAY;
        "Mid Year" := TRUE;
    end;
}

page 56235 "Second Superviser comments"
{
    SourceTable = "Appraisal Comments";
    SourceTableView = where(Type = filter("Second Supervisor"));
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
        Type := Type::"Second Supervisor";
        "Comment By":= USERID;
        "Comment time" := TIME;
        "Commment date" := TODAY;
        "Based on Targets" := TRUE;
    end;
}

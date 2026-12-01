page 56232 "Appraisee coments"
{
    SourceTable = "Appraisal Comments";
    SourceTableView = where(Type = filter(Appraisee));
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
        Type := Type::Appraisee;
        "Comment By":= USERID;
        "Comment time" := TIME;
        "Commment date" := TODAY;
        "Based on 3a & b" := TRUE;
    end;
}

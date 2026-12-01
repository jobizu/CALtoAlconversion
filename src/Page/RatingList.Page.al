page 56224 "Rating List"
{
    Editable = false;
    DeleteAllowed = false;
    SourceTable = "Departmental Objectives Header";
    SourceTableView = where(Rating = filter(true));
    PageType = List;
    CardPageId = "Rating Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Date Created"; "Date Created")
                {
                }
                field("Time Created"; "Time Created")
                {
                }
                field(Status; Status)
                {
                }
                field("Appraisal Period"; "Appraisal Period")
                {
                }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rating := TRUE;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Rating := TRUE;
    end;
}

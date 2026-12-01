page 56225 "Rating Card"
{
    DeleteAllowed = false;
    SourceTable = "Departmental Objectives Header";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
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
                field("Appraisal Period"; "Appraisal Period")
                {
                }
                field(Status; Status)
                {
                }
            }
            part(Control14; "Rating Lines")
            {
                SubPageLink = Code = field(Code);
            }
        }
        area(FactBoxes)
        {
            systempart(Control11; Notes)
            {
            }
            systempart(Control12; Links)
            {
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
